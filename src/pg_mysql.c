/*-------------------------------------------------------------------------
 *
 * pg_mysql.c
 *	  pg_mysql module entry point: GUCs and protocol registration.
 *
 * The extension registers its settings under the mysql.* prefix.
 *
 * Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
 * Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
 *
 *-------------------------------------------------------------------------
 */
#include "postgres.h"
#include "commands/trigger.h"

#ifndef USE_ICU
#error "pg_mysql requires a PostgreSQL build with ICU support"
#endif

#include "access/xact.h"
#include "access/xlog.h"
#include "catalog/dependency.h"
#include "catalog/pg_extension.h"
#include "catalog/pg_proc.h"
#include "commands/extension.h"
#include "executor/spi.h"
#include "fmgr.h"
#include "miscadmin.h"
#include "nodes/makefuncs.h"
#include "parser/parse_func.h"
#include "pgstat.h"
#include "storage/ipc.h"
#include "storage/lwlock.h"
#include "storage/lmgr.h"
#include "storage/proc.h"
#include "storage/shmem.h"
#include "tcop/tcopprot.h"
#include "utils/builtins.h"
#include "utils/guc.h"
#include "utils/snapmgr.h"
#include "utils/syscache.h"
#include "utils/timestamp.h"

#include "pg_mysql.h"
#include "mys_prefix.h"
#include "adapter/mysql/systemVar.h"
#include "adapter/mysql/uuidShort.h"

#define PG_MYSQL_SQL_VERSION "1.0"
PG_MODULE_MAGIC_EXT(.name = "pg_mysql", .version = PG_MYSQL_SQL_VERSION);

bool		pg_mysql_listener_on = true;
int			mys_server_id = 1;
int			pg_mysql_port = 3306;
int			pg_mysql_max_allowed_packet = 64 * 1024 * 1024;
char	   *pg_mysql_listen_addresses = NULL;
char	   *pg_mysql_database = NULL;
char	   *pg_mysql_compat_version = NULL;
int			pg_mysql_compat_version_id;
int			pg_mysql_parser = MYS_PARSER_MYSQL;
int			pg_mysql_protocol_id = 0;
bool		pg_mysql_installing_extension = false;
int			pg_mysql_auth_plugin = MYS_AUTH_CACHING_SHA2;
int			pg_mysql_deadlock_timeout = 50;
static bool pg_mysql_auto_create_extension = true;

static shmem_request_hook_type prev_shmem_request_hook = NULL;
static shmem_startup_hook_type prev_shmem_startup_hook = NULL;

static void
pg_mysql_shmem_request(void)
{
	if (prev_shmem_request_hook)
		prev_shmem_request_hook();
	RequestAddinShmemSpace(add_size(add_size(GlobalSystemVariablesShmemSize(),
											 UuidShortShmemSize()),
									mys_auth_shmem_size()));
	GlobalSystemVariablesShmemRequest();
	mys_auth_shmem_request();
}

static void
pg_mysql_shmem_startup(void)
{
	if (prev_shmem_startup_hook)
		prev_shmem_startup_hook();
	LWLockAcquire(AddinShmemInitLock, LW_EXCLUSIVE);
	GlobalSystemVariablesShmemInit();
	UuidShortShmemInit();
	mys_auth_shmem_startup();
	LWLockRelease(AddinShmemInitLock);
}

static const struct config_enum_entry auth_plugin_options[] = {
	{"caching_sha2_password", MYS_AUTH_CACHING_SHA2, false},
	{"mysql_clear_password", MYS_AUTH_CLEARTEXT, false},
	{NULL, 0, false}
};

static const struct config_enum_entry parser_options[] = {
	{"mysql", MYS_PARSER_MYSQL, false},
	{"postgres", MYS_PARSER_POSTGRES, false},
	{"postgresql", MYS_PARSER_POSTGRES, true},
	{NULL, 0, false}
};

/* MySQL encodes M.m.p as M * 10000 + m * 100 + p. */
static bool
check_compat_version(char **newval, void **extra, GucSource source)
{
	const char *p = *newval;
	int64		id = 0;

	for (int i = 0; i < 3; i++)
	{
		char	   *end;
		unsigned long component;

		if (i > 0 && *p++ != '.')
			goto invalid;
		if (*p < '0' || *p > '9')
			goto invalid;
		errno = 0;
		component = strtoul(p, &end, 10);
		if (errno == ERANGE || component > (i == 0 ? PG_INT32_MAX / 10000 : 99))
			goto invalid;
		id = id * 100 + component;
		p = end;
	}
	if (id > PG_INT32_MAX || (*p && (*p != '-' || !p[1])))
		goto invalid;
	for (; *p; p++)
		if ((unsigned char) *p <= ' ' || (unsigned char) *p > '~')
			goto invalid;

	*extra = guc_malloc(LOG, sizeof(int));
	if (!*extra)
		return false;
	*(int *) *extra = (int) id;
	return true;

invalid:
	GUC_check_errdetail("Use major.minor.patch with an optional -suffix. "
						"The minor and patch numbers must be between 0 and 99 and the version ID must fit in a signed integer.");
	return false;
}

