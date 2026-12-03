#!/bin/bash
# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
# MySQL storage-engine options on kernels with table access methods:
#   ENGINE=OrioleDB  -> USING orioledb      (OrioleDB kernel + orioledb)
#   ENCRYPTION='Y'   -> USING tde_heap      (Percona kernel + pg_tde)
# For TDE it also checks the data files on disk for the plaintext markers.
#
#   engines_check.sh <prefix> <pgport> <mysqlport> <pgdata>
set -u
BIN=$1/bin PGPORT=$2 MYPORT=$3 DATA=$4
P="$BIN/psql -h /tmp -p $PGPORT -U postgres -At"
M="mysql -h127.0.0.1 -P$MYPORT -udbuser_mysql -pMysql.123 test"

am_of() { $P -c "SELECT a.amname FROM pg_class c JOIN pg_am a ON a.oid = c.relam WHERE c.oid = 'test.$1'::regclass"; }

if $P -c "SELECT 1 FROM pg_am WHERE amname = 'tde_heap'" | grep -q 1; then
  $M -e "DROP TABLE IF EXISTS secret, later_t, clear_t;
         CREATE TABLE secret (id int AUTO_INCREMENT PRIMARY KEY, card varchar(32)) ENCRYPTION='Y';
         CREATE TABLE later_t (id int PRIMARY KEY, card varchar(32));
         CREATE TABLE clear_t (id int PRIMARY KEY, card varchar(32));
         INSERT INTO secret (card) VALUES ('SECRET-MARKER-1');
         INSERT INTO later_t VALUES (1, 'LATER-MARKER-2');
         INSERT INTO clear_t VALUES (1, 'CLEAR-MARKER-3');
         ALTER TABLE later_t ENCRYPTION='Y';"
  $P -c "CHECKPOINT" >/dev/null
  for t in secret later_t clear_t; do
    f="$DATA/$($P -c "SELECT pg_relation_filepath('test.$t')")"
    echo "$t: access_method=$(am_of $t) pg_tde_is_encrypted=$($P -c "SELECT pg_tde_is_encrypted('test.$t')")" \
         "plaintext_in_datafile=$(grep -c -a MARKER "$f")" \
         "mysql_reads=$($M -N -e "SELECT card FROM $t")"
  done
fi

if $P -c "SELECT 1 FROM pg_am WHERE amname = 'orioledb'" | grep -q 1; then
  $M -e "DROP TABLE IF EXISTS o_t; CREATE TABLE o_t (id int AUTO_INCREMENT PRIMARY KEY, v varchar(10)) ENGINE=OrioleDB;
         INSERT INTO o_t (v) VALUES ('x'), ('y');"
  echo "o_t: access_method=$(am_of o_t) rows=$($M -N -e "SELECT count(*) FROM o_t")"
fi

# MySQL ALTERs that rewrite an encrypted table must keep it encrypted
if $P -c "SELECT 1 FROM pg_am WHERE amname = 'tde_heap'" | grep -q 1; then
  $M -e "ALTER TABLE secret MODIFY card varchar(64) NOT NULL; ALTER TABLE secret ADD COLUMN extra int;
         INSERT INTO secret (card) VALUES ('SECRET-MARKER-4')"
  $P -c "CHECKPOINT" >/dev/null
  f="$DATA/$($P -c "SELECT pg_relation_filepath('test.secret')")"
  echo "secret after MODIFY: access_method=$(am_of secret) pg_tde_is_encrypted=$($P -c "SELECT pg_tde_is_encrypted('test.secret')")" \
       "plaintext_in_datafile=$(grep -c -a MARKER "$f")" "rows=$($M -N -e "SELECT count(*) FROM secret")"
fi
