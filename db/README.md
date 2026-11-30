# db

Database files (PostgreSQL + PostGIS). Local development uses PostgreSQL 18.

- `init/` - SQL files that run when the database is first created (Docker).
- `sql/01_load_raw_cases.sql` - loads the raw weekly dengue CSV into a staging table `raw_dengue_weekly` (26,311 rows, 2006-2026). The CSV itself is not in Git (see `data/README.md`).
- `sql/02_practice_queries.sql` - Week 1 SQL practice on the raw table (answers in `02_practice_answers.sql`).
- Next (Week 2): table definitions from the ER diagram in `docs/diagrams` (`schema.sql`).
