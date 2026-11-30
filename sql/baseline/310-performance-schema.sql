DROP TABLE IF EXISTS performance_schema.accounts;
CREATE TABLE performance_schema.accounts (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  CURRENT_CONNECTIONS bigint NOT NULL,
  TOTAL_CONNECTIONS bigint NOT NULL
  --UNIQUE ACCOUNT (USER,HOST)
);

CREATE TYPE performance_schema.enum_bin_log_trans_comp_stats_log_type as enum('BINARY','RELAY'); 
DROP TABLE IF EXISTS performance_schema.binary_log_transaction_compression_stats;
CREATE TABLE performance_schema.binary_log_transaction_compression_stats (
  LOG_TYPE performance_schema.enum_bin_log_trans_comp_stats_log_type NOT NULL ,
  --LOG_TYPE enum('BINARY','RELAY') NOT NULL ,
  COMPRESSION_TYPE varchar(64) NOT NULL ,
  TRANSACTION_COUNTER bigint NOT NULL ,
  COMPRESSED_BYTES_COUNTER bigint NOT NULL ,
  UNCOMPRESSED_BYTES_COUNTER bigint NOT NULL ,
  COMPRESSION_PERCENTAGE mysql.smallint NOT NULL ,
  FIRST_TRANSACTION_ID text ,
  FIRST_TRANSACTION_COMPRESSED_BYTES bigint NOT NULL ,
  FIRST_TRANSACTION_UNCOMPRESSED_BYTES bigint NOT NULL ,
  FIRST_TRANSACTION_TIMESTAMP timestamp(6) NULL DEFAULT NULL ,
  LAST_TRANSACTION_ID text ,
  LAST_TRANSACTION_COMPRESSED_BYTES bigint NOT NULL ,
  LAST_TRANSACTION_UNCOMPRESSED_BYTES bigint NOT NULL ,
  LAST_TRANSACTION_TIMESTAMP timestamp(6) NULL DEFAULT NULL 
);

