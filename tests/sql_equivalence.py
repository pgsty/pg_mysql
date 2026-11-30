#!/usr/bin/env python3
# Copyright (c) 2026, Ruohang Feng @ PGSTY PTE. LTD.
"""Compare the catalog effects of two pg_mysql installation scripts.

    PG_CONFIG=<prefix>/bin/pg_config tests/sql_equivalence.py OLD NEW

OLD and NEW are script paths, or rev:<commit> to assemble the script from
that commit's sql/manifest.mk.  A temporary cluster preloads pg_mysql and
installs each script with CREATE EXTENSION into a database of its own.  The
fingerprint of a database is every row of every non-shared system catalog,
with OIDs (also inside expression trees) replaced by object identities, and
the contents of the extension's tables in physical order.  The run fails
unless both fingerprints are identical; OIDs themselves may differ.

PG_MYSQL_LIBDIR is prepended to dynamic_library_path.  PG_MYSQL_TMPDIR sets
the parent of the cluster directory, which also holds the Unix socket.
"""
import difflib
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent.parent
FIRST_NORMAL_OID = 16384
ENV = {**os.environ, "LC_ALL": "C"}

# pg_class columns that describe storage, not definitions (also pg_attver below)
PHYSICAL = {("pg_class", c) for c in ("relfilenode", "relpages", "reltuples", "relallvisible",
                                      "relallfrozen", "relfrozenxid", "relminmxid")}
SKIPPED_CATALOGS = {"pg_statistic", "pg_statistic_ext_data", "pg_largeobject"}
# catalogs that refer to an object by (class, object, subobject)
POLYMORPHIC = {
    "pg_depend": [("classid", "objid", "objsubid"), ("refclassid", "refobjid", "refobjsubid")],
    "pg_description": [("classoid", "objoid", "objsubid")],
    "pg_init_privs": [("classoid", "objoid", "objsubid")],
    "pg_seclabel": [("classoid", "objoid", "objsubid")],
}
REG_TYPES = {24, 2202, 2203, 2204, 2205, 2206, 3734, 3769, 4089, 4096, 4191}
OID_CONST_TYPES = REG_TYPES | {26}
NODE_TREE = 194
# Oid fields of the expression and query nodes (src/include/nodes/primnodes.h, parsenodes.h)
OID_FIELDS = set("""
aggcollid aggfnoid aggtranstype aggtype array_collid array_typeid casecollid casetype
checkAsUser coalescecollid coalescetype collOid collation constcollid constraint consttype
cycle_mark_collation cycle_mark_neop cycle_mark_type element_typeid endInRangeFunc eqop
exprBaseType firstColCollation firstColType funccollid funcid funcresulttype hashfuncid
inRangeColl indexOid infercollid inferopclass inputcollid langOid minmaxcollid minmaxtype
msfcollid msftype negfuncid oid old_pktable_oid opcollid opfuncid opno opresulttype owner
ownerId paramcollid paramtype refcollid refcontainertype refelemtype refrestype relationOid
relid resorigtbl resultcollid resulttype row_typeid seqid sortop startInRangeFunc tsmhandler
type typeId typeOid typid varcollid vartype wincollid winfnoid wintype""".split())


def assemble(spec, dest):
    """Write the script named by spec (a path or rev:<commit>) to dest."""
    if spec.startswith("rev:"):
        rev = spec[4:]
        show = lambda path: subprocess.check_output(["git", "-C", ROOT, "show", f"{rev}:{path}"])
        parts = re.findall(r"sql/baseline/\S+\.sql", show("sql/manifest.mk").decode())
        dest.write_bytes(b"".join(show(part) for part in parts))
    else:
        shutil.copyfile(spec, dest)


def unescape(field):
    if field == r"\N":
        return None
    if "\\" not in field:
        return field
    return re.sub(r"\\(.)", lambda m: {"n": "\n", "t": "\t", "r": "\r", "b": "\b",
                                       "f": "\f", "v": "\v"}.get(m.group(1), m.group(1)), field)


class Database:
    def __init__(self, bindir, socket, name):
        self.cmd = [bindir / "psql", "-XAtq", "-v", "ON_ERROR_STOP=1", "-h", socket,
                    "-p", "5432", "-U", "postgres", "-d", name]

    def rows(self, query):
        """Rows of query via COPY: output functions only, no casts."""
        sql = f"SET search_path = pg_catalog; COPY ({query}) TO STDOUT"
        out = subprocess.run([*self.cmd, "-c", sql], check=True, env=ENV,
                             capture_output=True, text=True).stdout
        return [[unescape(f) for f in line.split("\t")] for line in out.split("\n") if line]


