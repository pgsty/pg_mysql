/*-------------------------------------------------------------------------
 * mys_update.c
 *    MySQL single-table SET order and UPDATE affected rows.
 *
 * Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
 *-------------------------------------------------------------------------
 */
#include "postgres.h"

#include "access/table.h"
#include "access/transam.h"
#include "catalog/pg_namespace_d.h"
#include "catalog/pg_proc.h"
#include "catalog/pg_type_d.h"
#include "executor/executor.h"
#include "nodes/makefuncs.h"
#include "nodes/nodeFuncs.h"
#include "optimizer/optimizer.h"
#include "parser/parsetree.h"
#include "tcop/pquery.h"
#include "utils/fmgroids.h"
#include "utils/lsyscache.h"
#include "utils/portal.h"
#include "utils/rel.h"
#include "utils/typcache.h"

#include "pg_mysql.h"
#include "mys_proto.h"

typedef struct UpdateOrder
{
	Index		rt;
	int			natts;
	TargetEntry **targets;
	Bitmapset  *assigned;
	int			remaining;
} UpdateOrder;

static bool
numeric_type(Oid type)
{
	return type == INT2OID || type == INT4OID || type == INT8OID ||
		type == FLOAT4OID || type == FLOAT8OID || type == NUMERICOID;
}

/*
 * Only evaluate an earlier RHS again if it is cheap and has no observable
 * effects. In particular, IMMUTABLE alone is not a license to copy a UDF.
 * Charge the expanded expression on every reference, across the entire SET.
 */
static bool
unsafe_to_copy(Node *node, UpdateOrder *order)
{
	Oid			fn;

	if (!node)
		return false;
	if (--order->remaining < 0)
		return true;
	if (IsA(node, Const) || IsA(node, Var))
		return false;
	if (IsA(node, Param))
		return ((Param *) node)->paramkind != PARAM_EXTERN;
	if (IsA(node, RelabelType))
		return expression_tree_walker(node, unsafe_to_copy, order);
	if (IsA(node, OpExpr))
	{
		OpExpr	   *op = (OpExpr *) node;
		const char *name;

		if (op->opno >= FirstGenbkiObjectId || !numeric_type(op->opresulttype))
			return true;
		name = get_opname(op->opno);
		if (!name || strlen(name) != 1 || !strchr("+-*", name[0]))
			return true;
		fn = get_opcode(op->opno);
	}
	else if (IsA(node, FuncExpr))
	{
		FuncExpr   *f = (FuncExpr *) node;

		fn = f->funcid;
		if (fn != F_VARCHAR_VARCHAR_INT4_BOOL && fn != F_BPCHAR_BPCHAR_INT4_BOOL &&
			(f->funcformat == COERCE_EXPLICIT_CALL || !numeric_type(f->funcresulttype) ||
			 !f->args || !numeric_type(exprType(linitial(f->args)))))
			return true;
	}
	else
		return true;

	if (!OidIsValid(fn) || fn >= FirstGenbkiObjectId ||
		get_func_namespace(fn) != PG_CATALOG_NAMESPACE ||
		func_volatile(fn) != PROVOLATILE_IMMUTABLE)
		return true;
	return expression_tree_walker(node, unsafe_to_copy, order);
}

static bool
reads_assignment(Var *v, UpdateOrder *order)
{
	return v->varno == order->rt &&
		(v->varattno == InvalidAttrNumber ||
		 (v->varattno > 0 && bms_is_member(v->varattno, order->assigned)));
}

static Node *
substitute_assignment(Node *node, UpdateOrder *order)
{
	if (!node)
		return NULL;
	if (IsA(node, Var))
	{
		Var		   *v = (Var *) node;

		/* EXCLUDED (VALUES) and the old values inside a copy stay untouched. */
		if (v->varlevelsup == 0 && reads_assignment(v, order))
		{
			TargetEntry *previous = order->targets[v->varattno];

			if (!previous || unsafe_to_copy((Node *) previous->expr, order))
				ereport(ERROR,
						(errcode(ERRCODE_FEATURE_NOT_SUPPORTED),
						 errmsg("cannot safely reuse this earlier SET expression")));
			return (Node *) copyObject(previous->expr);
		}
	}
	if (IsA(node, SubLink))
	{
		/* The subquery has its own range table. Only inspect outer refs. */
		foreach_ptr(Node, ref, pull_vars_of_level(node, 0))
			if (IsA(ref, Var) && reads_assignment((Var *) ref, order))
				ereport(ERROR,
						(errcode(ERRCODE_FEATURE_NOT_SUPPORTED),
						 errmsg("subquery referencing an earlier SET target is not supported")));
		return copyObject(node);
	}
	return expression_tree_mutator(node, substitute_assignment, order);
}