DROP TABLE IF EXISTS performance_schema.cond_instances;
CREATE TABLE performance_schema.cond_instances (
  NAME varchar(128) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX name on performance_schema.cond_instances(name);

DROP TABLE IF EXISTS performance_schema.data_lock_waits;
CREATE TABLE performance_schema.data_lock_waits (
  ENGINE varchar(32) NOT NULL,
  REQUESTING_ENGINE_LOCK_ID varchar(128) NOT NULL,
  REQUESTING_ENGINE_TRANSACTION_ID bigint DEFAULT NULL,
  REQUESTING_THREAD_ID bigint DEFAULT NULL,
  REQUESTING_EVENT_ID bigint DEFAULT NULL,
  REQUESTING_OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  BLOCKING_ENGINE_LOCK_ID varchar(128) NOT NULL,
  BLOCKING_ENGINE_TRANSACTION_ID bigint DEFAULT NULL,
  BLOCKING_THREAD_ID bigint DEFAULT NULL,
  BLOCKING_EVENT_ID bigint DEFAULT NULL,
  BLOCKING_OBJECT_INSTANCE_BEGIN bigint NOT NULL
);
CREATE INDEX REQUESTING_ENGINE_LOCK_ID on performance_schema.data_lock_waits(REQUESTING_ENGINE_LOCK_ID, ENGINE);
CREATE INDEX BLOCKING_ENGINE_LOCK_ID on performance_schema.data_lock_waits(BLOCKING_ENGINE_LOCK_ID, ENGINE);
CREATE INDEX REQUESTING_ENGINE_TRANSACTION_ID on performance_schema.data_lock_waits(REQUESTING_ENGINE_TRANSACTION_ID, ENGINE);
CREATE INDEX BLOCKING_ENGINE_TRANSACTION_ID on performance_schema.data_lock_waits(BLOCKING_ENGINE_TRANSACTION_ID, ENGINE);
CREATE INDEX REQUESTING_THREAD_ID on performance_schema.data_lock_waits(REQUESTING_THREAD_ID, REQUESTING_EVENT_ID);
CREATE INDEX BLOCKING_THREAD_ID on performance_schema.data_lock_waits(BLOCKING_THREAD_ID, BLOCKING_EVENT_ID);

DROP TABLE IF EXISTS performance_schema.data_locks;
CREATE TABLE performance_schema.data_locks (
  ENGINE varchar(32) NOT NULL,
  ENGINE_LOCK_ID varchar(128) NOT NULL,
  ENGINE_TRANSACTION_ID bigint DEFAULT NULL,
  THREAD_ID bigint DEFAULT NULL,
  EVENT_ID bigint DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  PARTITION_NAME varchar(64) DEFAULT NULL,
  SUBPARTITION_NAME varchar(64) DEFAULT NULL,
  INDEX_NAME varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  LOCK_TYPE varchar(32) NOT NULL,
  LOCK_MODE varchar(32) NOT NULL,
  LOCK_STATUS varchar(32) NOT NULL,
  LOCK_DATA varchar(8192) DEFAULT NULL,
  PRIMARY KEY (ENGINE_LOCK_ID,ENGINE)
);
CREATE INDEX ENGINE_TRANSACTION_ID on performance_schema.data_locks(ENGINE_TRANSACTION_ID, ENGINE);
CREATE INDEX THREAD_ID on performance_schema.data_locks(THREAD_ID, EVENT_ID);
CREATE INDEX OBJECT_SCHEMA on performance_schema.data_locks(OBJECT_SCHEMA, OBJECT_NAME, PARTITION_NAME, SUBPARTITION_NAME);

create type performance_schema.enum_error_log_prio as enum('System','Error','Warning','Note');
DROP TABLE IF EXISTS performance_schema.error_log;
CREATE TABLE performance_schema.error_log (
  LOGGED timestamp(6) NOT NULL,
  THREAD_ID bigint DEFAULT NULL,
  PRIO performance_schema.enum_error_log_prio NOT NULL,
  --PRIO enum('System','Error','Warning','Note') NOT NULL,
  ERROR_CODE varchar(10) DEFAULT NULL,
  SUBSYSTEM varchar(7) DEFAULT NULL,
  DATA text NOT NULL,
  PRIMARY KEY (LOGGED)
);
CREATE INDEX THREAD_ID_ on performance_schema.error_log(THREAD_ID);
CREATE INDEX PRIO on performance_schema.error_log(PRIO);
CREATE INDEX ERROR_CODE on performance_schema.error_log(ERROR_CODE);
CREATE INDEX SUBSYSTEM on performance_schema.error_log(SUBSYSTEM);

DROP TABLE IF EXISTS performance_schema.events_errors_summary_by_account_by_error;
CREATE TABLE performance_schema.events_errors_summary_by_account_by_error (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  ERROR_NUMBER int DEFAULT NULL,
  ERROR_NAME varchar(64) DEFAULT NULL,
  SQL_STATE varchar(5) DEFAULT NULL,
  SUM_ERROR_RAISED bigint NOT NULL,
  SUM_ERROR_HANDLED bigint NOT NULL,
  FIRST_SEEN timestamp NULL DEFAULT NULL,
  LAST_SEEN timestamp NULL DEFAULT NULL
  --UNIQUE ACCOUNT (USER,HOST,ERROR_NUMBER)
);

DROP TABLE IF EXISTS performance_schema.events_errors_summary_by_host_by_error;
CREATE TABLE performance_schema.events_errors_summary_by_host_by_error (
  HOST char(255) DEFAULT NULL,
  ERROR_NUMBER int DEFAULT NULL,
  ERROR_NAME varchar(64) DEFAULT NULL,
  SQL_STATE varchar(5) DEFAULT NULL,
  SUM_ERROR_RAISED bigint NOT NULL,
  SUM_ERROR_HANDLED bigint NOT NULL,
  FIRST_SEEN timestamp NULL DEFAULT NULL,
  LAST_SEEN timestamp NULL DEFAULT NULL
);
CREATE UNIQUE INDEX HOST ON performance_schema.events_errors_summary_by_host_by_error(HOST,ERROR_NUMBER);

DROP TABLE IF EXISTS performance_schema.events_errors_summary_by_thread_by_error;
CREATE TABLE performance_schema.events_errors_summary_by_thread_by_error (
  THREAD_ID bigint NOT NULL,
  ERROR_NUMBER int DEFAULT NULL,
  ERROR_NAME varchar(64) DEFAULT NULL,
  SQL_STATE varchar(5) DEFAULT NULL,
  SUM_ERROR_RAISED bigint NOT NULL,
  SUM_ERROR_HANDLED bigint NOT NULL,
  FIRST_SEEN timestamp NULL DEFAULT NULL,
  LAST_SEEN timestamp NULL DEFAULT NULL
);
CREATE UNIQUE INDEX THREAD_ID_eesbtbe ON performance_schema.events_errors_summary_by_thread_by_error(THREAD_ID,ERROR_NUMBER);

DROP TABLE IF EXISTS performance_schema.events_errors_summary_by_user_by_error;
CREATE TABLE performance_schema.events_errors_summary_by_user_by_error (
  "user" char(32) DEFAULT NULL,
  ERROR_NUMBER int DEFAULT NULL,
  ERROR_NAME varchar(64) DEFAULT NULL,
  SQL_STATE varchar(5) DEFAULT NULL,
  SUM_ERROR_RAISED bigint NOT NULL,
  SUM_ERROR_HANDLED bigint NOT NULL,
  FIRST_SEEN timestamp NULL DEFAULT NULL,
  LAST_SEEN timestamp NULL DEFAULT NULL
  --UNIQUE USER_eesbube (USER,ERROR_NUMBER)
);

DROP TABLE IF EXISTS performance_schema.events_errors_summary_global_by_error;
CREATE TABLE performance_schema.events_errors_summary_global_by_error (
  ERROR_NUMBER int DEFAULT NULL,
  ERROR_NAME varchar(64) DEFAULT NULL,
  SQL_STATE varchar(5) DEFAULT NULL,
  SUM_ERROR_RAISED bigint NOT NULL,
  SUM_ERROR_HANDLED bigint NOT NULL,
  FIRST_SEEN timestamp NULL DEFAULT NULL,
  LAST_SEEN timestamp NULL DEFAULT NULL
);
CREATE UNIQUE INDEX ERROR_NUMBER ON performance_schema.events_errors_summary_global_by_error(ERROR_NUMBER);

create type performance_schema.enum_evs_st_cur_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_stages_current;
CREATE TABLE performance_schema.events_stages_current (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  WORK_COMPLETED bigint DEFAULT NULL,
  WORK_ESTIMATED bigint DEFAULT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_st_cur_nes_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

create type performance_schema.enum_evs_st_his_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_stages_history;
CREATE TABLE performance_schema.events_stages_history (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  WORK_COMPLETED bigint DEFAULT NULL,
  WORK_ESTIMATED bigint DEFAULT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_st_his_nes_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

create type performance_schema.enum_evs_st_his_long_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_stages_history_long;
CREATE TABLE performance_schema.events_stages_history_long (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  WORK_COMPLETED bigint DEFAULT NULL,
  WORK_ESTIMATED bigint DEFAULT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_st_his_long_nes_event_type DEFAULT NULL
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL
);

DROP TABLE IF EXISTS performance_schema.events_stages_summary_by_account_by_event_name;
CREATE TABLE performance_schema.events_stages_summary_by_account_by_event_name (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL
  --UNIQUE ACCOUNT_essyaye (USER,HOST,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_stages_summary_by_host_by_event_name;
CREATE TABLE performance_schema.events_stages_summary_by_host_by_event_name (
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL
);
CREATE UNIQUE INDEX HOST_essbben ON performance_schema.events_stages_summary_by_host_by_event_name(HOST,EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.events_stages_summary_by_thread_by_event_name;
CREATE TABLE performance_schema.events_stages_summary_by_thread_by_event_name (
  THREAD_ID bigint NOT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_stages_summary_by_user_by_event_name;
CREATE TABLE performance_schema.events_stages_summary_by_user_by_event_name (
  "user" char(32) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL
  --UNIQUE USER_essbuben (USER,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_stages_summary_global_by_event_name;
CREATE TABLE performance_schema.events_stages_summary_global_by_event_name (
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  PRIMARY KEY (EVENT_NAME)
);

create type performance_schema.enum_evs_stmts_cur_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
create type performance_schema.enum_evs_stmts_cur_exe_engine as enum('PRIMARY','SECONDARY');
DROP TABLE IF EXISTS performance_schema.events_statements_current;
CREATE TABLE performance_schema.events_statements_current (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  LOCK_TIME bigint NOT NULL,
  SQL_TEXT text,
  DIGEST varchar(64) DEFAULT NULL,
  DIGEST_TEXT text,
  CURRENT_SCHEMA_ varchar(64) DEFAULT NULL,
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint DEFAULT NULL,
  MYSQL_ERRNO int DEFAULT NULL,
  RETURNED_SQLSTATE varchar(5) DEFAULT NULL,
  MESSAGE_TEXT varchar(128) DEFAULT NULL,
  ERRORS bigint NOT NULL,
  WARNINGS bigint NOT NULL,
  ROWS_AFFECTED bigint NOT NULL,
  ROWS_SENT bigint NOT NULL,
  ROWS_EXAMINED bigint NOT NULL,
  CREATED_TMP_DISK_TABLES bigint NOT NULL,
  CREATED_TMP_TABLES bigint NOT NULL,
  SELECT_FULL_JOIN bigint NOT NULL,
  SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SELECT_RANGE bigint NOT NULL,
  SELECT_RANGE_CHECK bigint NOT NULL,
  SELECT_SCAN bigint NOT NULL,
  SORT_MERGE_PASSES bigint NOT NULL,
  SORT_RANGE bigint NOT NULL,
  SORT_ROWS bigint NOT NULL,
  SORT_SCAN bigint NOT NULL,
  NO_INDEX_USED bigint NOT NULL,
  NO_GOOD_INDEX_USED bigint NOT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_stmts_cur_nes_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  NESTING_EVENT_LEVEL int DEFAULT NULL,
  STATEMENT_ID bigint DEFAULT NULL,
  CPU_TIME bigint NOT NULL,
  EXECUTION_ENGINE performance_schema.enum_evs_stmts_cur_exe_engine DEFAULT NULL,
  --EXECUTION_ENGINE enum('PRIMARY','SECONDARY') DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

DROP TABLE IF EXISTS performance_schema.events_statements_histogram_by_digest;
CREATE TABLE performance_schema.events_statements_histogram_by_digest (
  SCHEMA_NAME varchar(64) DEFAULT NULL,
  DIGEST varchar(64) DEFAULT NULL,
  BUCKET_NUMBER int NOT NULL,
  BUCKET_TIMER_LOW bigint NOT NULL,
  BUCKET_TIMER_HIGH bigint NOT NULL,
  COUNT_BUCKET bigint NOT NULL,
  COUNT_BUCKET_AND_LOWER bigint NOT NULL,
  BUCKET_QUANTILE decimal(7,6) NOT NULL
);
CREATE UNIQUE INDEX SCHEMA_NAME ON performance_schema.events_statements_histogram_by_digest(SCHEMA_NAME, DIGEST, BUCKET_NUMBER);

DROP TABLE IF EXISTS performance_schema.events_statements_histogram_global;
CREATE TABLE performance_schema.events_statements_histogram_global (
  BUCKET_NUMBER int NOT NULL,
  BUCKET_TIMER_LOW bigint NOT NULL,
  BUCKET_TIMER_HIGH bigint NOT NULL,
  COUNT_BUCKET bigint NOT NULL,
  COUNT_BUCKET_AND_LOWER bigint NOT NULL,
  BUCKET_QUANTILE decimal(7,6) NOT NULL,
  PRIMARY KEY (BUCKET_NUMBER)
);

create type performance_schema.enum_evs_stmts_his_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
create type performance_schema.enum_evs_stmts_his_exe_engine as enum('PRIMARY','SECONDARY');
DROP TABLE IF EXISTS performance_schema.events_statements_history;
CREATE TABLE performance_schema.events_statements_history (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  LOCK_TIME bigint NOT NULL,
  SQL_TEXT text,
  DIGEST varchar(64) DEFAULT NULL,
  DIGEST_TEXT text,
  CURRENT_SCHEMA_ varchar(64) DEFAULT NULL,
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint DEFAULT NULL,
  MYSQL_ERRNO int DEFAULT NULL,
  RETURNED_SQLSTATE varchar(5) DEFAULT NULL,
  MESSAGE_TEXT varchar(128) DEFAULT NULL,
  ERRORS bigint NOT NULL,
  WARNINGS bigint NOT NULL,
  ROWS_AFFECTED bigint NOT NULL,
  ROWS_SENT bigint NOT NULL,
  ROWS_EXAMINED bigint NOT NULL,
  CREATED_TMP_DISK_TABLES bigint NOT NULL,
  CREATED_TMP_TABLES bigint NOT NULL,
  SELECT_FULL_JOIN bigint NOT NULL,
  SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SELECT_RANGE bigint NOT NULL,
  SELECT_RANGE_CHECK bigint NOT NULL,
  SELECT_SCAN bigint NOT NULL,
  SORT_MERGE_PASSES bigint NOT NULL,
  SORT_RANGE bigint NOT NULL,
  SORT_ROWS bigint NOT NULL,
  SORT_SCAN bigint NOT NULL,
  NO_INDEX_USED bigint NOT NULL,
  NO_GOOD_INDEX_USED bigint NOT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_stmts_his_nes_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  NESTING_EVENT_LEVEL int DEFAULT NULL,
  STATEMENT_ID bigint DEFAULT NULL,
  CPU_TIME bigint NOT NULL,
  EXECUTION_ENGINE performance_schema.enum_evs_stmts_his_exe_engine DEFAULT NULL,
  --EXECUTION_ENGINE enum('PRIMARY','SECONDARY') DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

create type performance_schema.enum_evs_stmts_his_long_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
create type performance_schema.enum_evs_stmts_his_long_exe_engine as enum('PRIMARY','SECONDARY');
DROP TABLE IF EXISTS performance_schema.events_statements_history_long;
CREATE TABLE performance_schema.events_statements_history_long (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  LOCK_TIME bigint NOT NULL,
  SQL_TEXT text,
  DIGEST varchar(64) DEFAULT NULL,
  DIGEST_TEXT text,
  CURRENT_SCHEMA_ varchar(64) DEFAULT NULL,
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint DEFAULT NULL,
  MYSQL_ERRNO int DEFAULT NULL,
  RETURNED_SQLSTATE varchar(5) DEFAULT NULL,
  MESSAGE_TEXT varchar(128) DEFAULT NULL,
  ERRORS bigint NOT NULL,
  WARNINGS bigint NOT NULL,
  ROWS_AFFECTED bigint NOT NULL,
  ROWS_SENT bigint NOT NULL,
  ROWS_EXAMINED bigint NOT NULL,
  CREATED_TMP_DISK_TABLES bigint NOT NULL,
  CREATED_TMP_TABLES bigint NOT NULL,
  SELECT_FULL_JOIN bigint NOT NULL,
  SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SELECT_RANGE bigint NOT NULL,
  SELECT_RANGE_CHECK bigint NOT NULL,
  SELECT_SCAN bigint NOT NULL,
  SORT_MERGE_PASSES bigint NOT NULL,
  SORT_RANGE bigint NOT NULL,
  SORT_ROWS bigint NOT NULL,
  SORT_SCAN bigint NOT NULL,
  NO_INDEX_USED bigint NOT NULL,
  NO_GOOD_INDEX_USED bigint NOT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_stmts_his_long_nes_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  NESTING_EVENT_LEVEL int DEFAULT NULL,
  STATEMENT_ID bigint DEFAULT NULL,
  CPU_TIME bigint NOT NULL,
  EXECUTION_ENGINE performance_schema.enum_evs_stmts_his_long_exe_engine DEFAULT NULL
  --EXECUTION_ENGINE enum('PRIMARY','SECONDARY') DEFAULT NULL
);

DROP TABLE IF EXISTS performance_schema.events_statements_summary_by_account_by_event_name;
CREATE TABLE performance_schema.events_statements_summary_by_account_by_event_name (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL
  --UNIQUE ACCOUNT_essbben (USER,HOST,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_statements_summary_by_digest;
CREATE TABLE performance_schema.events_statements_summary_by_digest (
  SCHEMA_NAME varchar(64) DEFAULT NULL,
  DIGEST varchar(64) DEFAULT NULL,
  DIGEST_TEXT text,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL,
  FIRST_SEEN timestamp(6) NOT NULL,
  LAST_SEEN timestamp(6) NOT NULL,
  QUANTILE_95 bigint NOT NULL,
  QUANTILE_99 bigint NOT NULL,
  QUANTILE_999 bigint NOT NULL,
  QUERY_SAMPLE_TEXT text,
  QUERY_SAMPLE_SEEN timestamp(6) NOT NULL,
  QUERY_SAMPLE_TIMER_WAIT bigint NOT NULL
);
CREATE UNIQUE INDEX SCHEMA_NAME_essbd ON performance_schema.events_statements_summary_by_digest(SCHEMA_NAME,DIGEST);

DROP TABLE IF EXISTS performance_schema.events_statements_summary_by_host_by_event_name;
CREATE TABLE performance_schema.events_statements_summary_by_host_by_event_name (
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL
);
CREATE UNIQUE INDEX HOST_essbhben ON performance_schema.events_statements_summary_by_host_by_event_name(HOST,EVENT_NAME);

create type performance_schema.enum_evs_stms_sumy_by_prg_obj_type as enum('EVENT','FUNCTION','PROCEDURE','TABLE','TRIGGER');
DROP TABLE IF EXISTS performance_schema.events_statements_summary_by_program;
CREATE TABLE performance_schema.events_statements_summary_by_program (
  OBJECT_TYPE performance_schema.enum_evs_stms_sumy_by_prg_obj_type NOT NULL,
  --OBJECT_TYPE enum('EVENT','FUNCTION','PROCEDURE','TABLE','TRIGGER') NOT NULL,
  OBJECT_SCHEMA varchar(64) NOT NULL,
  OBJECT_NAME varchar(64) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_STATEMENTS bigint NOT NULL,
  SUM_STATEMENTS_WAIT bigint NOT NULL,
  MIN_STATEMENTS_WAIT bigint NOT NULL,
  AVG_STATEMENTS_WAIT bigint NOT NULL,
  MAX_STATEMENTS_WAIT bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL,
  PRIMARY KEY (OBJECT_TYPE,OBJECT_SCHEMA,OBJECT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_statements_summary_by_thread_by_event_name;
CREATE TABLE performance_schema.events_statements_summary_by_thread_by_event_name (
  THREAD_ID bigint NOT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_statements_summary_by_user_by_event_name;
CREATE TABLE performance_schema.events_statements_summary_by_user_by_event_name (
  "user" char(32) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL
  --UNIQUE USER_essbubenm (USER,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_statements_summary_global_by_event_name;
CREATE TABLE performance_schema.events_statements_summary_global_by_event_name (
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL,
  PRIMARY KEY (EVENT_NAME)
);

create type performance_schema.enum_evs_trans_cur_state as enum('ACTIVE','COMMITTED','ROLLED BACK');
create type performance_schema.enum_evs_trans_cur_access_mode as enum('READ ONLY','READ WRITE');
create type performance_schema.enum_evs_trans_cur_autocommit as enum('YES','NO');
create type performance_schema.enum_evs_trans_cur_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_transactions_current;
CREATE TABLE performance_schema.events_transactions_current (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  STATE performance_schema.enum_evs_trans_cur_state DEFAULT NULL,
  --STATE enum('ACTIVE','COMMITTED','ROLLED BACK') DEFAULT NULL,
  TRX_ID bigint DEFAULT NULL,
  GTID varchar(64) DEFAULT NULL,
  XID_FORMAT_ID int DEFAULT NULL,
  XID_GTRID varchar(130) DEFAULT NULL,
  XID_BQUAL varchar(130) DEFAULT NULL,
  XA_STATE varchar(64) DEFAULT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  ACCESS_MODE performance_schema.enum_evs_trans_cur_access_mode DEFAULT NULL,
  --ACCESS_MODE enum('READ ONLY','READ WRITE') DEFAULT NULL,
  ISOLATION_LEVEL varchar(64) DEFAULT NULL,
  AUTOCOMMIT performance_schema.enum_evs_trans_cur_autocommit NOT NULL,
  --AUTOCOMMIT enum('YES','NO') NOT NULL,
  NUMBER_OF_SAVEPOINTS bigint DEFAULT NULL,
  NUMBER_OF_ROLLBACK_TO_SAVEPOINT bigint DEFAULT NULL,
  NUMBER_OF_RELEASE_SAVEPOINT bigint DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint DEFAULT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_trans_cur_nes_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

create type performance_schema.enum_evs_trans_his_state as enum('ACTIVE','COMMITTED','ROLLED BACK');
create type performance_schema.enum_evs_trans_his_access_mode as enum('READ ONLY','READ WRITE');
create type performance_schema.enum_evs_trans_his_autocommit as enum('YES','NO');
create type performance_schema.enum_evs_trans_his_nesting_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_transactions_history;
CREATE TABLE performance_schema.events_transactions_history (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  STATE performance_schema.enum_evs_trans_his_state DEFAULT NULL,
  --STATE enum('ACTIVE','COMMITTED','ROLLED BACK') DEFAULT NULL,
  TRX_ID bigint DEFAULT NULL,
  GTID varchar(64) DEFAULT NULL,
  XID_FORMAT_ID int DEFAULT NULL,
  XID_GTRID varchar(130) DEFAULT NULL,
  XID_BQUAL varchar(130) DEFAULT NULL,
  XA_STATE varchar(64) DEFAULT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  ACCESS_MODE performance_schema.enum_evs_trans_his_access_mode DEFAULT NULL,
  --ACCESS_MODE enum('READ ONLY','READ WRITE') DEFAULT NULL,
  ISOLATION_LEVEL varchar(64) DEFAULT NULL,
  AUTOCOMMIT performance_schema.enum_evs_trans_his_autocommit NOT NULL,
  --AUTOCOMMIT enum('YES','NO') NOT NULL,
  NUMBER_OF_SAVEPOINTS bigint DEFAULT NULL,
  NUMBER_OF_ROLLBACK_TO_SAVEPOINT bigint DEFAULT NULL,
  NUMBER_OF_RELEASE_SAVEPOINT bigint DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint DEFAULT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_trans_his_nesting_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

create type performance_schema.enum_evs_trans_his_long_state as enum('ACTIVE','COMMITTED','ROLLED BACK');
create type performance_schema.enum_evs_trans_his_long_access_mode as enum('READ ONLY','READ WRITE');
create type performance_schema.enum_evs_trans_his_long_autocommit as enum('YES','NO');
create type performance_schema.enum_evs_trans_his_long_nes_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_transactions_history_long;
CREATE TABLE performance_schema.events_transactions_history_long (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  STATE performance_schema.enum_evs_trans_his_long_state DEFAULT NULL,
  --STATE enum('ACTIVE','COMMITTED','ROLLED BACK') DEFAULT NULL,
  TRX_ID bigint DEFAULT NULL,
  GTID varchar(64) DEFAULT NULL,
  XID_FORMAT_ID int DEFAULT NULL,
  XID_GTRID varchar(130) DEFAULT NULL,
  XID_BQUAL varchar(130) DEFAULT NULL,
  XA_STATE varchar(64) DEFAULT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  ACCESS_MODE performance_schema.enum_evs_trans_his_long_access_mode DEFAULT NULL,
  --ACCESS_MODE enum('READ ONLY','READ WRITE') DEFAULT NULL,
  ISOLATION_LEVEL varchar(64) DEFAULT NULL,
  AUTOCOMMIT performance_schema.enum_evs_trans_his_long_autocommit NOT NULL,
  --AUTOCOMMIT enum('YES','NO') NOT NULL,
  NUMBER_OF_SAVEPOINTS bigint DEFAULT NULL,
  NUMBER_OF_ROLLBACK_TO_SAVEPOINT bigint DEFAULT NULL,
  NUMBER_OF_RELEASE_SAVEPOINT bigint DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint DEFAULT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_trans_his_long_nes_event_type DEFAULT NULL
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL
);

DROP TABLE IF EXISTS performance_schema.events_transactions_summary_by_account_by_event_name;
CREATE TABLE performance_schema.events_transactions_summary_by_account_by_event_name (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ_WRITE bigint NOT NULL,
  SUM_TIMER_READ_WRITE bigint NOT NULL,
  MIN_TIMER_READ_WRITE bigint NOT NULL,
  AVG_TIMER_READ_WRITE bigint NOT NULL,
  MAX_TIMER_READ_WRITE bigint NOT NULL,
  COUNT_READ_ONLY bigint NOT NULL,
  SUM_TIMER_READ_ONLY bigint NOT NULL,
  MIN_TIMER_READ_ONLY bigint NOT NULL,
  AVG_TIMER_READ_ONLY bigint NOT NULL,
  MAX_TIMER_READ_ONLY bigint NOT NULL
  --UNIQUE ACCOUNT_etsbaben (USER,HOST,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_transactions_summary_by_host_by_event_name;
CREATE TABLE performance_schema.events_transactions_summary_by_host_by_event_name (
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ_WRITE bigint NOT NULL,
  SUM_TIMER_READ_WRITE bigint NOT NULL,
  MIN_TIMER_READ_WRITE bigint NOT NULL,
  AVG_TIMER_READ_WRITE bigint NOT NULL,
  MAX_TIMER_READ_WRITE bigint NOT NULL,
  COUNT_READ_ONLY bigint NOT NULL,
  SUM_TIMER_READ_ONLY bigint NOT NULL,
  MIN_TIMER_READ_ONLY bigint NOT NULL,
  AVG_TIMER_READ_ONLY bigint NOT NULL,
  MAX_TIMER_READ_ONLY bigint NOT NULL
);
CREATE UNIQUE INDEX ON performance_schema.events_transactions_summary_by_host_by_event_name(HOST,EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.events_transactions_summary_by_thread_by_event_name;
CREATE TABLE performance_schema.events_transactions_summary_by_thread_by_event_name (
  THREAD_ID bigint NOT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ_WRITE bigint NOT NULL,
  SUM_TIMER_READ_WRITE bigint NOT NULL,
  MIN_TIMER_READ_WRITE bigint NOT NULL,
  AVG_TIMER_READ_WRITE bigint NOT NULL,
  MAX_TIMER_READ_WRITE bigint NOT NULL,
  COUNT_READ_ONLY bigint NOT NULL,
  SUM_TIMER_READ_ONLY bigint NOT NULL,
  MIN_TIMER_READ_ONLY bigint NOT NULL,
  AVG_TIMER_READ_ONLY bigint NOT NULL,
  MAX_TIMER_READ_ONLY bigint NOT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_transactions_summary_by_user_by_event_name;
CREATE TABLE performance_schema.events_transactions_summary_by_user_by_event_name (
  "user" char(32) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ_WRITE bigint NOT NULL,
  SUM_TIMER_READ_WRITE bigint NOT NULL,
  MIN_TIMER_READ_WRITE bigint NOT NULL,
  AVG_TIMER_READ_WRITE bigint NOT NULL,
  MAX_TIMER_READ_WRITE bigint NOT NULL,
  COUNT_READ_ONLY bigint NOT NULL,
  SUM_TIMER_READ_ONLY bigint NOT NULL,
  MIN_TIMER_READ_ONLY bigint NOT NULL,
  AVG_TIMER_READ_ONLY bigint NOT NULL,
  MAX_TIMER_READ_ONLY bigint NOT NULL
  --UNIQUE events_transactions_summary_by_user_by_event_name_USER (USER,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_transactions_summary_global_by_event_name;
CREATE TABLE performance_schema.events_transactions_summary_global_by_event_name (
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ_WRITE bigint NOT NULL,
  SUM_TIMER_READ_WRITE bigint NOT NULL,
  MIN_TIMER_READ_WRITE bigint NOT NULL,
  AVG_TIMER_READ_WRITE bigint NOT NULL,
  MAX_TIMER_READ_WRITE bigint NOT NULL,
  COUNT_READ_ONLY bigint NOT NULL,
  SUM_TIMER_READ_ONLY bigint NOT NULL,
  MIN_TIMER_READ_ONLY bigint NOT NULL,
  AVG_TIMER_READ_ONLY bigint NOT NULL,
  MAX_TIMER_READ_ONLY bigint NOT NULL,
  PRIMARY KEY (EVENT_NAME)
);

create type performance_schema.enum_evs_waits_cur_nesting_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_waits_current;
CREATE TABLE performance_schema.events_waits_current (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  SPINS int DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(512) DEFAULT NULL,
  INDEX_NAME varchar(64) DEFAULT NULL,
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_waits_cur_nesting_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  OPERATION varchar(32) NOT NULL,
  NUMBER_OF_BYTES bigint DEFAULT NULL,
  FLAGS int DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

create type performance_schema.enum_evs_waits_his_nesting_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_waits_history;
CREATE TABLE performance_schema.events_waits_history (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  SPINS int DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(512) DEFAULT NULL,
  INDEX_NAME varchar(64) DEFAULT NULL,
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_waits_his_nesting_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  OPERATION varchar(32) NOT NULL,
  NUMBER_OF_BYTES bigint DEFAULT NULL,
  FLAGS int DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_ID)
);

create type performance_schema.enum_evs_waits_his_long_nesting_event_type as enum('TRANSACTION','STATEMENT','STAGE','WAIT');
DROP TABLE IF EXISTS performance_schema.events_waits_history_long;
CREATE TABLE performance_schema.events_waits_history_long (
  THREAD_ID bigint NOT NULL,
  EVENT_ID bigint NOT NULL,
  END_EVENT_ID bigint DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  TIMER_START bigint DEFAULT NULL,
  TIMER_END bigint DEFAULT NULL,
  TIMER_WAIT bigint DEFAULT NULL,
  SPINS int DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(512) DEFAULT NULL,
  INDEX_NAME varchar(64) DEFAULT NULL,
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  NESTING_EVENT_ID bigint DEFAULT NULL,
  NESTING_EVENT_TYPE performance_schema.enum_evs_waits_his_long_nesting_event_type DEFAULT NULL,
  --NESTING_EVENT_TYPE enum('TRANSACTION','STATEMENT','STAGE','WAIT') DEFAULT NULL,
  OPERATION varchar(32) NOT NULL,
  NUMBER_OF_BYTES bigint DEFAULT NULL,
  FLAGS int DEFAULT NULL
);

DROP TABLE IF EXISTS performance_schema.events_waits_summary_by_account_by_event_name;
CREATE TABLE performance_schema.events_waits_summary_by_account_by_event_name (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL
  --UNIQUE events_waits_summary_by_account_by_event_name_ACCOUNT (USER,HOST,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_waits_summary_by_host_by_event_name;
CREATE TABLE performance_schema.events_waits_summary_by_host_by_event_name (
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL
);
CREATE UNIQUE INDEX events_waits_summary_by_host_by_event_name_HOST ON performance_schema.events_waits_summary_by_host_by_event_name(HOST,EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.events_waits_summary_by_instance;
CREATE TABLE performance_schema.events_waits_summary_by_instance (
  EVENT_NAME varchar(128) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX EVENT_NAME ON performance_schema.events_waits_summary_by_instance(EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.events_waits_summary_by_thread_by_event_name;
CREATE TABLE performance_schema.events_waits_summary_by_thread_by_event_name (
  THREAD_ID bigint NOT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_waits_summary_by_user_by_event_name;
CREATE TABLE performance_schema.events_waits_summary_by_user_by_event_name (
  "user" char(32) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL
  --UNIQUE events_waits_summary_by_user_by_event_name_USER (USER,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.events_waits_summary_global_by_event_name;
CREATE TABLE performance_schema.events_waits_summary_global_by_event_name (
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  PRIMARY KEY (EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.file_instances;
CREATE TABLE performance_schema.file_instances (
  FILE_NAME varchar(512) NOT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  OPEN_COUNT int NOT NULL,
  PRIMARY KEY (FILE_NAME)
);
CREATE INDEX file_instances_EVENT_NAME ON performance_schema.file_instances(EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.file_summary_by_event_name;
CREATE TABLE performance_schema.file_summary_by_event_name (
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ bigint NOT NULL,
  SUM_TIMER_READ bigint NOT NULL,
  MIN_TIMER_READ bigint NOT NULL,
  AVG_TIMER_READ bigint NOT NULL,
  MAX_TIMER_READ bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_READ bigint NOT NULL,
  COUNT_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_WRITE bigint NOT NULL,
  COUNT_MISC bigint NOT NULL,
  SUM_TIMER_MISC bigint NOT NULL,
  MIN_TIMER_MISC bigint NOT NULL,
  AVG_TIMER_MISC bigint NOT NULL,
  MAX_TIMER_MISC bigint NOT NULL,
  PRIMARY KEY (EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.file_summary_by_instance;
CREATE TABLE performance_schema.file_summary_by_instance (
  FILE_NAME varchar(512) NOT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ bigint NOT NULL,
  SUM_TIMER_READ bigint NOT NULL,
  MIN_TIMER_READ bigint NOT NULL,
  AVG_TIMER_READ bigint NOT NULL,
  MAX_TIMER_READ bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_READ bigint NOT NULL,
  COUNT_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_WRITE bigint NOT NULL,
  COUNT_MISC bigint NOT NULL,
  SUM_TIMER_MISC bigint NOT NULL,
  MIN_TIMER_MISC bigint NOT NULL,
  AVG_TIMER_MISC bigint NOT NULL,
  MAX_TIMER_MISC bigint NOT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX FILE_NAME ON performance_schema.file_summary_by_instance(FILE_NAME);
CREATE INDEX file_summary_by_instance_EVENT_NAME ON performance_schema.file_summary_by_instance(EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.global_status;
CREATE TABLE performance_schema.global_status (
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL,
  PRIMARY KEY (VARIABLE_NAME)
);

DROP TABLE IF EXISTS performance_schema.global_variables;
CREATE TABLE performance_schema.global_variables (
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL,
  PRIMARY KEY (VARIABLE_NAME)
);

create type performance_schema.enum_host_cache_host_validated as enum('YES','NO');
DROP TABLE IF EXISTS performance_schema.host_cache;
CREATE TABLE performance_schema.host_cache (
  IP varchar(64) NOT NULL,
  HOST varchar(255) DEFAULT NULL,
  HOST_VALIDATED performance_schema.enum_host_cache_host_validated NOT NULL,
  --HOST_VALIDATED enum('YES','NO') NOT NULL,
  SUM_CONNECT_ERRORS bigint NOT NULL,
  COUNT_HOST_BLOCKED_ERRORS bigint NOT NULL,
  COUNT_NAMEINFO_TRANSIENT_ERRORS bigint NOT NULL,
  COUNT_NAMEINFO_PERMANENT_ERRORS bigint NOT NULL,
  COUNT_FORMAT_ERRORS bigint NOT NULL,
  COUNT_ADDRINFO_TRANSIENT_ERRORS bigint NOT NULL,
  COUNT_ADDRINFO_PERMANENT_ERRORS bigint NOT NULL,
  COUNT_FCRDNS_ERRORS bigint NOT NULL,
  COUNT_HOST_ACL_ERRORS bigint NOT NULL,
  COUNT_NO_AUTH_PLUGIN_ERRORS bigint NOT NULL,
  COUNT_AUTH_PLUGIN_ERRORS bigint NOT NULL,
  COUNT_HANDSHAKE_ERRORS bigint NOT NULL,
  COUNT_PROXY_USER_ERRORS bigint NOT NULL,
  COUNT_PROXY_USER_ACL_ERRORS bigint NOT NULL,
  COUNT_AUTHENTICATION_ERRORS bigint NOT NULL,
  COUNT_SSL_ERRORS bigint NOT NULL,
  COUNT_MAX_USER_CONNECTIONS_ERRORS bigint NOT NULL,
  COUNT_MAX_USER_CONNECTIONS_PER_HOUR_ERRORS bigint NOT NULL,
  COUNT_DEFAULT_DATABASE_ERRORS bigint NOT NULL,
  COUNT_INIT_CONNECT_ERRORS bigint NOT NULL,
  COUNT_LOCAL_ERRORS bigint NOT NULL,
  COUNT_UNKNOWN_ERRORS bigint NOT NULL,
  FIRST_SEEN timestamp NOT NULL,
  LAST_SEEN timestamp NOT NULL,
  FIRST_ERROR_SEEN timestamp NULL DEFAULT NULL,
  LAST_ERROR_SEEN timestamp NULL DEFAULT NULL,
  PRIMARY KEY (IP)
);
CREATE INDEX host_cache_HOST ON performance_schema.host_cache(HOST);

DROP TABLE IF EXISTS performance_schema.hosts;
CREATE TABLE performance_schema.hosts (
  HOST char(255) DEFAULT NULL,
  CURRENT_CONNECTIONS bigint NOT NULL,
  TOTAL_CONNECTIONS bigint NOT NULL
);
CREATE UNIQUE INDEX hosts_HOST ON performance_schema.hosts(HOST);

DROP TABLE IF EXISTS performance_schema.innodb_redo_log_files;
CREATE TABLE performance_schema.innodb_redo_log_files (
  FILE_ID bigint NOT NULL ,
  FILE_NAME varchar(2000) NOT NULL ,
  START_LSN bigint NOT NULL ,
  END_LSN bigint NOT NULL ,
  SIZE_IN_BYTES bigint NOT NULL ,
  IS_FULL int NOT NULL ,
  CONSUMER_LEVEL int NOT NULL 
);

DROP TABLE IF EXISTS performance_schema.keyring_component_status;
CREATE TABLE performance_schema.keyring_component_status (
  STATUS_KEY varchar(256) NOT NULL,
  STATUS_VALUE varchar(1024) NOT NULL
);

DROP TABLE IF EXISTS performance_schema.keyring_keys;
CREATE TABLE performance_schema.keyring_keys (
  KEY_ID varchar(255) NOT NULL,
  KEY_OWNER varchar(255) DEFAULT NULL,
  BACKEND_KEY_ID varchar(255) DEFAULT NULL
);

DROP TABLE IF EXISTS performance_schema.log_status;
CREATE TABLE performance_schema.log_status (
  SERVER_UUID char(36) NOT NULL,
  LOCAL varchar(1204) NOT NULL,
  REPLICATION varchar(1204) NOT NULL,
  STORAGE_ENGINES varchar(1204) NOT NULL
);

DROP TABLE IF EXISTS performance_schema.memory_summary_by_account_by_event_name;
CREATE TABLE performance_schema.memory_summary_by_account_by_event_name (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_ALLOC bigint NOT NULL,
  COUNT_FREE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_ALLOC bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_FREE bigint NOT NULL,
  LOW_COUNT_USED bigint NOT NULL,
  CURRENT_COUNT_USED bigint NOT NULL,
  HIGH_COUNT_USED bigint NOT NULL,
  LOW_NUMBER_OF_BYTES_USED bigint NOT NULL,
  CURRENT_NUMBER_OF_BYTES_USED bigint NOT NULL,
  HIGH_NUMBER_OF_BYTES_USED bigint NOT NULL
  --UNIQUE memory_summary_by_account_by_event_name_account (USER,HOST,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.memory_summary_by_host_by_event_name;
CREATE TABLE performance_schema.memory_summary_by_host_by_event_name (
  HOST char(255) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_ALLOC bigint NOT NULL,
  COUNT_FREE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_ALLOC bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_FREE bigint NOT NULL,
  LOW_COUNT_USED bigint NOT NULL,
  CURRENT_COUNT_USED bigint NOT NULL,
  HIGH_COUNT_USED bigint NOT NULL,
  LOW_NUMBER_OF_BYTES_USED bigint NOT NULL,
  CURRENT_NUMBER_OF_BYTES_USED bigint NOT NULL,
  HIGH_NUMBER_OF_BYTES_USED bigint NOT NULL
);
CREATE UNIQUE INDEX memory_summary_by_host_by_event_name_host ON performance_schema.memory_summary_by_host_by_event_name(HOST,EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.memory_summary_by_thread_by_event_name;
CREATE TABLE performance_schema.memory_summary_by_thread_by_event_name (
  THREAD_ID bigint NOT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_ALLOC bigint NOT NULL,
  COUNT_FREE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_ALLOC bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_FREE bigint NOT NULL,
  LOW_COUNT_USED bigint NOT NULL,
  CURRENT_COUNT_USED bigint NOT NULL,
  HIGH_COUNT_USED bigint NOT NULL,
  LOW_NUMBER_OF_BYTES_USED bigint NOT NULL,
  CURRENT_NUMBER_OF_BYTES_USED bigint NOT NULL,
  HIGH_NUMBER_OF_BYTES_USED bigint NOT NULL,
  PRIMARY KEY (THREAD_ID,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.memory_summary_by_user_by_event_name;
CREATE TABLE performance_schema.memory_summary_by_user_by_event_name (
  "user" char(32) DEFAULT NULL,
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_ALLOC bigint NOT NULL,
  COUNT_FREE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_ALLOC bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_FREE bigint NOT NULL,
  LOW_COUNT_USED bigint NOT NULL,
  CURRENT_COUNT_USED bigint NOT NULL,
  HIGH_COUNT_USED bigint NOT NULL,
  LOW_NUMBER_OF_BYTES_USED bigint NOT NULL,
  CURRENT_NUMBER_OF_BYTES_USED bigint NOT NULL,
  HIGH_NUMBER_OF_BYTES_USED bigint NOT NULL
  --UNIQUE memory_summary_by_user_by_event_name_user (USER,EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.memory_summary_global_by_event_name;
CREATE TABLE performance_schema.memory_summary_global_by_event_name (
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_ALLOC bigint NOT NULL,
  COUNT_FREE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_ALLOC bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_FREE bigint NOT NULL,
  LOW_COUNT_USED bigint NOT NULL,
  CURRENT_COUNT_USED bigint NOT NULL,
  HIGH_COUNT_USED bigint NOT NULL,
  LOW_NUMBER_OF_BYTES_USED bigint NOT NULL,
  CURRENT_NUMBER_OF_BYTES_USED bigint NOT NULL,
  HIGH_NUMBER_OF_BYTES_USED bigint NOT NULL,
  PRIMARY KEY (EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.metadata_locks;
CREATE TABLE performance_schema.metadata_locks (
  OBJECT_TYPE varchar(64) NOT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  COLUMN_NAME varchar(64) DEFAULT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  LOCK_TYPE varchar(32) NOT NULL,
  LOCK_DURATION varchar(32) NOT NULL,
  LOCK_STATUS varchar(32) NOT NULL,
  SOURCE varchar(64) DEFAULT NULL,
  OWNER_THREAD_ID bigint DEFAULT NULL,
  OWNER_EVENT_ID bigint DEFAULT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX OBJECT_TYPE ON performance_schema.metadata_locks(OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, COLUMN_NAME);
CREATE INDEX OWNER_THREAD_ID ON performance_schema.metadata_locks(OWNER_THREAD_ID,OWNER_EVENT_ID);

DROP TABLE IF EXISTS performance_schema.mutex_instances;
CREATE TABLE performance_schema.mutex_instances (
  NAME varchar(128) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  LOCKED_BY_THREAD_ID bigint DEFAULT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX mutex_instances_NAME ON performance_schema.mutex_instances(NAME);
CREATE INDEX LOCKED_BY_THREAD_ID ON performance_schema.mutex_instances(LOCKED_BY_THREAD_ID);

DROP TABLE IF EXISTS performance_schema.objects_summary_global_by_type;
CREATE TABLE performance_schema.objects_summary_global_by_type (
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL
);
CREATE UNIQUE INDEX OBJECT ON performance_schema.objects_summary_global_by_type(OBJECT_TYPE,OBJECT_SCHEMA,OBJECT_NAME);

create type performance_schema.enum_perf_timers_timer_name as enum('CYCLE','NANOSECOND','MICROSECOND','MILLISECOND','THREAD_CPU');
DROP TABLE IF EXISTS performance_schema.performance_timers;
CREATE TABLE performance_schema.performance_timers (
  TIMER_NAME performance_schema.enum_perf_timers_timer_name NOT NULL,
  --TIMER_NAME enum('CYCLE','NANOSECOND','MICROSECOND','MILLISECOND','THREAD_CPU') NOT NULL,
  TIMER_FREQUENCY bigint DEFAULT NULL,
  TIMER_RESOLUTION bigint DEFAULT NULL,
  TIMER_OVERHEAD bigint DEFAULT NULL
);

DROP TABLE IF EXISTS performance_schema.persisted_variables;
CREATE TABLE performance_schema.persisted_variables (
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL,
  PRIMARY KEY (VARIABLE_NAME)
);

create type performance_schema.enum_pre_stmts_ins_owner_obj_type as enum('EVENT','FUNCTION','PROCEDURE','TABLE','TRIGGER');
create type performance_schema.enum_pre_stmts_ins_exec_eng as enum('PRIMARY','SECONDARY');
DROP TABLE IF EXISTS performance_schema.prepared_statements_instances;
CREATE TABLE performance_schema.prepared_statements_instances (
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  STATEMENT_ID bigint NOT NULL,
  STATEMENT_NAME varchar(64) DEFAULT NULL,
  SQL_TEXT text NOT NULL,
  OWNER_THREAD_ID bigint NOT NULL,
  OWNER_EVENT_ID bigint NOT NULL,
  OWNER_OBJECT_TYPE performance_schema.enum_pre_stmts_ins_owner_obj_type DEFAULT NULL,
  --OWNER_OBJECT_TYPE enum('EVENT','FUNCTION','PROCEDURE','TABLE','TRIGGER') DEFAULT NULL,
  OWNER_OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OWNER_OBJECT_NAME varchar(64) DEFAULT NULL,
  EXECUTION_ENGINE performance_schema.enum_pre_stmts_ins_exec_eng DEFAULT NULL,
  --EXECUTION_ENGINE enum('PRIMARY','SECONDARY') DEFAULT NULL,
  TIMER_PREPARE bigint NOT NULL,
  COUNT_REPREPARE bigint NOT NULL,
  COUNT_EXECUTE bigint NOT NULL,
  SUM_TIMER_EXECUTE bigint NOT NULL,
  MIN_TIMER_EXECUTE bigint NOT NULL,
  AVG_TIMER_EXECUTE bigint NOT NULL,
  MAX_TIMER_EXECUTE bigint NOT NULL,
  SUM_LOCK_TIME bigint NOT NULL,
  SUM_ERRORS bigint NOT NULL,
  SUM_WARNINGS bigint NOT NULL,
  SUM_ROWS_AFFECTED bigint NOT NULL,
  SUM_ROWS_SENT bigint NOT NULL,
  SUM_ROWS_EXAMINED bigint NOT NULL,
  SUM_CREATED_TMP_DISK_TABLES bigint NOT NULL,
  SUM_CREATED_TMP_TABLES bigint NOT NULL,
  SUM_SELECT_FULL_JOIN bigint NOT NULL,
  SUM_SELECT_FULL_RANGE_JOIN bigint NOT NULL,
  SUM_SELECT_RANGE bigint NOT NULL,
  SUM_SELECT_RANGE_CHECK bigint NOT NULL,
  SUM_SELECT_SCAN bigint NOT NULL,
  SUM_SORT_MERGE_PASSES bigint NOT NULL,
  SUM_SORT_RANGE bigint NOT NULL,
  SUM_SORT_ROWS bigint NOT NULL,
  SUM_SORT_SCAN bigint NOT NULL,
  SUM_NO_INDEX_USED bigint NOT NULL,
  SUM_NO_GOOD_INDEX_USED bigint NOT NULL,
  SUM_CPU_TIME bigint NOT NULL,
  COUNT_SECONDARY bigint NOT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE UNIQUE INDEX prepared_statements_instances_owner_thread_id ON performance_schema.prepared_statements_instances(OWNER_THREAD_ID,OWNER_EVENT_ID);
CREATE INDEX STATEMENT_ID ON performance_schema.prepared_statements_instances(STATEMENT_ID);
CREATE INDEX STATEMENT_NAME ON performance_schema.prepared_statements_instances(STATEMENT_NAME);
CREATE INDEX OWNER_OBJECT_TYPE ON performance_schema.prepared_statements_instances(OWNER_OBJECT_TYPE, OWNER_OBJECT_SCHEMA, OWNER_OBJECT_NAME);

create type performance_schema.enum_pl_exe_engine as enum('PRIMARY','SECONDARY');
DROP TABLE IF EXISTS performance_schema.processlist;
CREATE TABLE performance_schema.processlist (
  ID bigint NOT NULL,
  "user" varchar(32) DEFAULT NULL,
  HOST varchar(261) DEFAULT NULL,
  DB varchar(64) DEFAULT NULL,
  COMMAND varchar(16) DEFAULT NULL,
  TIME bigint DEFAULT NULL,
  STATE varchar(64) DEFAULT NULL,
  INFO varchar(1024),
  EXECUTION_ENGINE performance_schema.enum_pl_exe_engine DEFAULT NULL,
  --EXECUTION_ENGINE enum('PRIMARY','SECONDARY') DEFAULT NULL,
  PRIMARY KEY (ID)
);

create type performance_schema.enum_r_a_cn_re_ro_ft as enum('YES','NO');
create type performance_schema.enum_r_a_cn_re_ta_pkc as enum('STREAM','ON','OFF');
create type performance_schema.enum_r_a_cn_as_gt_tott as enum('OFF','LOCAL','UUID');
DROP TABLE IF EXISTS performance_schema.replication_applier_configuration;
CREATE TABLE performance_schema.replication_applier_configuration (
  CHANNEL_NAME char(64) NOT NULL,
  DESIRED_DELAY int NOT NULL,
  PRIVILEGE_CHECKS_USER text ,
  REQUIRE_ROW_FORMAT performance_schema.enum_r_a_cn_re_ro_ft NOT NULL ,
  --REQUIRE_ROW_FORMAT enum('YES','NO') NOT NULL ,
  REQUIRE_TABLE_PRIMARY_KEY_CHECK performance_schema.enum_r_a_cn_re_ta_pkc NOT NULL ,
  --REQUIRE_TABLE_PRIMARY_KEY_CHECK enum('STREAM','ON','OFF') NOT NULL ,
  ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS_TYPE performance_schema.enum_r_a_cn_as_gt_tott NOT NULL ,
  --ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS_TYPE enum('OFF','LOCAL','UUID') NOT NULL ,
  ASSIGN_GTIDS_TO_ANONYMOUS_TRANSACTIONS_VALUE text ,
  PRIMARY KEY (CHANNEL_NAME)
);

create type performance_schema.enum_r_a_f_cnf_by as enum('STARTUP_OPTIONS','CHANGE_REPLICATION_FILTER','STARTUP_OPTIONS_FOR_CHANNEL','CHANGE_REPLICATION_FILTER_FOR_CHANNEL');
DROP TABLE IF EXISTS performance_schema.replication_applier_filters;
CREATE TABLE performance_schema.replication_applier_filters (
  CHANNEL_NAME char(64) NOT NULL,
  FILTER_NAME char(64) NOT NULL,
  FILTER_RULE text NOT NULL,
  CONFIGURED_BY performance_schema.enum_r_a_f_cnf_by NOT NULL,
  --CONFIGURED_BY enum('STARTUP_OPTIONS','CHANGE_REPLICATION_FILTER','STARTUP_OPTIONS_FOR_CHANNEL','CHANGE_REPLICATION_FILTER_FOR_CHANNEL') NOT NULL,
  ACTIVE_SINCE timestamp(6) NOT NULL,
  COUNTER bigint NOT NULL DEFAULT '0'
);

create type performance_schema.enum_repl_app_gl_fil_cnf_by as enum('STARTUP_OPTIONS','CHANGE_REPLICATION_FILTER');
DROP TABLE IF EXISTS performance_schema.replication_applier_global_filters;
CREATE TABLE performance_schema.replication_applier_global_filters (
  FILTER_NAME char(64) NOT NULL,
  FILTER_RULE text NOT NULL,
  CONFIGURED_BY performance_schema.enum_repl_app_gl_fil_cnf_by NOT NULL,
  --CONFIGURED_BY enum('STARTUP_OPTIONS','CHANGE_REPLICATION_FILTER') NOT NULL,
  ACTIVE_SINCE timestamp(6) NOT NULL
);

create type performance_schema.enum_repl_app_st_ser_state as enum('ON','OFF');
DROP TABLE IF EXISTS performance_schema.replication_applier_status;
CREATE TABLE performance_schema.replication_applier_status (
  CHANNEL_NAME char(64) NOT NULL,
  SERVICE_STATE performance_schema.enum_repl_app_st_ser_state NOT NULL,
  --SERVICE_STATE enum('ON','OFF') NOT NULL,
  REMAINING_DELAY int DEFAULT NULL,
  COUNT_TRANSACTIONS_RETRIES bigint NOT NULL,
  PRIMARY KEY (CHANNEL_NAME)
);

create type performance_schema.enum_repl_app_st_by_co_ser_st as enum('ON','OFF');
DROP TABLE IF EXISTS performance_schema.replication_applier_status_by_coordinator;
CREATE TABLE performance_schema.replication_applier_status_by_coordinator (
  CHANNEL_NAME char(64) NOT NULL,
  THREAD_ID bigint DEFAULT NULL,
  SERVICE_STATE performance_schema.enum_repl_app_st_by_co_ser_st NOT NULL,
  --SERVICE_STATE enum('ON','OFF') NOT NULL,
  LAST_ERROR_NUMBER int NOT NULL,
  LAST_ERROR_MESSAGE varchar(1024) NOT NULL,
  LAST_ERROR_TIMESTAMP timestamp(6) NOT NULL,
  LAST_PROCESSED_TRANSACTION char(57) DEFAULT NULL,
  LAST_PROCESSED_TRANSACTION_ORIGINAL_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  LAST_PROCESSED_TRANSACTION_IMMEDIATE_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  LAST_PROCESSED_TRANSACTION_START_BUFFER_TIMESTAMP timestamp(6) NOT NULL,
  LAST_PROCESSED_TRANSACTION_END_BUFFER_TIMESTAMP timestamp(6) NOT NULL,
  PROCESSING_TRANSACTION char(57) DEFAULT NULL,
  PROCESSING_TRANSACTION_ORIGINAL_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  PROCESSING_TRANSACTION_IMMEDIATE_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  PROCESSING_TRANSACTION_START_BUFFER_TIMESTAMP timestamp(6) NOT NULL,
  PRIMARY KEY (CHANNEL_NAME)
);
CREATE INDEX replication_applier_status_by_coordinator_thread_id ON performance_schema.replication_applier_status_by_coordinator(THREAD_ID);

create type performance_schema.enum_repl_al_st_by_wk_ser_state as enum('ON','OFF');
DROP TABLE IF EXISTS performance_schema.replication_applier_status_by_worker;
CREATE TABLE performance_schema.replication_applier_status_by_worker (
  CHANNEL_NAME char(64) NOT NULL,
  WORKER_ID bigint NOT NULL,
  THREAD_ID bigint DEFAULT NULL,
  SERVICE_STATE performance_schema.enum_repl_al_st_by_wk_ser_state NOT NULL,
  --SERVICE_STATE enum('ON','OFF') NOT NULL,
  LAST_ERROR_NUMBER int NOT NULL,
  LAST_ERROR_MESSAGE varchar(1024) NOT NULL,
  LAST_ERROR_TIMESTAMP timestamp(6) NOT NULL,
  LAST_APPLIED_TRANSACTION char(57) DEFAULT NULL,
  LAST_APPLIED_TRANSACTION_ORIGINAL_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  LAST_APPLIED_TRANSACTION_IMMEDIATE_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  LAST_APPLIED_TRANSACTION_START_APPLY_TIMESTAMP timestamp(6) NOT NULL,
  LAST_APPLIED_TRANSACTION_END_APPLY_TIMESTAMP timestamp(6) NOT NULL,
  APPLYING_TRANSACTION char(57) DEFAULT NULL,
  APPLYING_TRANSACTION_ORIGINAL_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  APPLYING_TRANSACTION_IMMEDIATE_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  APPLYING_TRANSACTION_START_APPLY_TIMESTAMP timestamp(6) NOT NULL,
  LAST_APPLIED_TRANSACTION_RETRIES_COUNT bigint NOT NULL,
  LAST_APPLIED_TRANSACTION_LAST_TRANSIENT_ERROR_NUMBER int NOT NULL,
  LAST_APPLIED_TRANSACTION_LAST_TRANSIENT_ERROR_MESSAGE varchar(1024) DEFAULT NULL,
  LAST_APPLIED_TRANSACTION_LAST_TRANSIENT_ERROR_TIMESTAMP timestamp(6) NOT NULL,
  APPLYING_TRANSACTION_RETRIES_COUNT bigint NOT NULL,
  APPLYING_TRANSACTION_LAST_TRANSIENT_ERROR_NUMBER int NOT NULL,
  APPLYING_TRANSACTION_LAST_TRANSIENT_ERROR_MESSAGE varchar(1024) DEFAULT NULL,
  APPLYING_TRANSACTION_LAST_TRANSIENT_ERROR_TIMESTAMP timestamp(6) NOT NULL,
  PRIMARY KEY (CHANNEL_NAME,WORKER_ID)
);
CREATE INDEX replication_applier_status_by_worker_thread_id ON performance_schema.replication_applier_status_by_worker(THREAD_ID);

DROP TABLE IF EXISTS performance_schema.replication_asynchronous_connection_failover;
CREATE TABLE performance_schema.replication_asynchronous_connection_failover (
  CHANNEL_NAME char(64) NOT NULL ,
  HOST char(255) NOT NULL ,
  PORT int NOT NULL ,
  NETWORK_NAMESPACE char(64) DEFAULT NULL ,
  WEIGHT int NOT NULL ,
  MANAGED_NAME char(64) NOT NULL DEFAULT '' 
);

DROP TABLE IF EXISTS performance_schema.replication_asynchronous_connection_failover_managed;
CREATE TABLE performance_schema.replication_asynchronous_connection_failover_managed (
  CHANNEL_NAME char(64) NOT NULL ,
  MANAGED_NAME char(64) NOT NULL DEFAULT '' ,
  MANAGED_TYPE char(64) NOT NULL DEFAULT '' ,
  CONFIGURATION varchar(1024) DEFAULT NULL 
  --CONFIGURATION json DEFAULT NULL 
);

create type performance_schema.enum_repl_con_conf_auto_position as enum('1','0');
create type performance_schema.enum_repl_con_conf_ssl_allowed as enum('YES','NO','IGNORED');
create type performance_schema.enum_repl_con_conf_ssl_verify_svr_cert as enum('YES','NO');
create type performance_schema.enum_repl_con_conf_get_public_key as enum('YES','NO');
create type performance_schema.enum_repl_con_conf_sou_con_auto_fo as enum('1','0');
create type performance_schema.enum_repl_con_conf_gtid_only as enum('1','0');
DROP TABLE IF EXISTS performance_schema.replication_connection_configuration;
CREATE TABLE performance_schema.replication_connection_configuration (
  CHANNEL_NAME char(64) NOT NULL,
  HOST char(255) NOT NULL,
  PORT int NOT NULL,
  "user" char(32) NOT NULL,
  NETWORK_INTERFACE char(60) NOT NULL,
  AUTO_POSITION performance_schema.enum_repl_con_conf_auto_position NOT NULL,
  --AUTO_POSITION enum('1','0') NOT NULL,
  SSL_ALLOWED performance_schema.enum_repl_con_conf_ssl_allowed NOT NULL,
  --SSL_ALLOWED enum('YES','NO','IGNORED') NOT NULL,
  SSL_CA_FILE varchar(512) NOT NULL,
  SSL_CA_PATH varchar(512) NOT NULL,
  SSL_CERTIFICATE varchar(512) NOT NULL,
  SSL_CIPHER varchar(512) NOT NULL,
  SSL_KEY varchar(512) NOT NULL,
  SSL_VERIFY_SERVER_CERTIFICATE performance_schema.enum_repl_con_conf_ssl_verify_svr_cert NOT NULL,
  --SSL_VERIFY_SERVER_CERTIFICATE enum('YES','NO') NOT NULL,
  SSL_CRL_FILE varchar(255) NOT NULL,
  SSL_CRL_PATH varchar(255) NOT NULL,
  CONNECTION_RETRY_INTERVAL int NOT NULL,
  CONNECTION_RETRY_COUNT bigint NOT NULL,
  HEARTBEAT_INTERVAL decimal(10,3) NOT NULL ,
  TLS_VERSION varchar(255) NOT NULL,
  PUBLIC_KEY_PATH varchar(512) NOT NULL,
  GET_PUBLIC_KEY performance_schema.enum_repl_con_conf_get_public_key NOT NULL,
  --GET_PUBLIC_KEY enum('YES','NO') NOT NULL,
  NETWORK_NAMESPACE varchar(64) NOT NULL,
  COMPRESSION_ALGORITHM char(64) NOT NULL ,
  ZSTD_COMPRESSION_LEVEL int NOT NULL ,
  TLS_CIPHERSUITES text,
  SOURCE_CONNECTION_AUTO_FAILOVER performance_schema.enum_repl_con_conf_sou_con_auto_fo NOT NULL,
  --SOURCE_CONNECTION_AUTO_FAILOVER enum('1','0') NOT NULL,
  GTID_ONLY performance_schema.enum_repl_con_conf_gtid_only NOT NULL ,
  --GTID_ONLY enum('1','0') NOT NULL ,
  PRIMARY KEY (CHANNEL_NAME)
);

create type performance_schema.enum_repl_con_status_service_state as enum('ON','OFF','CONNECTING');
DROP TABLE IF EXISTS performance_schema.replication_connection_status;
CREATE TABLE performance_schema.replication_connection_status (
  CHANNEL_NAME char(64) NOT NULL,
  GROUP_NAME char(36) NOT NULL,
  SOURCE_UUID char(36) NOT NULL,
  THREAD_ID bigint DEFAULT NULL,
  SERVICE_STATE performance_schema.enum_repl_con_status_service_state NOT NULL,
  --SERVICE_STATE enum('ON','OFF','CONNECTING') NOT NULL,
  COUNT_RECEIVED_HEARTBEATS bigint NOT NULL DEFAULT '0',
  LAST_HEARTBEAT_TIMESTAMP timestamp(6) NOT NULL ,
  RECEIVED_TRANSACTION_SET text NOT NULL,
  LAST_ERROR_NUMBER int NOT NULL,
  LAST_ERROR_MESSAGE varchar(1024) NOT NULL,
  LAST_ERROR_TIMESTAMP timestamp(6) NOT NULL,
  LAST_QUEUED_TRANSACTION char(57) DEFAULT NULL,
  LAST_QUEUED_TRANSACTION_ORIGINAL_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  LAST_QUEUED_TRANSACTION_IMMEDIATE_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  LAST_QUEUED_TRANSACTION_START_QUEUE_TIMESTAMP timestamp(6) NOT NULL,
  LAST_QUEUED_TRANSACTION_END_QUEUE_TIMESTAMP timestamp(6) NOT NULL,
  QUEUEING_TRANSACTION char(57) DEFAULT NULL,
  QUEUEING_TRANSACTION_ORIGINAL_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  QUEUEING_TRANSACTION_IMMEDIATE_COMMIT_TIMESTAMP timestamp(6) NOT NULL,
  QUEUEING_TRANSACTION_START_QUEUE_TIMESTAMP timestamp(6) NOT NULL,
  PRIMARY KEY (CHANNEL_NAME)
);
CREATE INDEX replication_connection_status_thread_id ON performance_schema.replication_connection_status(THREAD_ID);

DROP TABLE IF EXISTS performance_schema.replication_group_member_stats;
CREATE TABLE performance_schema.replication_group_member_stats (
  CHANNEL_NAME char(64) NOT NULL,
  VIEW_ID char(60) NOT NULL,
  MEMBER_ID char(36) NOT NULL,
  COUNT_TRANSACTIONS_IN_QUEUE bigint NOT NULL,
  COUNT_TRANSACTIONS_CHECKED bigint NOT NULL,
  COUNT_CONFLICTS_DETECTED bigint NOT NULL,
  COUNT_TRANSACTIONS_ROWS_VALIDATING bigint NOT NULL,
  TRANSACTIONS_COMMITTED_ALL_MEMBERS text NOT NULL,
  LAST_CONFLICT_FREE_TRANSACTION text NOT NULL,
  COUNT_TRANSACTIONS_REMOTE_IN_APPLIER_QUEUE bigint NOT NULL,
  COUNT_TRANSACTIONS_REMOTE_APPLIED bigint NOT NULL,
  COUNT_TRANSACTIONS_LOCAL_PROPOSED bigint NOT NULL,
  COUNT_TRANSACTIONS_LOCAL_ROLLBACK bigint NOT NULL
);

DROP TABLE IF EXISTS performance_schema.replication_group_members;
CREATE TABLE performance_schema.replication_group_members (
  CHANNEL_NAME char(64) NOT NULL,
  MEMBER_ID char(36) NOT NULL,
  MEMBER_HOST char(255) NOT NULL,
  MEMBER_PORT int DEFAULT NULL,
  MEMBER_STATE char(64) NOT NULL,
  MEMBER_ROLE char(64) NOT NULL,
  MEMBER_VERSION char(64) NOT NULL,
  MEMBER_COMMUNICATION_STACK char(64) NOT NULL
);

DROP TABLE IF EXISTS performance_schema.rwlock_instances;
CREATE TABLE performance_schema.rwlock_instances (
  NAME varchar(128) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  WRITE_LOCKED_BY_THREAD_ID bigint DEFAULT NULL,
  READ_LOCKED_BY_COUNT int NOT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX rwlock_instances_name ON performance_schema.rwlock_instances(NAME);
CREATE INDEX WRITE_LOCKED_BY_THREAD_ID ON performance_schema.rwlock_instances(WRITE_LOCKED_BY_THREAD_ID);

DROP TABLE IF EXISTS performance_schema.session_account_connect_attrs;
CREATE TABLE performance_schema.session_account_connect_attrs (
  PROCESSLIST_ID bigint NOT NULL,
  ATTR_NAME varchar(32) NOT NULL,
  ATTR_VALUE varchar(1024) DEFAULT NULL,
  ORDINAL_POSITION int DEFAULT NULL,
  PRIMARY KEY (PROCESSLIST_ID,ATTR_NAME)
);

DROP TABLE IF EXISTS performance_schema.session_connect_attrs;
CREATE TABLE performance_schema.session_connect_attrs (
  PROCESSLIST_ID bigint NOT NULL,
  ATTR_NAME varchar(32) NOT NULL,
  ATTR_VALUE varchar(1024) DEFAULT NULL,
  ORDINAL_POSITION int DEFAULT NULL,
  PRIMARY KEY (PROCESSLIST_ID,ATTR_NAME)
); 

DROP TABLE IF EXISTS performance_schema.session_status;
CREATE TABLE performance_schema.session_status (
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL,
  PRIMARY KEY (VARIABLE_NAME)
);

DROP TABLE IF EXISTS performance_schema.session_variables;
CREATE TABLE performance_schema.session_variables (
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL,
  PRIMARY KEY (VARIABLE_NAME)
);

create type performance_schema.enum_setup_actors_enabled as enum('YES','NO');
create type performance_schema.enum_setup_actors_history as enum('YES','NO');
DROP TABLE IF EXISTS performance_schema.setup_actors;
CREATE TABLE performance_schema.setup_actors (
  HOST char(255) NOT NULL DEFAULT '%',
  "user" char(32) NOT NULL DEFAULT '%',
  ROLE char(32) NOT NULL DEFAULT '%',
  ENABLED performance_schema.enum_setup_actors_enabled NOT NULL DEFAULT 'YES',
  --ENABLED enum('YES','NO') NOT NULL DEFAULT 'YES',
  HISTORY performance_schema.enum_setup_actors_history NOT NULL DEFAULT 'YES'
  --HISTORY enum('YES','NO') NOT NULL DEFAULT 'YES',
  --PRIMARY KEY (HOST,USER,ROLE)
);

create type performance_schema.enum_setup_consumers_enabled as enum('YES','NO');
DROP TABLE IF EXISTS performance_schema.setup_consumers;
CREATE TABLE performance_schema.setup_consumers (
  NAME varchar(64) NOT NULL,
  ENABLED performance_schema.enum_setup_consumers_enabled NOT NULL,
  --ENABLED enum('YES','NO') NOT NULL,
  PRIMARY KEY (NAME)
);

create type performance_schema.enum_setup_instruments_enabled as enum('YES','NO');
create type performance_schema.enum_setup_instruments_timed as enum('YES','NO');
DROP TABLE IF EXISTS performance_schema.setup_instruments;
CREATE TABLE performance_schema.setup_instruments (
  NAME varchar(128) NOT NULL,
  ENABLED performance_schema.enum_setup_instruments_enabled NOT NULL,
  --ENABLED enum('YES','NO') NOT NULL,
  TIMED performance_schema.enum_setup_instruments_timed DEFAULT NULL,
  --TIMED enum('YES','NO') DEFAULT NULL,
  PROPERTIES varchar(256) NOT NULL,
  --PROPERTIES set('singleton','progress','user','global_statistics','mutable') NOT NULL,
  VOLATILITY int NOT NULL,
  DOCUMENTATION text,
  PRIMARY KEY (NAME)
);

create type performance_schema.enum_setup_objects_object_type as enum('EVENT','FUNCTION','PROCEDURE','TABLE','TRIGGER');
create type performance_schema.enum_setup_objects_enabled as enum('YES','NO');
create type performance_schema.enum_setup_objects_timed as enum('YES','NO');
DROP TABLE IF EXISTS performance_schema.setup_objects;
CREATE TABLE performance_schema.setup_objects (
  OBJECT_TYPE performance_schema.enum_setup_objects_object_type NOT NULL DEFAULT 'TABLE',
  --OBJECT_TYPE enum('EVENT','FUNCTION','PROCEDURE','TABLE','TRIGGER') NOT NULL DEFAULT 'TABLE',
  OBJECT_SCHEMA varchar(64) DEFAULT '%',
  OBJECT_NAME varchar(64) NOT NULL DEFAULT '%',
  ENABLED performance_schema.enum_setup_objects_enabled NOT NULL DEFAULT 'YES',
  --ENABLED enum('YES','NO') NOT NULL DEFAULT 'YES',
  TIMED performance_schema.enum_setup_objects_timed NOT NULL DEFAULT 'YES'
  --TIMED enum('YES','NO') NOT NULL DEFAULT 'YES'
);
CREATE UNIQUE INDEX setup_objects_OBJECT ON performance_schema.setup_objects(OBJECT_TYPE,OBJECT_SCHEMA,OBJECT_NAME);

create type performance_schema.enum_setup_threads_enabled as enum('YES','NO');
create type performance_schema.enum_setup_threads_history as enum('YES','NO');
DROP TABLE IF EXISTS performance_schema.setup_threads;
CREATE TABLE performance_schema.setup_threads (
  NAME varchar(128) NOT NULL,
  ENABLED performance_schema.enum_setup_threads_enabled NOT NULL,
  --ENABLED enum('YES','NO') NOT NULL,
  HISTORY performance_schema.enum_setup_threads_history NOT NULL,
  --HISTORY enum('YES','NO') NOT NULL,
  PROPERTIES varchar(256) NOT NULL,
  --PROPERTIES set('singleton','user') NOT NULL,
  VOLATILITY int NOT NULL,
  DOCUMENTATION text,
  PRIMARY KEY (NAME)
);

create type performance_schema.enum_socket_instances_state as enum('IDLE','ACTIVE');
DROP TABLE IF EXISTS performance_schema.socket_instances;
CREATE TABLE performance_schema.socket_instances (
  EVENT_NAME varchar(128) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  THREAD_ID bigint DEFAULT NULL,
  SOCKET_ID int NOT NULL,
  IP varchar(64) NOT NULL,
  PORT int NOT NULL,
  STATE performance_schema.enum_socket_instances_state NOT NULL,
  --STATE enum('IDLE','ACTIVE') NOT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX socket_instances_THREAD_ID ON performance_schema.socket_instances(THREAD_ID);
CREATE INDEX socket_instances_SOCKET_ID ON performance_schema.socket_instances(SOCKET_ID);
CREATE INDEX socket_instances_IP ON performance_schema.socket_instances(IP, PORT);

DROP TABLE IF EXISTS performance_schema.socket_summary_by_event_name;
CREATE TABLE performance_schema.socket_summary_by_event_name (
  EVENT_NAME varchar(128) NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ bigint NOT NULL,
  SUM_TIMER_READ bigint NOT NULL,
  MIN_TIMER_READ bigint NOT NULL,
  AVG_TIMER_READ bigint NOT NULL,
  MAX_TIMER_READ bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_READ bigint NOT NULL,
  COUNT_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_WRITE bigint NOT NULL,
  COUNT_MISC bigint NOT NULL,
  SUM_TIMER_MISC bigint NOT NULL,
  MIN_TIMER_MISC bigint NOT NULL,
  AVG_TIMER_MISC bigint NOT NULL,
  MAX_TIMER_MISC bigint NOT NULL,
  PRIMARY KEY (EVENT_NAME)
);

DROP TABLE IF EXISTS performance_schema.socket_summary_by_instance;
CREATE TABLE performance_schema.socket_summary_by_instance (
  EVENT_NAME varchar(128) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ bigint NOT NULL,
  SUM_TIMER_READ bigint NOT NULL,
  MIN_TIMER_READ bigint NOT NULL,
  AVG_TIMER_READ bigint NOT NULL,
  MAX_TIMER_READ bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_READ bigint NOT NULL,
  COUNT_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE bigint NOT NULL,
  SUM_NUMBER_OF_BYTES_WRITE bigint NOT NULL,
  COUNT_MISC bigint NOT NULL,
  SUM_TIMER_MISC bigint NOT NULL,
  MIN_TIMER_MISC bigint NOT NULL,
  AVG_TIMER_MISC bigint NOT NULL,
  MAX_TIMER_MISC bigint NOT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX socket_summary_by_instance_event_name ON performance_schema.socket_summary_by_instance(EVENT_NAME);

DROP TABLE IF EXISTS performance_schema.status_by_account;
CREATE TABLE performance_schema.status_by_account (
  "user" char(32) DEFAULT NULL,
  HOST char(255) DEFAULT NULL,
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL
  --UNIQUE status_by_account_account (USER,HOST,VARIABLE_NAME)
);

DROP TABLE IF EXISTS performance_schema.status_by_host;
CREATE TABLE performance_schema.status_by_host (
  HOST char(255) DEFAULT NULL,
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL
);
CREATE UNIQUE INDEX status_by_host_host ON performance_schema.status_by_host(HOST,VARIABLE_NAME);

DROP TABLE IF EXISTS performance_schema.status_by_thread;
CREATE TABLE performance_schema.status_by_thread (
  THREAD_ID bigint NOT NULL,
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,VARIABLE_NAME)
);

DROP TABLE IF EXISTS performance_schema.status_by_user;
CREATE TABLE performance_schema.status_by_user (
  "user" char(32) DEFAULT NULL,
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL
  --UNIQUE status_by_user_user (USER,VARIABLE_NAME)
);

DROP TABLE IF EXISTS performance_schema.table_handles;
CREATE TABLE performance_schema.table_handles (
  OBJECT_TYPE varchar(64) NOT NULL,
  OBJECT_SCHEMA varchar(64) NOT NULL,
  OBJECT_NAME varchar(64) NOT NULL,
  OBJECT_INSTANCE_BEGIN bigint NOT NULL,
  OWNER_THREAD_ID bigint DEFAULT NULL,
  OWNER_EVENT_ID bigint DEFAULT NULL,
  INTERNAL_LOCK varchar(64) DEFAULT NULL,
  EXTERNAL_LOCK varchar(64) DEFAULT NULL,
  PRIMARY KEY (OBJECT_INSTANCE_BEGIN)
);
CREATE INDEX table_handles_object_type ON performance_schema.table_handles(OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME);
CREATE INDEX table_handles_owner_thread_id ON performance_schema.table_handles(OWNER_THREAD_ID, OWNER_EVENT_ID);

DROP TABLE IF EXISTS performance_schema.table_io_waits_summary_by_index_usage;
CREATE TABLE performance_schema.table_io_waits_summary_by_index_usage (
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  INDEX_NAME varchar(64) DEFAULT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ bigint NOT NULL,
  SUM_TIMER_READ bigint NOT NULL,
  MIN_TIMER_READ bigint NOT NULL,
  AVG_TIMER_READ bigint NOT NULL,
  MAX_TIMER_READ bigint NOT NULL,
  COUNT_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE bigint NOT NULL,
  COUNT_FETCH bigint NOT NULL,
  SUM_TIMER_FETCH bigint NOT NULL,
  MIN_TIMER_FETCH bigint NOT NULL,
  AVG_TIMER_FETCH bigint NOT NULL,
  MAX_TIMER_FETCH bigint NOT NULL,
  COUNT_INSERT bigint NOT NULL,
  SUM_TIMER_INSERT bigint NOT NULL,
  MIN_TIMER_INSERT bigint NOT NULL,
  AVG_TIMER_INSERT bigint NOT NULL,
  MAX_TIMER_INSERT bigint NOT NULL,
  COUNT_UPDATE bigint NOT NULL,
  SUM_TIMER_UPDATE bigint NOT NULL,
  MIN_TIMER_UPDATE bigint NOT NULL,
  AVG_TIMER_UPDATE bigint NOT NULL,
  MAX_TIMER_UPDATE bigint NOT NULL,
  COUNT_DELETE bigint NOT NULL,
  SUM_TIMER_DELETE bigint NOT NULL,
  MIN_TIMER_DELETE bigint NOT NULL,
  AVG_TIMER_DELETE bigint NOT NULL,
  MAX_TIMER_DELETE bigint NOT NULL
);
CREATE UNIQUE INDEX table_io_waits_summary_by_index_usage_object ON performance_schema.table_io_waits_summary_by_index_usage(OBJECT_TYPE,OBJECT_SCHEMA,OBJECT_NAME,INDEX_NAME);

DROP TABLE IF EXISTS performance_schema.table_io_waits_summary_by_table;
CREATE TABLE performance_schema.table_io_waits_summary_by_table (
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ bigint NOT NULL,
  SUM_TIMER_READ bigint NOT NULL,
  MIN_TIMER_READ bigint NOT NULL,
  AVG_TIMER_READ bigint NOT NULL,
  MAX_TIMER_READ bigint NOT NULL,
  COUNT_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE bigint NOT NULL,
  COUNT_FETCH bigint NOT NULL,
  SUM_TIMER_FETCH bigint NOT NULL,
  MIN_TIMER_FETCH bigint NOT NULL,
  AVG_TIMER_FETCH bigint NOT NULL,
  MAX_TIMER_FETCH bigint NOT NULL,
  COUNT_INSERT bigint NOT NULL,
  SUM_TIMER_INSERT bigint NOT NULL,
  MIN_TIMER_INSERT bigint NOT NULL,
  AVG_TIMER_INSERT bigint NOT NULL,
  MAX_TIMER_INSERT bigint NOT NULL,
  COUNT_UPDATE bigint NOT NULL,
  SUM_TIMER_UPDATE bigint NOT NULL,
  MIN_TIMER_UPDATE bigint NOT NULL,
  AVG_TIMER_UPDATE bigint NOT NULL,
  MAX_TIMER_UPDATE bigint NOT NULL,
  COUNT_DELETE bigint NOT NULL,
  SUM_TIMER_DELETE bigint NOT NULL,
  MIN_TIMER_DELETE bigint NOT NULL,
  AVG_TIMER_DELETE bigint NOT NULL,
  MAX_TIMER_DELETE bigint NOT NULL
);
CREATE UNIQUE INDEX table_io_waits_summary_by_table_object ON performance_schema.table_io_waits_summary_by_table(OBJECT_TYPE,OBJECT_SCHEMA,OBJECT_NAME);

DROP TABLE IF EXISTS performance_schema.table_lock_waits_summary_by_table;
CREATE TABLE performance_schema.table_lock_waits_summary_by_table (
  OBJECT_TYPE varchar(64) DEFAULT NULL,
  OBJECT_SCHEMA varchar(64) DEFAULT NULL,
  OBJECT_NAME varchar(64) DEFAULT NULL,
  COUNT_STAR bigint NOT NULL,
  SUM_TIMER_WAIT bigint NOT NULL,
  MIN_TIMER_WAIT bigint NOT NULL,
  AVG_TIMER_WAIT bigint NOT NULL,
  MAX_TIMER_WAIT bigint NOT NULL,
  COUNT_READ bigint NOT NULL,
  SUM_TIMER_READ bigint NOT NULL,
  MIN_TIMER_READ bigint NOT NULL,
  AVG_TIMER_READ bigint NOT NULL,
  MAX_TIMER_READ bigint NOT NULL,
  COUNT_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE bigint NOT NULL,
  COUNT_READ_NORMAL bigint NOT NULL,
  SUM_TIMER_READ_NORMAL bigint NOT NULL,
  MIN_TIMER_READ_NORMAL bigint NOT NULL,
  AVG_TIMER_READ_NORMAL bigint NOT NULL,
  MAX_TIMER_READ_NORMAL bigint NOT NULL,
  COUNT_READ_WITH_SHARED_LOCKS bigint NOT NULL,
  SUM_TIMER_READ_WITH_SHARED_LOCKS bigint NOT NULL,
  MIN_TIMER_READ_WITH_SHARED_LOCKS bigint NOT NULL,
  AVG_TIMER_READ_WITH_SHARED_LOCKS bigint NOT NULL,
  MAX_TIMER_READ_WITH_SHARED_LOCKS bigint NOT NULL,
  COUNT_READ_HIGH_PRIORITY bigint NOT NULL,
  SUM_TIMER_READ_HIGH_PRIORITY bigint NOT NULL,
  MIN_TIMER_READ_HIGH_PRIORITY bigint NOT NULL,
  AVG_TIMER_READ_HIGH_PRIORITY bigint NOT NULL,
  MAX_TIMER_READ_HIGH_PRIORITY bigint NOT NULL,
  COUNT_READ_NO_INSERT bigint NOT NULL,
  SUM_TIMER_READ_NO_INSERT bigint NOT NULL,
  MIN_TIMER_READ_NO_INSERT bigint NOT NULL,
  AVG_TIMER_READ_NO_INSERT bigint NOT NULL,
  MAX_TIMER_READ_NO_INSERT bigint NOT NULL,
  COUNT_READ_EXTERNAL bigint NOT NULL,
  SUM_TIMER_READ_EXTERNAL bigint NOT NULL,
  MIN_TIMER_READ_EXTERNAL bigint NOT NULL,
  AVG_TIMER_READ_EXTERNAL bigint NOT NULL,
  MAX_TIMER_READ_EXTERNAL bigint NOT NULL,
  COUNT_WRITE_ALLOW_WRITE bigint NOT NULL,
  SUM_TIMER_WRITE_ALLOW_WRITE bigint NOT NULL,
  MIN_TIMER_WRITE_ALLOW_WRITE bigint NOT NULL,
  AVG_TIMER_WRITE_ALLOW_WRITE bigint NOT NULL,
  MAX_TIMER_WRITE_ALLOW_WRITE bigint NOT NULL,
  COUNT_WRITE_CONCURRENT_INSERT bigint NOT NULL,
  SUM_TIMER_WRITE_CONCURRENT_INSERT bigint NOT NULL,
  MIN_TIMER_WRITE_CONCURRENT_INSERT bigint NOT NULL,
  AVG_TIMER_WRITE_CONCURRENT_INSERT bigint NOT NULL,
  MAX_TIMER_WRITE_CONCURRENT_INSERT bigint NOT NULL,
  COUNT_WRITE_LOW_PRIORITY bigint NOT NULL,
  SUM_TIMER_WRITE_LOW_PRIORITY bigint NOT NULL,
  MIN_TIMER_WRITE_LOW_PRIORITY bigint NOT NULL,
  AVG_TIMER_WRITE_LOW_PRIORITY bigint NOT NULL,
  MAX_TIMER_WRITE_LOW_PRIORITY bigint NOT NULL,
  COUNT_WRITE_NORMAL bigint NOT NULL,
  SUM_TIMER_WRITE_NORMAL bigint NOT NULL,
  MIN_TIMER_WRITE_NORMAL bigint NOT NULL,
  AVG_TIMER_WRITE_NORMAL bigint NOT NULL,
  MAX_TIMER_WRITE_NORMAL bigint NOT NULL,
  COUNT_WRITE_EXTERNAL bigint NOT NULL,
  SUM_TIMER_WRITE_EXTERNAL bigint NOT NULL,
  MIN_TIMER_WRITE_EXTERNAL bigint NOT NULL,
  AVG_TIMER_WRITE_EXTERNAL bigint NOT NULL,
  MAX_TIMER_WRITE_EXTERNAL bigint NOT NULL
);
CREATE UNIQUE INDEX table_lock_waits_summary_by_table_object ON performance_schema.table_lock_waits_summary_by_table(OBJECT_TYPE,OBJECT_SCHEMA,OBJECT_NAME);

create type performance_schema.enum_threads_instrumented as enum('YES','NO');
create type performance_schema.enum_threads_history as enum('YES','NO');
create type performance_schema.enum_threads_execution_engine as enum('PRIMARY','SECONDARY');
DROP TABLE IF EXISTS performance_schema.threads;
CREATE TABLE performance_schema.threads (
  THREAD_ID bigint NOT NULL,
  NAME varchar(128) NOT NULL,
  TYPE varchar(10) NOT NULL,
  PROCESSLIST_ID bigint DEFAULT NULL,
  PROCESSLIST_USER varchar(32) DEFAULT NULL,
  PROCESSLIST_HOST varchar(255) DEFAULT NULL,
  PROCESSLIST_DB varchar(64) DEFAULT NULL,
  PROCESSLIST_COMMAND varchar(16) DEFAULT NULL,
  PROCESSLIST_TIME bigint DEFAULT NULL,
  PROCESSLIST_STATE varchar(64) DEFAULT NULL,
  PROCESSLIST_INFO text,
  PARENT_THREAD_ID bigint DEFAULT NULL,
  ROLE varchar(64) DEFAULT NULL,
  INSTRUMENTED performance_schema.enum_threads_instrumented NOT NULL,
  --INSTRUMENTED enum('YES','NO') NOT NULL,
  HISTORY performance_schema.enum_threads_history NOT NULL,
  --HISTORY enum('YES','NO') NOT NULL,
  CONNECTION_TYPE varchar(16) DEFAULT NULL,
  THREAD_OS_ID bigint DEFAULT NULL,
  RESOURCE_GROUP varchar(64) DEFAULT NULL,
  EXECUTION_ENGINE performance_schema.enum_threads_execution_engine DEFAULT NULL,
  --EXECUTION_ENGINE enum('PRIMARY','SECONDARY') DEFAULT NULL,
  PRIMARY KEY (THREAD_ID)
);
CREATE INDEX threads_PROCESSLIST_ID ON performance_schema.threads(PROCESSLIST_ID);
CREATE INDEX threads_THREAD_OS_ID ON performance_schema.threads(THREAD_OS_ID);
CREATE INDEX threads_NAME ON performance_schema.threads(NAME);
CREATE INDEX threads_PROCESSLIST_ACCOUNT ON performance_schema.threads(PROCESSLIST_USER,PROCESSLIST_HOST);
CREATE INDEX threads_PROCESSLIST_HOST ON performance_schema.threads(PROCESSLIST_HOST);
CREATE INDEX threads_RESOURCE_GROUP ON performance_schema.threads(RESOURCE_GROUP);

DROP TABLE IF EXISTS performance_schema.tls_channel_status;
CREATE TABLE performance_schema.tls_channel_status (
  CHANNEL varchar(128) NOT NULL,
  PROPERTY varchar(128) NOT NULL,
  VALUE varchar(2048) NOT NULL
);

DROP TABLE IF EXISTS performance_schema.user_defined_functions;
CREATE TABLE performance_schema.user_defined_functions (
  UDF_NAME varchar(64) NOT NULL,
  UDF_RETURN_TYPE varchar(20) NOT NULL,
  UDF_TYPE varchar(20) NOT NULL,
  UDF_LIBRARY varchar(1024) DEFAULT NULL,
  UDF_USAGE_COUNT bigint DEFAULT NULL,
  PRIMARY KEY (UDF_NAME)
);

DROP TABLE IF EXISTS performance_schema.users;
CREATE TABLE performance_schema.users (
  "user" char(32) DEFAULT NULL,
  CURRENT_CONNECTIONS bigint NOT NULL,
  TOTAL_CONNECTIONS bigint NOT NULL
  --UNIQUE users_USER (USER)
);

DROP TABLE IF EXISTS performance_schema.variables_by_thread;
CREATE TABLE performance_schema.variables_by_thread (
  THREAD_ID bigint NOT NULL,
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_VALUE varchar(1024) DEFAULT NULL,
  PRIMARY KEY (THREAD_ID,VARIABLE_NAME)
);

create type performance_schema.enum_variables_info_variable_source as enum('COMPILED','GLOBAL','SERVER','EXPLICIT','EXTRA','USER','LOGIN','COMMAND_LINE','PERSISTED','DYNAMIC');
DROP TABLE IF EXISTS performance_schema.variables_info;
CREATE TABLE performance_schema.variables_info (
  VARIABLE_NAME varchar(64) NOT NULL,
  VARIABLE_SOURCE performance_schema.enum_variables_info_variable_source DEFAULT 'COMPILED',
  --VARIABLE_SOURCE enum('COMPILED','GLOBAL','SERVER','EXPLICIT','EXTRA','USER','LOGIN','COMMAND_LINE','PERSISTED','DYNAMIC') DEFAULT 'COMPILED',
  VARIABLE_PATH varchar(1024) DEFAULT NULL,
  MIN_VALUE varchar(64) DEFAULT NULL,
  MAX_VALUE varchar(64) DEFAULT NULL,
  SET_TIME timestamp(6) NULL DEFAULT NULL,
  SET_USER char(32) DEFAULT NULL,
  SET_HOST char(255) DEFAULT NULL
);

