# Execution order for the pg_mysql 1.0 installation script.
BASELINE_PARTS = \
	sql/baseline/00-init.sql \
	sql/baseline/10-type.sql \
	sql/baseline/20-cast.sql \
	sql/baseline/30-op-cmp.sql \
	sql/baseline/31-op-math.sql \
	sql/baseline/32-op-bit.sql \
	sql/baseline/33-op-like.sql \
	sql/baseline/40-func-if.sql \
	sql/baseline/41-func-flow.sql \
	sql/baseline/42-func-str.sql \
	sql/baseline/43-func-num.sql \
	sql/baseline/44-func-time.sql \
	sql/baseline/45-func-agg.sql \
	sql/baseline/46-func-sess.sql \
	sql/baseline/47-func-var.sql \
	sql/baseline/48-func-ddl.sql \
	sql/baseline/50-bin.sql \
	sql/baseline/55-index.sql \
	sql/baseline/60-show.sql \
	sql/baseline/70-info.sql \
	sql/baseline/71-perf.sql \
	sql/baseline/80-data.sql \
	sql/baseline/81-data-column.sql \
	sql/baseline/82-data-srs.sql \
	sql/baseline/85-view.sql \
	sql/baseline/90-grant.sql