/* The rewriter expanded DEFAULT and coerced values, but sorted by attnum. */
static void
order_assignments(Query *query, Relation rel, List *names, List *targets)
{
	UpdateOrder order = {.rt = query->resultRelation,
		.natts = RelationGetDescr(rel)->natts, .remaining = 128};

	order.targets = palloc0_array(TargetEntry *, order.natts + 1);
	foreach_node(TargetEntry, tle, targets)
		if (!tle->resjunk && tle->resno > 0 && tle->resno <= order.natts)
			order.targets[tle->resno] = tle;

	foreach_ptr(char, name, names)
	{
		AttrNumber	attno = get_attnum(RelationGetRelid(rel), name);
		TargetEntry *tle;

		if (attno <= 0 || attno > order.natts || bms_is_member(attno, order.assigned) ||
			(!order.targets[attno] && !TupleDescAttr(RelationGetDescr(rel), attno - 1)->attgenerated))
			ereport(ERROR,
					(errcode(ERRCODE_FEATURE_NOT_SUPPORTED),
					 errmsg("cannot determine SET order for column \"%s\"", name)));
		/* The rewriter removes generated = DEFAULT. It is legal, but there
		 * is no value to substitute if a later assignment needs it. */
		tle = order.targets[attno];
		if (tle && order.assigned)
			tle->expr = (Expr *) substitute_assignment((Node *) tle->expr, &order);
		order.assigned = bms_add_member(order.assigned, attno);
	}
	pfree(order.targets);
	bms_free(order.assigned);
}

#define UPDATE_MARKER "*pg_mysql_changed*"

static Var *
returning_var(Query *query, Form_pg_attribute attr, VarReturningType which)
{
	Var		   *v = makeVar(query->resultRelation, attr->attnum, attr->atttypid,
							attr->atttypmod, attr->attcollation, 0);

	v->varreturningtype = which;
	return v;
}

static Expr *
returning_image(Query *query, RangeTblEntry *rte, TupleDesc desc, bool whole,
				VarReturningType which)
{
	RowExpr    *row;

	if (whole)
	{
		Var		   *v = makeWholeRowVar(rte, query->resultRelation, 0, false);

		v->varreturningtype = which;
		return (Expr *) v;
	}

	row = makeNode(RowExpr);
	row->row_typeid = RECORDOID;
	row->row_format = COERCE_IMPLICIT_CAST;
	row->location = -1;
	foreach_node(TargetEntry, tle, query->targetList)
	{
		Form_pg_attribute attr;

		if (tle->resjunk)
			continue;
		attr = TupleDescAttr(desc, tle->resno - 1);
		row->args = lappend(row->args, returning_var(query, attr, which));
		row->colnames = lappend(row->colnames, makeString(pstrdup(NameStr(attr->attname))));
	}
	return (Expr *) row;
}

/*
 * For ordinary integer and boolean columns, IS DISTINCT FROM is a
 * NULL-safe image comparison. Avoid constructing two records per counter
 * update. A bare self-assignment cannot change a column by itself.
 */
static Expr *
scalar_change(Query *query, TupleDesc desc)
{
	List	   *changes = NIL;

	foreach_node(TargetEntry, tle, query->targetList)
	{
		Form_pg_attribute attr;
		DistinctExpr *expr;
		Oid			type;

		if (tle->resjunk)
			continue;
		if (IsA(tle->expr, Var))
		{
			Var		   *v = (Var *) tle->expr;

			if (v->varno == query->resultRelation && !v->varlevelsup &&
				v->varattno == tle->resno)
				continue;
		}

		attr = TupleDescAttr(desc, tle->resno - 1);
		type = attr->atttypid;
		if (type != INT2OID && type != INT4OID && type != INT8OID && type != BOOLOID)
			return NULL;
		expr = makeNode(DistinctExpr);
		expr->opno = lookup_type_cache(type, TYPECACHE_EQ_OPR)->eq_opr;
		expr->opfuncid = get_opcode(expr->opno);
		expr->opresulttype = BOOLOID;
		expr->args = list_make2(returning_var(query, attr, VAR_RETURNING_OLD),
								returning_var(query, attr, VAR_RETURNING_NEW));
		expr->location = -1;
		changes = lappend(changes, expr);
	}
	if (!changes)
		return (Expr *) makeBoolConst(false, false);
	if (list_length(changes) == 1)
		return linitial(changes);
	return makeBoolExpr(OR_EXPR, changes, -1);
}

/* Compare final stored values. Never filter the input or skip an UPDATE. */
static Expr *
changed_expression(Query *query, RangeTblEntry *rte, Relation rel)
{
	TupleDesc	desc = RelationGetDescr(rel);
	bool		whole = (rel->trigdesc && rel->trigdesc->trig_update_before_row) ||
		(desc->constr && desc->constr->has_generated_stored);

	if (!whole)
	{
		Expr	   *changed = scalar_change(query, desc);

		if (changed)
			return changed;
	}

	/* SQL equality would miss changes under case-insensitive collations. */
	return (Expr *) makeFuncExpr(F_RECORD_IMAGE_NE, BOOLOID,
								 list_make2(returning_image(query, rte, desc, whole, VAR_RETURNING_OLD),
											returning_image(query, rte, desc, whole, VAR_RETURNING_NEW)),
								 InvalidOid, InvalidOid, COERCE_EXPLICIT_CALL);
}

