# DEWS - Dengue Early Warning System

CO3554 Data Management Project (Computer Engineering). Solo project, one semester, Agile (Scrum, 2-week sprints).

DEWS collects dengue case reports, weather data and population data for Sri Lanka, cleans them, joins them by region and week, stores them in one database, and predicts every week whether each region will be at a **Normal** or **Alert** level 2 and 4 weeks ahead. The result is shown on a public risk map. Health officers use a separate login area.

## Scope

- Sri Lanka has **25 districts** but **26 RDHS regions** (Ampara district has two: Ampara and Kalmunai). DEWS stores and predicts for all 26 RDHS regions.
- Alert = weekly cases above that region's 60th percentile.
- The target is about 80 % accuracy, and results are reported as measured. Early tests (before the final model): about 81 % at 2 weeks and 77-79 % at 4 weeks. Final results will be added here.

## How it works

1. **Collect** - NDCU weekly PDF reports, Open-Meteo daily weather, population and boundaries.
2. **Clean** - fix district names, remove duplicates, mark missing weeks, turn daily weather into weekly values.
3. **Store** - PostgreSQL + PostGIS, joined by `district_id` + `week_start`.
4. **Predict** - XGBoost model, trained 2007-2019 and tested 2020-2025.
5. **Show** - React + Leaflet risk map, charts, admin area.

## Tech

Python 3.11+, FastAPI, PostgreSQL 16 + PostGIS, XGBoost, React + TypeScript, Leaflet (OpenStreetMap tiles), Docker Compose, GitHub Actions. Developed on Windows, deployed on Linux.

## Repository layout

| Folder | What is in it |
|---|---|
| `backend/` | Data pipeline and FastAPI API |
| `frontend/` | React website and admin pages |
| `ml/` | Model training and testing |
| `db/` | Database setup and SQL |
| `data/` | Small samples only (full raw data is not in Git) |
| `docs/` | SRS, diagrams, data sources |

## Documents

- [Software Requirement Specification](docs/Software_Requirement_Specification_DEWS.docx)
- [Data sources](docs/DATA_SOURCES.md)
- Diagrams in [docs/diagrams](docs/diagrams): use case, architecture, data flow (level 0 and 1), ER

## Run the database

```bash
cp .env.example .env      # then set your own password in .env
docker compose up -d db
```

The `.env` file is ignored by Git. Never commit passwords or keys.

## Status

Sprint 1 (28 Sep - 11 Oct 2026): SRS, diagrams, repository, Jira board. Work is tracked in Jira (key DEWS).

## Data and licences

Data comes from public sources: Epidemiology Unit and NDCU reports (compiled in the open `denguedatahub` and `lk_dengue` datasets), Open-Meteo, and the Department of Census and Statistics. Check each source's licence before reusing the data.
