# Oracle SQL & PL/SQL Self-Check (Chapters 1–10)

Self-Check exercises for chapters 1–10 of the book
**「오라클 SQL과 PL/SQL을 다루는 기술」** ([thebook.io/006696](https://thebook.io/006696)).

Each chapter folder has the SQL/PL/SQL answer file. The results (screenshots) are submitted in the Self-Check template, not stored in this repo.

## Environment

| | Book | This project |
|---|---|---|
| Database | Oracle 11g (installed on Windows) | Oracle Database Free 26ai in Docker (`gvenzl/oracle-free:23-full`), service `FREEPDB1` |
| Client | SQL Developer | IntelliJ IDEA Ultimate (Database tools) |
| User | `ora_user` / tablespace `MYTS` | same |
| Sample data | `expall.dmp`, `expcust.dmp` | same, from [gilbutitbook/006696](https://github.com/gilbutitbook/006696) (not included in this repo) |

## Setup

1. Start Oracle:
   ```
   docker run -d --name oracle-book -p 1521:1521 -e ORACLE_PASSWORD=<password> gvenzl/oracle-free:23-full
   docker logs -f oracle-book
   ```
   Wait until the log shows `DATABASE IS READY TO USE!`.

2. Create the tablespace and user:
   ```
   docker cp setup/00_setup_as_system.sql oracle-book:/tmp/setup.sql
   docker exec oracle-book bash -c "sqlplus -s system/<password>@localhost/FREEPDB1 @/tmp/setup.sql"
   ```

3. Import the book's sample data:
   ```
   docker cp expall.dmp oracle-book:/tmp/expall.dmp
   docker cp expcust.dmp oracle-book:/tmp/expcust.dmp
   docker exec -e NLS_LANG=AMERICAN_AMERICA.KO16MSWIN949 oracle-book bash -c "cd /tmp && imp ora_user/hong@localhost/FREEPDB1 file=expall.dmp full=y ignore=y"
   docker exec -e NLS_LANG=AMERICAN_AMERICA.KO16MSWIN949 oracle-book bash -c "cd /tmp && imp ora_user/hong@localhost/FREEPDB1 file=expcust.dmp full=y ignore=y"
   ```

4. In IntelliJ: Database → + → Data Source → Oracle → host `localhost`, port `1521`, connection type **Service name**, service `FREEPDB1`, user `ora_user`.

5. Open a `chNN/chNN.sql` file, attach the data source, and run statements with **Ctrl+Enter**.
   For chapters 8–10, turn on **DBMS_OUTPUT** in the Services window.

## Structure

```
setup/                     tablespace + user creation (run once as SYSTEM)
ch01/ … ch10/              chNN.sql (Self-Check answers)
```

## Chapters

| Ch | Topic | Self-Check |
|---|---|---|
| 1 | Environment and sample schema | Table list after import |
| 2 | Tables, constraints, sequences | ORDERS, ORDER_ITEMS, PROMOTIONS, FLOAT precision, ORDERS_SEQ |
| 3 | INSERT, MERGE, conditions | INSERT…SELECT, MERGE, IS NULL, BETWEEN and ANY/ALL rewrites |
| 4 | Single-row functions | SUBSTR, MONTHS_BETWEEN, REPLACE, TRANSLATE, DECODE, CASE |
| 5 | GROUP BY and set operators | Grouping, ROLLUP → UNION ALL, pivot with CASE |
| 6 | Joins and subqueries | Multi-table join, outer join errors, ANSI join, EXISTS → IN, inline views |
| 7 | Hierarchical queries, WITH, analytic functions | SYS_CONNECT_BY_PATH, LEAD, WIDTH_BUCKET, RANK, RATIO_TO_REPORT |
| 8 | PL/SQL basics | Anonymous blocks, %TYPE, SELECT INTO, INSERT |
| 9 | Control statements, functions, procedures | FOR REVERSE, my_initcap, my_last_day, hierarchy / MERGE / upsert procedures |
| 10 | Exception handling | System exceptions, user-defined exceptions, PRAGMA EXCEPTION_INIT, RAISE_APPLICATION_ERROR |

## Differences from the book

- **SQL*Plus commands in IntelliJ:** `EXEC proc(...);` is a SQL*Plus command, and IntelliJ returns ORA-00900 for it. Procedures are called with `BEGIN proc(...); END;` (or `CALL`).
  Ch10 Q2 was also checked with the real `EXEC` in SQL*Plus inside the container, with the same ORA-00001 result.
  `SET SERVEROUTPUT ON` is replaced by IntelliJ's DBMS_OUTPUT toggle.
- **Dates:** results that use `SYSDATE` (ch4 Q2/Q5/Q6, ch7 Q3) are based on 2026, so ages and years of service differ from the book's 2014-era results.
- **Date format:** IntelliJ shows dates as `YYYY-MM-DD HH24:MI:SS`.
- **Re-runnable scripts:** `DROP TABLE IF EXISTS` (Oracle 23ai+) is used before CREATE.

### Fixes to the official answer files

| Ch / Q | Book's answer | Fixed |
|---|---|---|
| 2 Q1 | DEFAULT 0 on ORDER_STATUS | DEFAULT 0 on ORDER_TOTAL |
| 2 Q2 | Extra ORDER_MODE column | Removed |
| 2 Q3 | NUMBER(12), VARCHAR2(8) | NUMBER(6,0), VARCHAR2(20) as in the question |
| 4 Q1 | LPAD cuts long phone numbers | `'(02)' \|\| SUBSTR(...)` |
| 4 Q6 | Every customer becomes '10대' | Age-based CASE |
| 5 Q5, 7 Q5 | 201311 column shows 201310 data | Each month correct |
| 9 Q2 | One-word input returns one letter | Rewritten |
| 9 Q4, Q5, Q6 | Compile errors (`ch11_*` names, missing comma) | Fixed |

The template's "203110" (ch5 Q5, ch7 Q5) is a typo for 201310.

## Notes

- Ch8 Q3 inserts a new employee. Run it only once.
- IntelliJ may block `DELETE` without `WHERE` (ch9 Q4) as an "unsafe query". Click **Execute**, or turn off the warning in Settings → Tools → Database → Query Execution.
- The sample data files belong to the publisher (길벗) and aren't included in this repo.