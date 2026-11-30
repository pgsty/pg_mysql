/*-------------------------------------------------------------------------
 *
 * adapter.h
 *	  pg_mysql replacement for openHalo's core adapter/mysql/adapter.h.
 *
 * openHalo kept these MySQL session globals in its modified backend; in
 * pg_mysql they live in the extension (mys_compat.c).
 *
 *
 * Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
 * Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
 * See COPYRIGHT for the original OpenHalo notice.
 *
 *-------------------------------------------------------------------------
 */
#ifndef ADAPTER_H
#define ADAPTER_H

#include "postgres.h"

extern char *halo_mysql_version;
extern bool halo_mysql_explicit_defaults_for_timestamp;
extern unsigned long foundRows;
extern long long affectedRows;
extern unsigned long lastInsertID;
extern bool isStrictTransTablesOn;
extern Oid	caseInsensitiveId;

extern Oid	getCaseInsensitiveId(void);

#endif							/* ADAPTER_H */
