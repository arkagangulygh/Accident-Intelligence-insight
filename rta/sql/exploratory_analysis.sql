-- ============================================================
-- PROJECT: ROAD ACCIDENT ANALYSIS - ADDIS ABABA, ETHIOPIA
-- FILE: 01_Data_Exploration.sql
-- DATABASE: SQLite
-- TABLE: accidents
--
-- PURPOSE:
-- Understand the cleaned dataset and identify the most common
-- accident categories before investigating relationships.
--
-- HOW TO USE:
-- Run one query at a time in VS Code (SQLite extension).
-- The comments below each query explain what to look for.
-- ============================================================


-- Q1. How many accident records are in the cleaned dataset?
SELECT
    COUNT(*) AS total_accidents
FROM accidents;

-- INSIGHT:
-- This is the number of records being analysed. Use this value
-- as the denominator when discussing the cleaned dataset.


-- Q2. What is the distribution of accident severity?
SELECT
    Accident_severity,
    COUNT(*) AS total_accidents,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM accidents), 2) AS percentage
FROM accidents
GROUP BY Accident_severity
ORDER BY total_accidents DESC;

-- INSIGHT:
-- The category with the largest count represents the most common
-- recorded accident outcome. Also check whether Fatal injury is
-- a relatively small class; class imbalance matters when interpreting
-- the dashboard and any future statistical analysis.


-- Q3. How are accidents distributed across day classifications?
SELECT
    day_classification,
    COUNT(*) AS total_accidents,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM accidents), 2) AS percentage
FROM accidents
GROUP BY day_classification
ORDER BY total_accidents DESC;

-- INSIGHT:
-- Compare the number and percentage of records across the day
-- classifications available in this cleaned dataset.


-- Q4. Which time period has the highest number of accidents?
SELECT
    Time_Period,
    COUNT(*) AS total_accidents,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM accidents), 2) AS percentage
FROM accidents
GROUP BY Time_Period
ORDER BY total_accidents DESC;

-- INSIGHT:
-- The first row is the time period with the most recorded accidents.
-- This describes accident frequency in the dataset, not the risk per
-- hour, because traffic volume/exposure data is not available.


-- Q5. Which weather conditions appear most frequently?
SELECT
    Weather_conditions,
    COUNT(*) AS total_accidents,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM accidents), 2) AS percentage
FROM accidents
GROUP BY Weather_conditions
ORDER BY total_accidents DESC;

-- INSIGHT:
-- Identify the most frequently recorded weather condition.
-- Do not conclude that a weather condition causes more accidents:
-- the dataset does not provide traffic volume under each condition.


-- Q6. Which road surface conditions appear most frequently?
SELECT
    Road_surface_conditions,
    COUNT(*) AS total_accidents,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM accidents), 2) AS percentage
FROM accidents
GROUP BY Road_surface_conditions
ORDER BY total_accidents DESC;

-- INSIGHT: