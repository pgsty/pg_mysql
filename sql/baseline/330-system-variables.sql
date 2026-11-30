drop table if exists mys_informa_schema.base_variables cascade;
create table mys_informa_schema.base_variables(
    variable_name varchar(128),
    def_value varchar(1024),
    conf_value varchar(1024),
    sess_global_type int,
    -- sess_global_type 0: global & session, 1:global only, 2:session only, 3:session only but can select global
    sess_def_val_from_global bool,
    is_read_write bool,
    valid_result varchar(256),
    select_result_rule varchar(256),
    show_result_rule varchar(256),
    primary key(variable_name)
);
insert into mys_informa_schema.base_variables values('autocommit', '1', '1', 0, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('auto_increment_increment', '1', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('auto_increment_offset', '1', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('big_tables', '0', '0', 0, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('character_set_client', 'utf8mb4', 'utf8mb4', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('character_set_connection', 'utf8mb4', 'utf8mb4', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('character_set_results', 'utf8mb4', 'utf8mb4', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('character_set_server', 'utf8mb4', 'utf8mb4', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('character_set_database', 'utf8mb4', 'utf8mb4', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('collation_connection', 'utf8mb4_general_ci', 'utf8mb4_general_ci', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('collation_server', 'utf8mb4_general_ci', 'utf8mb4_general_ci', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('default_storage_engine', 'InnoDB', 'InnoDB', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('enforce_gtid_consistency', '0', '0', 1, true, true, '0|1', 'OFF|ON', 'OFF|ON');
insert into mys_informa_schema.base_variables values('explicit_defaults_for_timestamp', '0', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('foreign_key_checks', '1', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('ft_max_word_len', '84', '84', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('have_profiling', 'YES', 'YES', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('init_connect', '', '', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_chunk_size', '134217728', '134217728', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_dump_at_shutdown', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_dump_now', '0', '0', 1, false, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_dump_pct', '25', '25', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_filename', 'ib_buffer_pool', 'ib_buffer_pool', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_instances', '8', '8', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_load_abort', '0', '0', 1, false, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_load_at_startup', '1', '1', 1, true, false, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_load_now', '0', '0', 1, false, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('innodb_buffer_pool_size', '1073741824', '1073741824', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_checksums', '1', '1', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_flush_log_at_trx_commit', '1', '2', 1, true, true, '0|1|2', '0|1|2', '0|1|2');
insert into mys_informa_schema.base_variables values('innodb_log_buffer_size', '2097152', '2097152', 1, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_log_file_size', '33554432', '33554432', 1, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_log_files_in_group', '3', '3', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_sort_buffer_size', '1048576', '1048576', 1, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_strict_mode', '1', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_thread_concurrency', '0', '0', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_thread_sleep_delay', '10000', '10000', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('interactive_timeout', '28800', '20000', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('join_buffer_size', '262144', '8388608', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('last_insert_id', '0', '0', 2, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('license', 'GPL', 'GPL', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('long_query_time', '10', '10', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('lower_case_file_system', '0', '0', 0, true, false, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('lower_case_table_names', '1', '1', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('max_allowed_packet', '4194304', '536870912', 1, false, true, null, null, null);
insert into mys_informa_schema.base_variables values('max_connections', '151', '100', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('max_length_for_sort_data', '1024', '1024', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('max_seeks_for_key', '18446744073709551615', '18446744073709551615', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('max_sp_recursion_depth', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('max_user_connections', '0', '0', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('myisam_sort_buffer_size', '8388608', '8388608', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('myisam_stats_method', '0', '0', 0, true, true, '0|1|2', 'nulls_unequal|nulls_equal|nulls_ignored', 'nulls_unequal|nulls_equal|nulls_ignored');
insert into mys_informa_schema.base_variables values('net_buffer_length', '16384', '16384', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('net_write_timeout', '60', '60', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('optimizer_prune_level', '1', '1', 0, true, true, '0|1', null, '0|1');
insert into mys_informa_schema.base_variables values('optimizer_switch', 'index_merge=on,index_merge_union=on,index_merge_sort_union=on,index_merge_intersection=on,engine_condition_pushdown=on,index_condition_pushdown=on,mrr=on,mrr_cost_based=on,block_nested_loop=on,batched_key_access=off,materialization=on,semijoin=on,loosescan=on,firstmatch=on,duplicateweedout=on,subquery_materialization_cost_based=on,use_index_extensions=on,condition_fanout_filter=on,derived_merge=on', 'index_merge=on,index_merge_union=on,index_merge_sort_union=on,index_merge_intersection=on,engine_condition_pushdown=on,index_condition_pushdown=on,mrr=on,mrr_cost_based=on,block_nested_loop=on,batched_key_access=off,materialization=on,semijoin=on,loosescan=on,firstmatch=on,duplicateweedout=on,subquery_materialization_cost_based=on,use_index_extensions=on,condition_fanout_filter=on,derived_merge=on', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('parser_max_mem_size', '18446744073709551615', '18446744073709551615', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('performance_schema', '0', '0', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('profiling_history_size', '15', '15', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('profiling', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('query_cache_limit', '1048576', '1048576', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('query_cache_min_res_unit', '4096', '4096', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('query_cache_size', '1048576', '1048576', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('query_cache_type', '0', '1', 0, true, true, '0|1|2', 'OFF|ON|DEMAND', 'OFF|ON|DEMAND');
insert into mys_informa_schema.base_variables values('query_cache_wlock_invalidate', '0', '1', 0, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('range_alloc_block_size', '4096', '4096', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('range_optimizer_max_mem_size', '8388608', '8388608', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('rbr_exec_mode', '0', '0', 3, true, true, '0|1', 'STRICT|IDEMPOTENT', 'STRICT|IDEMPOTENT');
insert into mys_informa_schema.base_variables values('read_buffer_size', '131072', '2097152', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('require_secure_transport', '0', '0', 1, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('secure_file_priv', '', '', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('session_track_gtids', '0', '0', 0, true, true, '0|1|2', 'OFF|OWN_GTID|ALL_GTIDS', 'OFF|OWN_GTID|ALL_GTIDS');
insert into mys_informa_schema.base_variables values('session_track_schema', '1', '1', 0, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('session_track_state_change', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('session_track_system_variables', 'time_zone,autocommit,character_set_client,character_set_results,character_set_connection', 'time_zone,autocommit,character_set_client,character_set_results,character_set_connection', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('session_track_transaction_info', '0', '0', 0, true, true, '0|1', 'OFF|ON', 'OFF|ON');
insert into mys_informa_schema.base_variables values('show_create_table_verbosity', '0', '0', 0, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('sort_buffer_size', '262144', '8388608', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sql_auto_is_null', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sql_mode', 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION', 'STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sql_notes', '1', '1', 0, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('sql_quote_show_create', '1', '1', 0, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('sql_safe_updates', '0', '0', 0, true, true, '0|1', null, 'OFF|ON');
insert into mys_informa_schema.base_variables values('sql_select_limit', '18446744073709551615', '18446744073709551615', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('system_time_zone', 'CST', 'CST', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('thread_cache_size', '9', '8', 1, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('time_zone', 'SYSTEM', 'SYSTEM', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('transaction_isolation', 'REPEATABLE-READ', 'REPEATABLE-READ', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('transaction_read_only', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('tx_isolation', 'REPEATABLE-READ', 'REPEATABLE-READ', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('tx_read_only', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('unique_checks', 'on', 'on', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('version_comment', 'MySQL Server (GPL)', 'MySQL Server (GPL)', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('wait_timeout', '28800', '20000', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_default_row_format', '2', '2', 1, true, true, '0|1|2|3', 'redundant|compact|dynamic|compressed', 'redundant|compact|dynamic|compressed');
insert into mys_informa_schema.base_variables values('innodb_file_format', '1', '1', 1, true, true, '0|1', 'Antelope|Barracuda', 'Antelope|Barracuda');
insert into mys_informa_schema.base_variables values('innodb_file_format_check', '1', '1', 0, true, false, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('innodb_file_format_max', '0', '1', 1, true, true, '0|1', 'Antelope|Barracuda', 'Antelope|Barracuda');
insert into mys_informa_schema.base_variables values('innodb_file_per_table', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('collation_database', 'utf8mb4_general_ci', 'utf8mb4_general_ci', 0, true, true, null, null, null);
INSERT INTO mys_informa_schema.base_variables VALUES ('datadir', '/data/halo/', '/data/halo/', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('halo_mysql_dummy_stmt_return_ok', '1', '1', 0, true, true, '0|1', '0|1', '0|1');
insert into mys_informa_schema.base_variables values('have_query_cache', '1', '1', 1, true, false, '0|1', 'NO|YES', 'NO|YES');
insert into mys_informa_schema.base_variables values('automatic_sp_privileges', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('check_proxy_users', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('completion_type', '0', '0', 1, true, true, '0|1|2', 'NO_CHAIN|CHAIN|RELEASE', 'NO_CHAIN|CHAIN|RELEASE');
insert into mys_informa_schema.base_variables values('concurrent_insert', '1', '1', 1, true, true, '0|1|2', 'NEVER|AUTO|ALWAYS', 'NEVER|AUTO|ALWAYS');
insert into mys_informa_schema.base_variables values('connect_timeout', '10', '10', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('core_file', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('default_authentication_plugin', '0', '0', 1, true, true, '0|1', 'mysql_native_password|sha256_password', 'mysql_native_password|sha256_password');
insert into mys_informa_schema.base_variables values('default_password_lifetime', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('default_tmp_storage_engine', '0', '0', 1, true, true, '0|1|2|3|4|5|6|7', 'InnoDB|MRG_MYISAM|MyISAM|BLACKHOLE|CSV|mem|ARCHIVE|FEDERATED', 'InnoDB|MRG_MYISAM|MyISAM|BLACKHOLE|CSV|mem|ARCHIVE|FEDERATED');
insert into mys_informa_schema.base_variables values('default_week_format', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('disabled_storage_engines', '0', '0', 1, true, true, '0|1', '0|1', ' | ');
insert into mys_informa_schema.base_variables values('disconnect_on_expired_password', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('block_encryption_mode', '0', '0', 1, true, true, '0|1|2|3|4|5', 'aes-128-ecb|aes-192-ecb|aes-256-ecb|aes-128-cbc|aes-192-cbc|aes-256-cbc', 'aes-128-ecb|aes-192-ecb|aes-256-ecb|aes-128-cbc|aes-192-cbc|aes-256-cbc');
insert into mys_informa_schema.base_variables values('bulk_insert_buffer_size', '8388608', '8388608', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('binlog_cache_size', '1048576', '1048576', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('binlog_checksum', '1', '1', 1, true, true, '0|1', 'NONE|CRC32', 'NONE|CRC32');
insert into mys_informa_schema.base_variables values('binlog_error_action', '1', '1', 1, true, true, '0|1', 'IGNORE_ERROR|ABORT_SERVER', 'IGNORE_ERROR|ABORT_SERVER');
insert into mys_informa_schema.base_variables values('binlog_format', '1', '1', 1, true, true, '0|1|2', 'STATEMENT|ROW|MIXED', 'STATEMENT|ROW|MIXED');
insert into mys_informa_schema.base_variables values('binlog_group_commit_sync_delay', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('binlog_group_commit_sync_no_delay_count', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('binlog_gtid_simple_recovery', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('binlog_order_commits', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('binlog_row_image', '0', '0', 1, true, true, '0|1|2', 'FULL|MINIMAL|NOBLOB', 'FULL|MINIMAL|NOBLOB');
insert into mys_informa_schema.base_variables values('binlog_rows_query_log_events', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('binlog_stmt_cache_size', '32768', '32768', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('character_set_filesystem', '0', '0', 1, true, true, '0|1|2', 'binary|utf8|ascii', 'binary|utf8|ascii');
insert into mys_informa_schema.base_variables values('character_set_system', '1', '1', 1, true, true, '0|1|2', 'binary|utf8|ascii', 'binary|utf8|ascii');
INSERT INTO mys_informa_schema.base_variables VALUES('character_sets_dir', '/data/halo/', '/data/halo/', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('delay_key_write', '0', '0', 1, true, true, '0|1|2', 'ON|OFF|ALL', 'ON|OFF|ALL');
insert into mys_informa_schema.base_variables values('div_precision_increment', '4', '4', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('end_markers_in_json', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('eq_range_index_dive_limit', '200', '200', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('event_scheduler', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('expire_logs_days', '1', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('flush', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('flush_time', '0', '0', 0, true, true, null, null, null);
INSERT INTO mys_informa_schema.base_variables VALUES('ft_boolean_syntax', '+ -&gt;&lt;()~*:""&amp;|', '+ -&gt;&lt;()~*:""&amp;|', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('ft_min_word_len', '4', '4', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('ft_query_expansion_limit', '20', '20', 0, true, true, null, null, null);
INSERT INTO mys_informa_schema.base_variables VALUES('ft_stopword_file', '(built-in)', '(built-in)', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('general_log', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
INSERT INTO mys_informa_schema.base_variables VALUES('general_log_file', '/var/lib/mysql/data/hostname.log', '/var/lib/mysql/data/hostname.log', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('group_concat_max_len', '1024', '1024', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('gtid_executed_compression_period', '1000', '1000', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('gtid_mode', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
INSERT INTO mys_informa_schema.base_variables VALUES('gtid_next', 'AUTOMATIC', 'AUTOMATIC', 0, true, false, null, null, null);
INSERT INTO mys_informa_schema.base_variables VALUES('gtid_owned', '', '', 0, true, false, null, null, null);
INSERT INTO mys_informa_schema.base_variables VALUES('gtid_purged', '', '', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('host_cache_size', '228', '228', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('internal_tmp_disk_storage_engine', '0', '0', 1, true, true, '0|1', 'INNODB|MYISAM', 'INNODB|MYISAM');
insert into mys_informa_schema.base_variables values('keep_files_on_create', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('key_buffer_size', '4194304', '4194304', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('updatable_views_with_limit', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|YES');
insert into mys_informa_schema.base_variables values('thread_handling', '0', '0', 1, true, true, '0|1|2', 'one-thread-per-connection|one-thread-for-all-connections|pool-of-threads', 'one-thread-per-connection|one-thread-for-all-connections|pool-of-threads');
insert into mys_informa_schema.base_variables values('thread_stack', '262144', '262144', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('tmp_table_size', '16777216', '16777216', 0, true, true, null, null, null);
INSERT INTO mys_informa_schema.base_variables VALUES('tmpdir', '/tmp', '/tmp', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('transaction_alloc_block_size', '8192', '8192', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('transaction_prealloc_size', '4096', '4096', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('transaction_write_set_extraction', '0', '0', 1, true, true, '0|1|2', 'OFF|MURMUR32|XXHASH6', 'OFF|MURMUR32|XXHASH6');
insert into mys_informa_schema.base_variables values('table_definition_cache', '464', '464', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('table_open_cache', '128', '128', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('table_open_cache_instances', '16', '16', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sync_binlog', '1', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sync_master_info', '10000', '10000', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sync_relay_log', '10000', '10000', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sync_relay_log_info', '10000', '10000', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sync_frm', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('super_read_only', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('stored_program_cache', '256', '256', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sql_big_selects', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('sql_buffer_result', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('sql_log_bin', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('sql_log_off', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('sql_slave_skip_counter', '0', '0', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('sql_warnings', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
INSERT INTO mys_informa_schema.base_variables VALUES('socket', '/tmp/mysql.sock', '/tmp/mysql.sock', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('slow_launch_time', '2', '2', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('slow_query_log', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
INSERT INTO mys_informa_schema.base_variables VALUES('slow_query_log_file', '/var/lib/mysql/data/slow.log', '/var/lib/mysql/data/slow.log', 0, true, false, null, null, null);
insert into mys_informa_schema.base_variables values('skip_external_locking', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('skip_name_resolve', '1', '1', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('skip_networking', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('skip_show_database', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('show_compatibility_56', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('sha256_password_proxy_users', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('server_id', '1', '1', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('server_id_bits', '32', '32', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('read_only', '0', '0', 1, true, true, '0|1', '0|1', 'OFF|ON');
insert into mys_informa_schema.base_variables values('read_rnd_buffer_size', '8388608', '8388608', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('query_alloc_block_size', '8192', '8192', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('query_prealloc_size', '8192', '8192', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('preload_buffer_size', '32768', '32768', 0, true, true, null, null, null);
insert into mys_informa_schema.base_variables values('innodb_lock_wait_timeout', '50', '50', 0, true, true, null, null, null);

drop view if exists mys_informa_schema.empty_session_variables;
create view mys_informa_schema.empty_session_variables as
select
    variable_name::varchar(128) as variable_name,
    ''::varchar(1024) as value
from mys_informa_schema.base_variables;

drop view if exists mys_informa_schema.empty_global_variables;
create view mys_informa_schema.empty_global_variables as
select
    variable_name::varchar(128) as variable_name,
    ''::varchar(1024) as value
from mys_informa_schema.base_variables;

DROP FUNCTION IF EXISTS mysql.set_system_variable(pg_catalog.text, pg_catalog.text, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.set_system_variable(pg_catalog.text, pg_catalog.text, pg_catalog.bool)
RETURNS pg_catalog.bool
AS '$libdir/pg_mysql', 'setSystemVariable'
LANGUAGE C VOLATILE;

DROP FUNCTION IF EXISTS mysql.set_system_session_variable(pg_catalog.text, pg_catalog.anycompatible) cascade;
CREATE OR REPLACE FUNCTION mysql.set_system_session_variable(pg_catalog.text, pg_catalog.anycompatible)
RETURNS void
AS
$$
DECLARE
    system_var_name pg_catalog.text;
    system_var_value pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
    set_ret pg_catalog.bool;
BEGIN
    system_var_name := $1;
    system_var_value := $2::text;
    is_session_sys_var := true;
    set_ret := mysql.set_system_variable(system_var_name, system_var_value, is_session_sys_var);
    if set_ret = true then
        -- do nothing;
    else
        raise exception 'Unknown system variable ''%''', system_var_name;
    end if;
END
$$
VOLATILE LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.set_system_global_variable(pg_catalog.text, pg_catalog.anycompatible) cascade;
CREATE OR REPLACE FUNCTION mysql.set_system_global_variable(pg_catalog.text, pg_catalog.anycompatible)
RETURNS void
AS
$$
DECLARE
    system_var_name pg_catalog.text;
    system_var_value pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
    set_ret pg_catalog.bool;
BEGIN
    system_var_name := $1;
    system_var_value := $2::text;
    is_session_sys_var := false;
    set_ret := mysql.set_system_variable(system_var_name, system_var_value, is_session_sys_var);
    if set_ret = true then
        -- do nothing;
    else
        raise exception 'Unknown system variable ''%''', system_var_name;
    end if;
END
$$
VOLATILE LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.get_system_variable(pg_catalog.text, pg_catalog.bool) cascade;
CREATE OR REPLACE FUNCTION mysql.get_system_variable(pg_catalog.text, pg_catalog.bool)
RETURNS pg_catalog.text
AS '$libdir/pg_mysql', 'getSystemVariable'
LANGUAGE C STRICT STABLE;

DROP FUNCTION IF EXISTS mysql.get_system_session_variable(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.get_system_session_variable(pg_catalog.text)
RETURNS text
AS
$$
DECLARE
    get_ret pg_catalog.text;
    system_var_name pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
BEGIN
    system_var_name := $1;
    is_session_sys_var := true;

    get_ret := mysql.get_system_variable(system_var_name, is_session_sys_var);
    return get_ret;
END
$$
STABLE LANGUAGE 'plpgsql';

DROP FUNCTION IF EXISTS mysql.get_system_global_variable(pg_catalog.text) cascade;
CREATE OR REPLACE FUNCTION mysql.get_system_global_variable(pg_catalog.text)
RETURNS text
AS
$$
DECLARE
    get_ret pg_catalog.text;
    system_var_name pg_catalog.text;
    is_session_sys_var pg_catalog.bool;
BEGIN
    system_var_name := $1;
    is_session_sys_var := false;

    get_ret := mysql.get_system_variable(system_var_name, is_session_sys_var);
    return get_ret;
END
$$
STABLE LANGUAGE 'plpgsql';

