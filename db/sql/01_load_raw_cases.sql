-- DEWS | Day 1 | Load the raw dengue CSV into PostgreSQL
-- Run in "SQL Shell (psql)", connected to the dews database (from the repo folder):
--   \i 'C:/Users/Abhishek/Desktop/DEWS Project/dews-dengue-early-warning/db/sql/01_load_raw_cases.sql'
-- This is a RAW (staging) table. The real tables from the ER diagram come in Week 2.

DROP TABLE IF EXISTS raw_dengue_weekly;

CREATE TABLE raw_dengue_weekly (
    year        INTEGER      NOT NULL,
    week        INTEGER      NOT NULL,
    start_date  DATE         NOT NULL,
    end_date    DATE         NOT NULL,
    district    VARCHAR(20)  NOT NULL,   -- actually RDHS region (26 of them)
    cases       NUMERIC(7,1) NOT NULL
);

-- Dates in the CSV look like 12/23/2006 (month/day/year)
SET datestyle = 'ISO, MDY';

\copy raw_dengue_weekly FROM 'C:/Users/Abhishek/Desktop/DEWS Project/data/raw/dengue_weekly_district_2006_2026.csv' WITH (FORMAT csv, HEADER true)

-- Check: should print 26311
SELECT COUNT(*) AS total_rows FROM raw_dengue_weekly;
