# Oracle SQL & PL/SQL Self-Check (Chapters 1–10)

Self-Check exercises from the book 「오라클 SQL과 PL/SQL을 다루는 기술」 (thebook.io/006696).

## Environment
- Oracle AI Database 26ai Free (Docker image `gvenzl/oracle-free:23-full`), service `FREEPDB1`
- IntelliJ IDEA Ultimate (Database tools)
- Sample data: `expall.dmp`, `expcust.dmp` from https://github.com/gilbutitbook/006696

## Setup
```
docker run -d --name oracle-book -p 1521:1521 -e ORACLE_PASSWORD=<password> gvenzl/oracle-free:23-full
docker cp setup/00_setup_as_system.sql oracle-book:/tmp/setup.sql
docker exec oracle-book bash -c "sqlplus -s system/<password>@localhost/FREEPDB1 @/tmp/setup.sql"
docker exec -e NLS_LANG=AMERICAN_AMERICA.KO16MSWIN949 oracle-book bash -c "cd /tmp && imp ora_user/hong@localhost/FREEPDB1 file=expall.dmp full=y ignore=y"
docker exec -e NLS_LANG=AMERICAN_AMERICA.KO16MSWIN949 oracle-book bash -c "cd /tmp && imp ora_user/hong@localhost/FREEPDB1 file=expcust.dmp full=y ignore=y"
```

## Structure
- `setup/` – tablespace and user creation
- `chNN/` – Self-Check answers (`chNN.sql`) and result screenshots