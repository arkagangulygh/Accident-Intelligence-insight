-- Compare the busiest time periods within each day classification.
-- Use the output to identify recurring time/day patterns.


-- Q5. Which weather conditions have the most recorded accidents
-- for each severity category?
SELECT
    Weather_conditions,
    Accident_severity,
    COUNT(*) AS total_accidents
FROM accidents
GROUP BY Weather_conditions, Accident_severity
ORDER BY Weather_conditions, total_accidents DESC;

-- INSIGHT:
-- Compare severity counts within each weather category. Remember
-- that raw counts can be affected by how often each weather condition
-- occurs and by the number of records in each group.


-- Q6. How does accident severity vary across road surface conditions?
SELECT
    Road_surface_conditions,
    Accident_severity,
    COUNT(*) AS total_accidents
FROM accidents
GROUP BY Road_surface_conditions, Accident_severity
ORDER BY Road_surface_conditions, total_accidents DESC;

-- INSIGHT:
-- Shows the severity mix recorded under each road surface condition.


-- Q7. Which driving-experience groups have the most recorded accidents?
SELECT
    Driving_experience,
    Accident_severity,
    COUNT(*) AS total_accidents
FROM accidents
GROUP BY Driving_experience, Accident_severity
ORDER BY Driving_experience, total_accidents DESC;

-- INSIGHT:
-- Allows comparison of severity counts across experience groups.
-- It does not show the probability of an accident for a driver.


-- Q8. Which areas and causes appear most often together?
SELECT
    Area_accident_occured,
    Cause_of_accident,
    COUNT(*) AS total_accidents
FROM accidents
GROUP BY Area_accident_occured, Cause_of_accident
ORDER BY total_accidents DESC
LIMIT 15;

-- INSIGHT:
-- Finds the most frequent area-and-cause combinations in the records.
-- Interpret area labels according to the dataset's category definitions.


-- Q9. Which collision types are most common in each time period?
SELECT
    Time_Period,
    Type_of_collision,
    COUNT(*) AS total_accidents
FROM accidents
GROUP BY Time_Period, Type_of_collision
ORDER BY Time_Period, total_accidents DESC;

-- INSIGHT:
-- Compare the leading collision categories across time periods.


-- Q10. What proportion of accidents in each time period are in each severity class?
SELECT
    Time_Period,
    Accident_severity,
    COUNT(*) AS total_accidents,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (PARTITION BY Time_Period),
        2
    ) AS percentage_within_time_period
FROM accidents
GROUP BY Time_Period, Accident_severity
ORDER BY Time_Period, total_accidents DESC;

-- INSIGHT:
-- The percentage is calculated within each time period, making it
-- easier to compare severity composition rather than only raw counts.


-- Q11. What proportion of accidents under each weather condition
-- belong to each severity class?
SELECT
    Weather_conditions,
    Accident_severity,
    COUNT(*) AS total_accidents,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (PARTITION BY Weather_conditions),
        2
    ) AS percentage_within_weather
FROM accidents
GROUP BY Weather_conditions, Accident_severity
ORDER BY Weather_conditions, total_accidents DESC;

-- INSIGHT:
-- Compare the severity composition within each weather category.
-- This is more informative than comparing counts alone, but it is
-- still not a causal or exposure-adjusted risk estimate.