static void
assign_compat_version(const char *newval, void *extra)
{
	pg_mysql_compat_version_id = *(int *) extra;
}

/* Serialize automatic and explicit installation in this database. */
void
pg_mysql_lock_setup(void)
{
	LockDatabaseObject(ExtensionRelationId, InvalidOid, 0, AccessExclusiveLock);
}

/*
 * Earlier development catalogs also used 1.0, but lacked the exact overload
 * needed for MySQL TIMESTAMP. Never accept a mixed parser and SQL catalog.
 */
static bool
mysql_extension_ready(void)
{
	HeapTuple	tuple;
	Oid			extid;
	Oid			argtype = TIMESTAMPTZOID;
	Oid			funcid;
	char	   *version;

	tuple = SearchSysCache1(EXTENSIONNAME, CStringGetDatum("pg_mysql"));
	if (!HeapTupleIsValid(tuple))
		return false;

	extid = ((Form_pg_extension) GETSTRUCT(tuple))->oid;
	version = TextDatumGetCString(SysCacheGetAttrNotNull(EXTENSIONNAME, tuple,
														Anum_pg_extension_extversion));
	ReleaseSysCache(tuple);
	if (strcmp(version, PG_MYSQL_SQL_VERSION) != 0)
		ereport(FATAL,
				(errcode(ERRCODE_OBJECT_NOT_IN_PREREQUISITE_STATE),
				 errmsg("pg_mysql requires SQL version %s in database \"%s\", found %s",
						PG_MYSQL_SQL_VERSION, pg_mysql_database, version),
				 errhint("Use a fresh database with matching pg_mysql files.")));
	pfree(version);

	funcid = LookupFuncName(list_make2(makeString("mysql"), makeString("unix_timestamp")),
							1, &argtype, true);
	if (!OidIsValid(funcid) || getExtensionOfObject(ProcedureRelationId, funcid) != extid)
		ereport(FATAL,
				(errcode(ERRCODE_OBJECT_NOT_IN_PREREQUISITE_STATE),
				 errmsg("incompatible pg_mysql catalog in database \"%s\": missing mysql.unix_timestamp(timestamptz)",
						pg_mysql_database),
				 errhint("Use a fresh database with matching pg_mysql files.")));
	return true;
}

/*
 * Only a MySQL connection requests installation. PG restore/upgrade sessions
 * never create objects as a side effect of starting the server. Run as the
 * authenticated role, and finish before acknowledging the MySQL handshake.
 */
void
pg_mysql_ensure_extension(void)
{
	SetCurrentStatementStartTimestamp();
	StartTransactionCommand();
	if (mysql_extension_ready())
	{
		CommitTransactionCommand();
		return;
	}
	if (!pg_mysql_auto_create_extension || IsBinaryUpgrade || RecoveryInProgress())
		ereport(FATAL,
				(errcode(ERRCODE_OBJECT_NOT_IN_PREREQUISITE_STATE),
				 errmsg("pg_mysql is not installed in database \"%s\"", pg_mysql_database),
				 errhint("Install pg_mysql on the primary as a superuser before connecting.")));
	if (!superuser())
		ereport(FATAL,
				(errcode(ERRCODE_INSUFFICIENT_PRIVILEGE),
				 errmsg("a superuser must install pg_mysql before the first MySQL connection"),
				 errhint("Run CREATE EXTENSION pg_mysql in database \"%s\".", pg_mysql_database)));
	pg_mysql_lock_setup();
	PushActiveSnapshot(GetTransactionSnapshot());
	if (!OidIsValid(get_extension_oid("pg_mysql", true)))
	{
		const char *sql = "CREATE EXTENSION IF NOT EXISTS pg_mysql";

		pgstat_report_activity(STATE_RUNNING, sql);
		debug_query_string = sql;
		PG_TRY();
		{
			if (SPI_connect() != SPI_OK_CONNECT)
				elog(ERROR, "SPI_connect failed");
			/* The extension script uses native PostgreSQL DDL, as in psql. */
			pg_mysql_installing_extension = true;
			if (SPI_execute(sql, false, 0) != SPI_OK_UTILITY)
				elog(ERROR, "could not create extension pg_mysql");
			SPI_finish();
		}
		PG_FINALLY();
		{
			pg_mysql_installing_extension = false;
			debug_query_string = NULL;
		}
		PG_END_TRY();
		ereport(LOG,
				(errmsg("pg_mysql: created extension pg_mysql in database \"%s\"",
						pg_mysql_database)));
	}
	if (!mysql_extension_ready())
		elog(ERROR, "pg_mysql installation not visible after setup");
	PopActiveSnapshot();
	CommitTransactionCommand();
	pgstat_report_activity(STATE_IDLE, NULL);
}

