CREATE DATABASE global_homicide_analysis;
USE global_homicide_analysis;
USE global_homicide_analysis;

SELECT COUNT(*) AS total_records
FROM annual_homicide_data;
DESCRIBE annual_homicide_data;
ALTER TABLE annual_homicide_data
CHANGE COLUMN `ï»¿iso3` iso3 TEXT;
DESCRIBE annual_homicide_data;
SELECT *
FROM annual_homicide_data
LIMIT 10;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT country) AS total_countries,
    MIN(year) AS first_year,
    MAX(year) AS last_year,
    COUNT(homicide_rate) AS available_homicide_rates
FROM annual_homicide_data;
SELECT
    country,
    COUNT(*) AS total_years
FROM annual_homicide_data
GROUP BY country
ORDER BY total_years DESC
LIMIT 10;
SELECT
    country,
    ROUND(AVG(homicide_rate), 2) AS avg_homicide_rate
FROM annual_homicide_data
GROUP BY country
ORDER BY avg_homicide_rate DESC
LIMIT 10;
SELECT
    year,
    ROUND(AVG(homicide_rate), 2) AS avg_homicide_rate
FROM annual_homicide_data
GROUP BY year
ORDER BY year;
SELECT
    region,
    COUNT(*) AS total_records,
    ROUND(AVG(homicide_rate), 2) AS avg_homicide_rate
FROM annual_homicide_data
GROUP BY region
ORDER BY avg_homicide_rate DESC;
SELECT
    income_group,
    COUNT(*) AS total_records,
    ROUND(AVG(homicide_rate), 2) AS avg_homicide_rate
FROM annual_homicide_data
GROUP BY income_group
ORDER BY avg_homicide_rate DESC;
SELECT
    COUNT(firearm_homicide_rate) AS available_firearm_rates,
    COUNT(firearm_homicides) AS available_firearm_counts,
    COUNT(firearm_share_of_homicides_pct) AS available_firearm_shares
FROM annual_homicide_data;
SELECT
    firearm_homicide_rate,
    firearm_homicides,
    firearm_share_of_homicides_pct
FROM annual_homicide_data
WHERE firearm_homicide_rate IS NOT NULL
LIMIT 10;
SELECT
    COUNT(NULLIF(TRIM(firearm_homicide_rate), '')) AS firearm_rates,
    COUNT(NULLIF(TRIM(firearm_homicides), '')) AS firearm_counts,
    COUNT(NULLIF(TRIM(firearm_share_of_homicides_pct), '')) AS firearm_shares
FROM annual_homicide_data;
SELECT
    ROUND(
        AVG(CAST(NULLIF(TRIM(firearm_homicide_rate), '') AS DECIMAL(10,3))),
        2
    ) AS avg_firearm_homicide_rate
FROM annual_homicide_data;
SELECT
    COUNT(*) AS total_records,
    SUM(country IS NULL OR TRIM(country) = '') AS missing_country,
    SUM(homicide_rate IS NULL) AS missing_homicide_rate,
    SUM(year IS NULL) AS missing_year,
    SUM(population IS NULL) AS missing_population
FROM annual_homicide_data;
SELECT
    ROUND(
        SUM(homicide_rate * population) / SUM(population),
        2
    ) AS population_weighted_homicide_rate
FROM annual_homicide_data
WHERE population > 0;
SELECT
    country,
    year,
    homicide_rate
FROM annual_homicide_data
ORDER BY homicide_rate DESC
LIMIT 10;
SELECT
    year,
    SUM(homicides) AS total_homicides
FROM annual_homicide_data
GROUP BY year
ORDER BY year;
SELECT
    country,
    SUM(homicides) AS total_homicides
FROM annual_homicide_data
GROUP BY country
ORDER BY total_homicides DESC
LIMIT 10;
SELECT
    income_group,
    ROUND(AVG(gdp_per_capita_usd), 2) AS avg_gdp_per_capita,
    ROUND(AVG(homicide_rate), 2) AS avg_homicide_rate
FROM annual_homicide_data
WHERE gdp_per_capita_usd > 0
GROUP BY income_group
ORDER BY avg_gdp_per_capita DESC;
SELECT
    country,
    year,
    COUNT(*) AS duplicate_count
FROM annual_homicide_data
GROUP BY country, year
HAVING COUNT(*) > 1;