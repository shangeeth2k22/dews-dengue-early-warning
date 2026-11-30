-- Q1
SELECT * FROM raw_dengue_weekly LIMIT 10;

-- Q2
SELECT * FROM raw_dengue_weekly
WHERE district = 'Colombo' AND year = 2017
ORDER BY week;

-- Q3
SELECT COUNT(DISTINCT district) FROM raw_dengue_weekly;

-- Q4
SELECT year, SUM(cases) AS total_cases
FROM raw_dengue_weekly
GROUP BY year
ORDER BY year;

-- Q5
SELECT district, SUM(cases) AS total_cases
FROM raw_dengue_weekly
WHERE year = 2017
GROUP BY district
ORDER BY total_cases DESC
LIMIT 5;

-- Q6
SELECT COUNT(*) FROM raw_dengue_weekly
WHERE district = 'Colombo' AND cases > 1000;
