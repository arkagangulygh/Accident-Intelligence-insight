-- ============================================================
-- PROJECT: ROAD ACCIDENT ANALYSIS - ADDIS ABABA, ETHIOPIA
-- FILE: 03_Severity_Analysis.sql
-- DATABASE: SQLite
-- TABLE: accidents
--
-- PURPOSE:
-- Investigate accident severity and identify which categories
-- have the largest number of Slight, Serious and Fatal records.
--
-- IMPORTANT:
-- Accident_severity is the outcome being analysed.
-- Do not use Casualty_severity as a predictor in a model for
-- Accident_severity; it can cause target leakage.
-- ============================================================


-- Q1. Overall severity distribution.
SELECT
    Accident_severity,
    COUNT(*) AS total_accidents,
    ROUND(
        100.0 * COUNT(*) / (SELECT COUNT(*) FROM accidents),
        2
    ) AS percentage
FROM accidents
GROUP BY Accident_severity
ORDER BY total_accidents DESC;

-- INSIGHT:
-- Establishes the overall severity mix and shows whether one class
-- dominates the dataset.


-- Q2. For each weather condition, which severity is most common?
WITH WeatherSeverity AS (
    SELECT
        Weather_conditions,
        Accident_severity,
        COUNT(*) AS total_accidents
    FROM accidents
    GROUP BY Weather_conditions, Accident_severity
),
RankedSeverity AS (
    SELECT
        Weather_conditions,
        Accident_severity,
        total_accidents,
        ROW_NUMBER() OVER (
            PARTITION BY Weather_conditions
            ORDER BY total_accidents DESC, Accident_severity
        ) AS ranking
    FROM WeatherSeverity
)
SELECT
    Weather_conditions,
    Accident_severity AS most_common_severity,
    total_accidents
FROM RankedSeverity
WHERE ranking = 1
ORDER BY total_accidents DESC;

-- INSIGHT:
-- Returns the most frequent severity class for each weather condition.
-- The count is the number of records in that winning category.


-- Q3. For each road surface condition, which severity is most common?
WITH SurfaceSeverity AS (
    SELECT
        Road_surface_conditions,
        Accident_severity,
        COUNT(*) AS total_accidents
    FROM accidents
    GROUP BY Road_surface_conditions, Accident_severity
),
RankedSeverity AS (
    SELECT
        Road_surface_conditions,
        Accident_severity,
        total_accidents,
        ROW_NUMBER() OVER (
            PARTITION BY Road_surface_conditions
            ORDER BY total_accidents DESC, Accident_severity
        ) AS ranking
    FROM SurfaceSeverity
)
SELECT
    Road_surface_conditions,
    Accident_severity AS most_common_severity,
    total_accidents
FROM RankedSeverity
WHERE ranking = 1
ORDER BY total_accidents DESC;

-- INSIGHT: