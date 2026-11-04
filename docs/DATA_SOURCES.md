# DEWS – Raw Data Inventory

Collected: 2026-09-28. All sources are public and free.

| File | What it is | Coverage | Source |
|---|---|---|---|
| `raw/dengue_weekly_district_2006_2026.csv` | Weekly dengue cases per district (year, week, start/end date, district, cases) | 26 RDHS regions, week 52 of 2006 → mid-2026 (26,311 rows, no missing values) | Epidemiology Unit *Weekly Epidemiological Reports*, compiled in the `denguedatahub` R package (Talagala et al.) – github.com/thiyangt/denguedatahub |
| `raw/dengue_annual_national_1989_2023.csv` | National dengue cases per year + epidemic flag | 1989–2023 | same package |
| `raw/ndcu_2026/ndcu_cases_by_district_2026.csv` | NDCU weekly update tables: cases this week / last week / cumulative, this year vs last year, per district | 14 weeks, May–Sep 2026 | National Dengue Control Unit weekly PDFs (dengue.health.gov.lk), extracted by github.com/nuuuwan/lk_dengue |
| `raw/ndcu_2026/ndcu_high_risk_moh_2026.csv` | High-risk MOH areas each week: cases, population, cases per 100k | 14 weeks, May–Sep 2026 | same |
| `raw/moh_areas_333.csv` | All 333 MOH areas: id, name, district, centroid lat/lng, population | current | github.com/nuuuwan/lk_dengue |
| `raw/moh_boundaries.topojson` | MOH-area boundary polygons (for the risk map) | 333 MOH areas | same |
| `raw/weather/dews_weather_daily_2006_2026.csv` | Daily rainfall, mean/max/min temperature, mean humidity per district | 26 districts, 2006-12-01 → 2026-09-22 (188,136 rows, no missing values; fetched in 2 parts because of the API hourly limit) | Open-Meteo Historical Weather API (archive-api.open-meteo.com), point = population-weighted district centre |

## Known data issues (to handle in cleaning / state in the SRS)
- The dengue data uses **26 RDHS regions**. Sri Lanka has 25 districts, but Ampara district has two RDHS regions: Ampara and Kalmunai. Name spellings also differ between sources (`Hambanthota` vs `Hambantota`, `NuwaraEliya` vs `Nuwara Eliya`, `Kalmune` vs `Kalmunai`) → needs a district-name mapping table.
- Historical data (2006–2026) is **district-level only**. MOH-level case counts exist only for the weekly *high-risk* MOH list (2026), not for all 333 MOH areas.
- Case counts are *notified* cases, not true infections (under-reporting is a stated limitation).
- 2017 is the largest outbreak on record (174,687 cases) – a good "time-travel" backtest for the demo.
- Weather is from a reanalysis model at one point per district, not a ground weather station.