static bool
current_insert_ignore(void)
{
	MysStmtInfo *info = mys_current_stmt_info();

	return info != NULL && info->ignore;
}

/*
 * Reconcile the per-protocol dynamic defaults for deadlock_timeout and
 * log_lock_waits in MySQL sessions without touching native PostgreSQL sessions
 * or higher-priority GUC sources (postgresql.conf, ALTER SYSTEM/DATABASE/ROLE,
 * client, SET/SET LOCAL).  When mysql.deadlock_timeout > 0 (default 50ms),
 * log_lock_waits dynamically defaults to off so ordinary 50ms waits do not
 * flood the server log while real deadlocks still log ERROR + DETAIL.  Setting
 * mysql.deadlock_timeout = 0 restores PostgreSQL's 1000ms / on boot defaults
 * wherever stronger settings do not override them.
 */
void
mys_sync_deadlock_timeout(void)
{
	static int	last_applied_cfg = -1;
	static int	last_seen_pg_timeout = -1;
	static int	last_seen_log_lock_waits = -1;
	static TimestampTz last_reload_time = 0;
	int			target_ms;
	char		buf[32];

	if (!mys_is_mysql_session())
		return;
	if (last_applied_cfg == pg_mysql_deadlock_timeout &&
		last_seen_pg_timeout == DeadlockTimeout &&
		last_seen_log_lock_waits == (int) log_lock_waits &&
		last_reload_time == PgReloadTime)
		return;

	target_ms = pg_mysql_deadlock_timeout > 0 ?
		pg_mysql_deadlock_timeout : 1000;
	snprintf(buf, sizeof(buf), "%dms", target_ms);
	SetConfigOption("deadlock_timeout", buf, PGC_SUSET, PGC_S_DYNAMIC_DEFAULT);
	SetConfigOption("log_lock_waits",
					pg_mysql_deadlock_timeout > 0 ? "off" : "on",
					PGC_SUSET, PGC_S_DYNAMIC_DEFAULT);
	last_applied_cfg = pg_mysql_deadlock_timeout;
	last_seen_pg_timeout = DeadlockTimeout;
	last_seen_log_lock_waits = (int) log_lock_waits;
	last_reload_time = PgReloadTime;
}

