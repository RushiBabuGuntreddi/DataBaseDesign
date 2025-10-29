# Cricket Statistics Database (Course project)

This repo contains the artifacts for a course project on relational database design and querying for a cricket statistics dataset. It includes the relational schema (DDL), sample data, the exact assignment queries, a short index analysis, an ER diagram, and a Python script used in another course assignment.

Files (what to keep / what they represent)
- `cricket_schema.sql` — DDL: CREATE TABLE statements (relational schema).
- `cricket_data.sql` — Data: INSERT statements to populate the schema.
- `cricket_full.sql` — (original combined dump) full schema + data (kept for convenience).
- `cricket_queries.sql` — Assignment 3 queries (verbatim from coursework).
- `cricket_queries.pdf` — PDF copy of the assignment queries (renamed to fix typo).
- `cricket_er_diagram.pdf` / `cricket_relation_schema.pdf` — provided ER / relation diagrams.
- `indexes_and_analysis.pdf` / `indexes_and_analysis.sql` — index recommendations and EXPLAIN workflow.
- `validate_enrollment.py` — Python script (original `assignment4.py`) — CLI for enrollment/teaching validation.
- `README.md` — this file: project overview and quick start.
 - `README.md` — this file: project overview and quick start.

General quick start (what to do locally)

Prerequisites
- MySQL server (or MariaDB) and a MySQL client.
- Python 3.

1) Load the schema and data into MySQL (adjust credentials and DB name first):

```sql
-- in a MySQL client connected to your server
CREATE DATABASE IF NOT EXISTS cricket_db;
USE cricket_db;
SOURCE cricket_schema.sql;
SOURCE cricket_data.sql;
```

2) Run the assignment queries (verbatim):

```sql
USE cricket_db;
SOURCE cricket_queries.sql;
```

3) Run the Python script (adjust DB config via environment variables or edit script):

PowerShell example (temporary env vars):

```powershell
$env:DB_HOST = 'localhost'; $env:DB_USER = 'root'; $env:DB_PASSWORD = 'changeme'; $env:DB_NAME = 'cricket_db'
python validate_enrollment.py
```

Indexing / EXPLAIN workflow (short)
- Edit `indexes_and_analysis.sql` to apply recommended CREATE INDEX statements.
- Run EXPLAIN on a slow/important query before and after creating the index to capture differences.

Suggested git workflow (commands you can run locally)

```powershell
# stage changes
git add .
# commit
git commit -m "Normalize filenames, add README and split SQL"
# push (only run if your remote is configured)
git push origin main
```

How to map these artifacts to a resume (short guidance)
- Schema / DDL: reference `cricket_schema.sql` and `cricket_relation_schema.pdf` as evidence of ERRelational mapping.
- Populated dataset: reference `cricket_data.sql` or `cricket_full.sql` to show data population and test queries.
- Complex SQL work: point to `cricket_queries.sql` (verbatim assignment queries) in the repo.
- Performance tuning: point to `indexes_and_analysis.sql` / `indexes_and_analysis.pdf` and describe EXPLAIN results.
- Tooling / scripts: `validate_enrollment.py` shows a small Python program interacting with MySQL.

If you want, I can now:
- apply these filename renames in the repo (done in this session), commit the changes, and push to a remote if you provide the remote name/credentials or confirm to push; or
- additionally generate `er_diagram.png` from the DOT or extract a PNG from the provided PDF and add it to the repo.

---
Minimal contact: tell me whether you want me to create the commit and push; if yes, confirm the remote branch (`main`/`master`) or provide the remote name.