def fingerprint(db):
    catalogs = {oid: name for oid, name in db.rows(
        "SELECT oid, relname FROM pg_class WHERE relnamespace = 'pg_catalog'::regnamespace AND relkind = 'r'")}
    shared = {name for name, in db.rows("SELECT relname FROM pg_class WHERE relnamespace = "
                                        "'pg_catalog'::regnamespace AND relkind = 'r' AND relisshared")}
    columns = {}
    for rel, name, typ in db.rows(
            "SELECT attrelid, attname, atttypid FROM pg_attribute WHERE attrelid IN "
            "(SELECT oid FROM pg_class WHERE relnamespace = 'pg_catalog'::regnamespace "
            "AND relkind = 'r') AND attnum > 0 AND NOT attisdropped "
            "ORDER BY attrelid, attnum"):
        columns.setdefault(catalogs[rel], []).append((name, int(typ)))
    foreign = {}
    for fktable, fkcols, pktable, pkcols, is_array in db.rows(
            "SELECT fktable::oid, fkcols, pktable::oid, pkcols, is_array FROM pg_get_catalog_foreign_keys()"):
        if pkcols == "{oid}" and "," not in fkcols:
            foreign[(catalogs.get(fktable), fkcols.strip("{}"))] = (catalogs[pktable], is_array == "t")

    # identities of every object, by catalog and globally (OIDs come from one counter)
    ident, by_oid = {}, {}
    for cat, cols in columns.items():
        if cat in SKIPPED_CATALOGS or "oid" not in dict(cols) or cat == "pg_enum" or \
                cat in shared and cat not in ("pg_authid", "pg_tablespace", "pg_database"):
            continue
        for oid, identity in db.rows(f"SELECT oid, (pg_identify_object('{cat}'::regclass, oid, 0)).identity "
                                     f"FROM {cat}"):
            ident[(cat, oid)] = identity
    for oid, typ, label in db.rows("SELECT oid, enumtypid, enumlabel FROM pg_enum"):
        ident[("pg_enum", oid)] = f"{ident[('pg_type', typ)]}:{label}"
    # TOAST relations are named after the OID of their owner
    toast = {oid for oid, nsp in db.rows("SELECT oid, relnamespace FROM pg_class") if nsp == "99"}
    for owner, rel in db.rows("SELECT oid, reltoastrelid FROM pg_class WHERE reltoastrelid <> 0"):
        ident[("pg_class", rel)] = f"toast of {ident[('pg_class', owner)]}"
    for index, rel in db.rows("SELECT indexrelid, indrelid FROM pg_index"):
        if rel in toast:
            ident[("pg_class", index)] = f"index of {ident[('pg_class', rel)]}"
    for (cat, oid), identity in ident.items():
        if int(oid) >= FIRST_NORMAL_OID:
            by_oid[oid] = f"{cat}:{identity}"
    # constants of these types hold an OID: oid, reg* and enum (the label's pg_enum OID)
    oid_consts = {str(t) for t in OID_CONST_TYPES} | {t for t, in db.rows("SELECT oid FROM pg_type WHERE typtype = 'e'")}
    attname = {(rel, num): name for rel, num, name in
               db.rows("SELECT attrelid, attnum, attname FROM pg_attribute")}

    def ref(cat, oid):
        if oid in (None, "0"):
            return "-"
        return ident.get((cat, oid), f"?{cat}:{oid}")

    def poly(classid, objid, subid):
        cat = catalogs.get(classid, f"?{classid}")
        text = f"{cat}:{ref(cat, objid)}"
        if subid not in (None, "0"):
            text += f".{attname.get((objid, subid), subid) if cat == 'pg_class' else subid}"
        return text

    def tree(text):
        def field(m):
            name, value = m.group(1), m.group(2)
            if name in OID_FIELDS and value in by_oid:
                return f":{name} {{{by_oid[value]}}}"
            return m.group(0)

        def oid_list(m):
            return "(o " + " ".join(by_oid.get(v, v) for v in m.group(1).split()) + ")"

        def const(m):
            data = [int(b) for b in m.group(3).split()]
            value = str(int.from_bytes(bytes(b & 0xFF for b in data[:4]), "little"))
            if value in by_oid:
                return m.group(1) + "{" + by_oid[value] + "}" + m.group(4)
            return m.group(0)

        text = re.sub(r"(\{CONST :consttype (\d+) [^{}]*?:constvalue \d+ \[ )([-\d ]+?)( \])",
                      lambda m: const(m) if m.group(2) in oid_consts else m.group(0), text)
        text = re.sub(r":(\w+) (\d+)", field, text)
        return re.sub(r"\(o ([\d ]+)\)", oid_list, text)

    lines = []
    for cat, cols in sorted(columns.items()):
        if cat in SKIPPED_CATALOGS or cat in shared:
            continue
        select = ", ".join(f'"{name}"::oid' if typ in REG_TYPES else f'"{name}"' for name, typ in cols)
        names = [name for name, _ in cols]
        poly_cols = {c for triple in POLYMORPHIC.get(cat, []) for c in triple}
        for row in db.rows(f"SELECT {select} FROM {cat}"):
            values = dict(zip(names, row))
            out = [poly(*(values[c] for c in triple)) for triple in POLYMORPHIC.get(cat, [])]
            for (name, typ), value in zip(cols, row):
                if (cat, name) in PHYSICAL or name in poly_cols:
                    continue
                if name == "oid":
                    if cat == "pg_enum":
                        continue
                    value = ref(cat, value)
                elif (cat, name) in foreign:
                    pk, is_array = foreign[(cat, name)]
                    if value is not None and is_array:
                        value = "[" + ", ".join(ref(pk, v) for v in re.findall(r"\d+", value)) + "]"
                    else:
                        value = ref(pk, value)
                elif typ == NODE_TREE and value is not None:
                    value = tree(value)
                elif cat == "pg_class" and name == "relname" and values["oid"] in toast:
                    value = ident[("pg_class", values["oid"])]
                elif cat == "pg_attribute" and name == "attoptions" and value is not None:
                    # PG19 stamps attributes with the WAL position of their creation
                    value = re.sub(r"pg_attver=\d+", "pg_attver=*", value)
                out.append(f"{name}={value}")
            lines.append(cat + "\t" + "\t".join(out))

    members = db.rows("SELECT c.oid, c.relkind, format('%I.%I', n.nspname, c.relname) FROM pg_depend d "
                      "JOIN pg_class c ON c.oid = d.objid JOIN pg_namespace n ON n.oid = c.relnamespace "
                      "WHERE d.classid = 'pg_class'::regclass AND d.refclassid = 'pg_extension'::regclass "
                      "AND d.deptype = 'e' AND c.relkind IN ('r', 'p', 'S')")
    for _, kind, rel in sorted(members, key=lambda m: m[2]):
        order = " ORDER BY ctid" if kind != "S" else ""
        for i, row in enumerate(db.rows(f"SELECT * FROM {rel}{order}")):
            lines.append(f"data\t{rel}\t{i}\t" + "\t".join("\\N" if v is None else v for v in row))
    return sorted(lines)


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    bindir = Path(subprocess.check_output([os.environ.get("PG_CONFIG", "pg_config"), "--bindir"],
                                          text=True).strip())
    with tempfile.TemporaryDirectory(prefix="pg-mysql-eq-", dir=os.environ.get("PG_MYSQL_TMPDIR")) as temp:
        root = Path(temp)
        data = root / "data"
        subprocess.run([bindir / "initdb", "-D", data, "-U", "postgres", "-E", "UTF8", "--no-locale",
                        "--auth=trust"], check=True, stdout=subprocess.DEVNULL, env=ENV)
        conf = [f"listen_addresses = ''", "port = 5432", f"unix_socket_directories = '{root}'",
                "shared_preload_libraries = 'pg_mysql'", "mysql.port = 0", "autovacuum = off", "fsync = off"]
        if os.environ.get("PG_MYSQL_LIBDIR"):
            conf.append(f"dynamic_library_path = '{os.environ['PG_MYSQL_LIBDIR']}:$libdir'")
        with (data / "postgresql.conf").open("a") as config:
            config.write("\n" + "\n".join(conf) + "\n")
        ctl = [bindir / "pg_ctl", "-D", data, "-l", root / "server.log", "-w"]
        subprocess.run([*ctl, "start"], check=True, stdout=subprocess.DEVNULL, env=ENV)
        try:
            prints = {}
            for name, spec in (("old", sys.argv[1]), ("new", sys.argv[2])):
                extension = root / name / "extension"
                extension.mkdir(parents=True)
                shutil.copyfile(ROOT / "pg_mysql.control", extension / "pg_mysql.control")
                assemble(spec, extension / "pg_mysql--1.0.sql")
                subprocess.run([bindir / "createdb", "-h", root, "-p", "5432", "-U", "postgres", name],
                               check=True, env=ENV)
                install = (f"SET client_min_messages = warning; SET extension_control_path = '{root / name}:$system'; "
                           "CREATE EXTENSION pg_mysql")
                subprocess.run([*Database(bindir, root, name).cmd, "-c", install], check=True, env=ENV)
                prints[name] = fingerprint(Database(bindir, root, name))
        except Exception:
            if (root / "server.log").is_file():
                print((root / "server.log").read_text()[-4000:], file=sys.stderr)
            raise
        finally:
            subprocess.run([*ctl, "-m", "fast", "stop"], check=True, stdout=subprocess.DEVNULL, env=ENV)
    # covers: SPEC-010/AC-1
    old, new = prints["old"], prints["new"]
    if old == new:
        data_rows = sum(line.startswith("data\t") for line in old)
        print(f"PASS identical fingerprints: {len(old)} lines, {data_rows} extension table rows")
        return 0
    diff = list(difflib.unified_diff(old, new, "old", "new", n=0, lineterm=""))
    print("\n".join(diff[:400]))
    print(f"FAIL {sum(l.startswith('-') for l in diff) - 1} lines only in old, "
          f"{sum(l.startswith('+') for l in diff) - 1} only in new", file=sys.stderr)
    return 1


if __name__ == "__main__":
    sys.exit(main())