void
_PG_init(void)
{
	mys_binary_ignore_hook = current_insert_ignore;
	if (!process_shared_preload_libraries_in_progress)
		ereport(ERROR,
				(errmsg("pg_mysql must be loaded via \"shared_preload_libraries\"")));

	DefineCustomBoolVariable("mysql.listener_on",
							 "Enable the MySQL protocol listener.",
							 NULL,
							 &pg_mysql_listener_on,
							 true,
							 PGC_POSTMASTER, 0,
							 NULL, NULL, NULL);

	DefineCustomIntVariable("mysql.server_id",
							"Node byte used by MySQL UUID_SHORT().",
							NULL, &mys_server_id, 1, 0, 255, PGC_POSTMASTER, 0,
							NULL, NULL, NULL);
	DefineCustomIntVariable("mysql.port",
							"Sets the MySQL TCP port the server listens on.",
							"0 disables the listener.",
							&pg_mysql_port,
							3306, 0, 65535,
							PGC_POSTMASTER, 0,
							NULL, NULL, NULL);

	DefineCustomStringVariable("mysql.listen_addresses",
							   "Addresses for the MySQL protocol listener.",
							   "Defaults to listen_addresses.",
							   &pg_mysql_listen_addresses,
							   NULL,
							   PGC_POSTMASTER, GUC_LIST_INPUT,
							   NULL, NULL, NULL);

	DefineCustomIntVariable("mysql.max_allowed_packet",
							"Maximum incoming MySQL message or accumulated long-data bytes.",
							"Set in postgresql.conf; reload to apply.",
							&pg_mysql_max_allowed_packet,
							64 * 1024 * 1024, 1024, 1024 * 1024 * 1024 - 1,
							PGC_SIGHUP, 0, NULL, NULL, NULL);

	DefineCustomStringVariable("mysql.database",
							   "PostgreSQL database that MySQL clients connect to.",
							   "MySQL databases are mapped to schemas inside this database.",
							   &pg_mysql_database,
							   "postgres",
							   PGC_SIGHUP, 0,
							   NULL, NULL, NULL);

	DefineCustomStringVariable("mysql.compat_version",
							   "MySQL compatibility version reported to clients.",
							   "Reported in the handshake, by version() and @@version.",
							   &pg_mysql_compat_version,
							   "5.7.32-log",
							   PGC_SIGHUP, 0,
							   check_compat_version, assign_compat_version, NULL);

	DefineCustomEnumVariable("mysql.parser",
							 "SQL dialect used for queries received over the MySQL protocol.",
							 NULL,
							 &pg_mysql_parser,
							 MYS_PARSER_MYSQL,
							 parser_options,
							 PGC_USERSET, 0,
							 NULL, NULL, NULL);

	DefineCustomEnumVariable("mysql.default_authentication_plugin",
							 "Authentication plugin announced to MySQL clients.",
							 "caching_sha2_password checks the PostgreSQL password verifier "
							 "after a TLS or RSA protected full authentication, then uses "
							 "the fast-auth cache.  mysql_clear_password is the legacy mode.",
							 &pg_mysql_auth_plugin,
							 MYS_AUTH_CACHING_SHA2,
							 auth_plugin_options,
							 PGC_SIGHUP, 0,
							 NULL, NULL, NULL);

	DefineCustomIntVariable("mysql.auth_cache_size",
							"Number of users in the caching_sha2_password fast-auth cache.",
							"0 disables the cache: every login does a full authentication.",
							&pg_mysql_auth_cache_size,
							1024, 0, 1000000,
							PGC_POSTMASTER, 0,
							NULL, NULL, NULL);

	DefineCustomStringVariable("mysql.rsa_private_key_file",
							   "RSA private key for the caching_sha2_password public key exchange.",
							   "Relative paths are relative to the data directory; "
							   "the key pair is generated there if the file does not exist.",
							   &pg_mysql_rsa_private_key_file,
							   "mysql_rsa_private_key.pem",
							   PGC_POSTMASTER, 0,
							   NULL, NULL, NULL);

	DefineCustomBoolVariable("mysql.statement_rollback",
							 "Roll back only the failing statement inside a transaction, as MySQL does.",
							 "Each statement in a transaction block runs under a hidden savepoint. "
							 "Off: an error aborts the whole transaction (PostgreSQL behavior).",
							 &pg_mysql_statement_rollback,
							 true,
							 PGC_USERSET, 0,
							 NULL, NULL, NULL);

	DefineCustomIntVariable("mysql.deadlock_timeout",
							"Default deadlock_timeout applied to MySQL protocol sessions.",
							"When positive, also sets log_lock_waits dynamically to off in MySQL "
							"sessions. 0 inherits PostgreSQL's defaults. Explicit settings in "
							"postgresql.conf, roles, databases, or SET commands always take precedence.",
							&pg_mysql_deadlock_timeout,
							50, 0, INT_MAX,
							PGC_SIGHUP, GUC_UNIT_MS,
							NULL, NULL, NULL);

	DefineCustomStringVariable("mysql.default_collation",
							   "Collation (in schema mysql) of string columns created without COLLATE.",
							   "MySQL compares strings case-insensitively by default. "
							   "Empty: keep the database default collation.",
							   &pg_mysql_default_collation,
							   "case_insensitive",
							   PGC_USERSET, 0,
							   NULL, NULL, NULL);

	DefineCustomBoolVariable("mysql.auto_create_extension",
							 "Install pg_mysql on the first MySQL connection by a superuser.",
							 "Disabled on standbys and during pg_upgrade. PostgreSQL connections "
							 "never install the extension automatically.",
							 &pg_mysql_auto_create_extension,
							 true,
							 PGC_POSTMASTER, 0,
							 NULL, NULL, NULL);

	prev_shmem_request_hook = shmem_request_hook;
	shmem_request_hook = pg_mysql_shmem_request;
	prev_shmem_startup_hook = shmem_startup_hook;
	shmem_startup_hook = pg_mysql_shmem_startup;

	mysql_utility_init();
	mys_prefix_init();
	mys_rewrite_init();
	mysql_fk_owner_warning_hook = mys_fk_owner_warning;

	pg_mysql_protocol_id = RegisterProtocolExtension(&mysql_protocol_config);
}
