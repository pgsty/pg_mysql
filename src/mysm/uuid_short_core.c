/*-------------------------------------------------------------------------
 *
 * uuid_short_core.c
 *	  MySQL UUID_SHORT() lock-free shared-memory generator
 *
 * Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
 * Portions Copyright (c) 2019-2026, Halo Tech Co.,Ltd.
 * See COPYRIGHT for the original OpenHalo notice.
 *
 *-------------------------------------------------------------------------
 */

#include "postgres.h"
#include "halo_mysql.h"
#include "mysm_compat.h"

#include <time.h>

#include "adapter/mysql/uuidShort.h"
#include "miscadmin.h"
#include "port/atomics.h"
#include "storage/shmem.h"

typedef struct UuidShortSharedState
{
	pg_atomic_uint64 counter;
} UuidShortSharedState;

static UuidShortSharedState *uuid_short_shmem = NULL;

static uint64
compute_initial_uuid_short(uint64 startup_secs)
{
	return (((uint64) mys_server_id) << 56) |
		((startup_secs & 0xFFFFFFFFULL) << 24);
}

Size
UuidShortShmemSize(void)
{
	return MAXALIGN(sizeof(UuidShortSharedState));
}

void
UuidShortShmemInit(void)
{
	bool		found = false;

	uuid_short_shmem = (UuidShortSharedState *)
		ShmemInitStruct("MySQL UUID_SHORT State",
						sizeof(UuidShortSharedState),
						&found);

	if (!found)
	{
		pg_atomic_init_u64(&uuid_short_shmem->counter,
						   compute_initial_uuid_short((uint64) time(NULL)));
	}
}

unsigned long long
getUuidShort(void)
{
	if (!uuid_short_shmem)
		ereport(ERROR, (errcode(ERRCODE_OBJECT_NOT_IN_PREREQUISITE_STATE),
						errmsg("UUID_SHORT() requires pg_mysql in shared_preload_libraries")));
	return (unsigned long long) (pg_atomic_fetch_add_u64(&uuid_short_shmem->counter, 1) + 1);
}