void
mys_plan_update(Query *query, const char *source)
{
	MysStmtInfo *info = mys_current_stmt_info();
	RangeTblEntry *rte;
	Relation	rel;
	List	   *targets;
	bool		count;

	/* SPI, native SQL and other plans nested under a MySQL statement must
	 * never borrow the outer SET list. Cached plans own their source string. */
	if (!info || !source || source != info->update_source || !info->update_cols ||
		pg_mysql_parser != MYS_PARSER_MYSQL || mys_trigger_depth() ||
		!query->canSetTag || query->querySource != QSRC_ORIGINAL ||
		!query->resultRelation || query->hasRowSecurity || query->cteList)
		return;
	if (query->commandType == CMD_UPDATE)
	{
		if (query->returningList || !query->jointree ||
			list_length(query->jointree->fromlist) != 1 ||
			!IsA(linitial(query->jointree->fromlist), RangeTblRef))
			return;
		targets = query->targetList;
	}
	else if (query->onConflict && info->upsert == MYS_UPSERT_UPDATE)
		targets = query->onConflict->onConflictSet;
	else
		return;

	count = query->commandType == CMD_UPDATE && !(mys_client_caps & CLIENT_FOUND_ROWS);
	if (!count && list_length(info->update_cols) < 2)
		return;
	rte = rt_fetch(query->resultRelation, query->rtable);
	if (rte->rtekind != RTE_RELATION || rte->relkind != RELKIND_RELATION)
		return;
	rel = table_open(rte->relid, NoLock);
	if (!rel->rd_rel->relhassubclass && !rel->rd_rel->relhasrules)
	{
		if (list_length(info->update_cols) > 1)
			order_assignments(query, rel, info->update_cols, targets);
		if (count)
		{
			Expr	   *changed = changed_expression(query, rte, rel);

			query->returningOldAlias = pstrdup("old");
			query->returningNewAlias = pstrdup("new");
			query->returningList = list_make1(makeTargetEntry(changed, 1,
															  pstrdup(UPDATE_MARKER), false));
		}
	}
	table_close(rel, NoLock);
}

/*
 * A normal DML RETURNING portal fills a tuplestore first. Consume our one
 * private boolean here so large updates never spool a row per match.
 */
typedef struct UpdateReceiver
{
	DestReceiver pub;
	MysStmtInfo *info;
	EState	   *estate;
	uint64		seen;
	uint64		changed;
} UpdateReceiver;

static void
update_startup(DestReceiver *self, int operation, TupleDesc desc)
{
	if (operation != CMD_UPDATE || desc->natts != 1 ||
		TupleDescAttr(desc, 0)->atttypid != BOOLOID ||
		strcmp(NameStr(TupleDescAttr(desc, 0)->attname), UPDATE_MARKER) != 0)
		elog(ERROR, "unexpected pg_mysql UPDATE projection");
}

static bool
update_receive(TupleTableSlot *slot, DestReceiver *self)
{
	UpdateReceiver *receiver = (UpdateReceiver *) self;
	bool		isnull;
	Datum		changed = slot_getattr(slot, 1, &isnull);

	if (isnull)
		elog(ERROR, "missing pg_mysql UPDATE comparison");
	receiver->seen++;
	if (DatumGetBool(changed))
		receiver->changed++;
	return true;
}

static void
update_shutdown(DestReceiver *self)
{
	UpdateReceiver *receiver = (UpdateReceiver *) self;

	if (receiver->seen != receiver->estate->es_processed)
		elog(ERROR, "inconsistent pg_mysql UPDATE row count");
	receiver->info->changed_rows = receiver->changed;
	receiver->info->count_update = true;
}

static void
update_destroy(DestReceiver *self)
{
	/* Owned by es_query_cxt. */
}

void
mys_start_update(QueryDesc *desc)
{
	MysStmtInfo *info = mys_current_stmt_info();
	UpdateReceiver *receiver;

	if (!info || !info->update_source || info->upsert != MYS_UPSERT_NONE ||
		!desc->plannedstmt->canSetTag || mys_trigger_depth() ||
		!ActivePortal || PortalGetPrimaryStmt(ActivePortal) != desc->plannedstmt)
		return;

	if (desc->dest->mydest != DestTuplestore || (mys_client_caps & CLIENT_FOUND_ROWS))
		elog(ERROR, "unexpected destination for pg_mysql UPDATE");
	receiver = MemoryContextAllocZero(desc->estate->es_query_cxt, sizeof(*receiver));
	receiver->pub.receiveSlot = update_receive;
	receiver->pub.rStartup = update_startup;
	receiver->pub.rShutdown = update_shutdown;
	receiver->pub.rDestroy = update_destroy;
	receiver->pub.mydest = DestNone;
	receiver->info = info;
	receiver->estate = desc->estate;
	desc->dest = &receiver->pub;
}
