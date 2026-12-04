
-- =========================================================
-- KENYA FOOD PRICES AND INFLATION ANALYSIS
-- SQL ANALYTICAL QUERIES
-- Database: kenya_food_prices_analysis
-- Table: food_prices
-- =========================================================

USE kenya_food_prices_analysis;


-- =========================================================
-- 1. OVERALL DATASET SUMMARY
-- =========================================================
-- Business question:
-- What is the overall coverage of the food prices dataset?

SELECT
    COUNT(*) AS total_observations,
    COUNT(DISTINCT market) AS total_markets,
    COUNT(DISTINCT commodity) AS total_commodities,
    MIN(date) AS earliest_observation,
    MAX(date) AS latest_observation
FROM food_prices;

-- =========================================================
-- 2. AVERAGE PRICE BY COMMODITY
-- =========================================================
-- Business question:
-- Which commodities have the highest average recorded prices?

SELECT
    commodity,
    unit,
    currency,
    COUNT(*) AS total_observations,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price
FROM food_prices
WHERE price IS NOT NULL
GROUP BY
    commodity,
    unit,
    currency
ORDER BY average_price DESC;

-- =========================================================
-- 3. HIGHEST RECORDED PRICES BY COMMODITY
-- =========================================================
-- Business question:
-- Which commodities have the highest individual recorded prices?

SELECT
    commodity,
    unit,
    currency,
    MAX(price) AS highest_recorded_price,
    COUNT(*) AS total_observations
FROM food_prices
WHERE price IS NOT NULL
GROUP BY
    commodity,
    unit,
    currency
ORDER BY highest_recorded_price DESC
LIMIT 10;


-- =========================================================
-- 4. AVERAGE FOOD PRICES ACROSS MARKETS
-- =========================================================
-- Business question:
-- How do average recorded food prices differ across markets?

SELECT
    market,
    admin1,
    currency,
    COUNT(*) AS total_observations,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
WHERE price IS NOT NULL
GROUP BY
    market,
    admin1,
    currency
ORDER BY average_price DESC
LIMIT 10;

-
-- =========================================================
-- 5. ANNUAL FOOD PRICE TRENDS BY COMMODITY
-- =========================================================
-- Business question:
-- How have food prices changed annually for individual
-- commodities, using consistent units and price types?

SELECT
    year,
    commodity,
    unit,
    pricetype,
    COUNT(*) AS total_observations,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
WHERE price IS NOT NULL
  AND year BETWEEN 2015 AND 2026
GROUP BY
    year,
    commodity,
    unit,
    pricetype
ORDER BY
    commodity,
    unit,
    pricetype,
    year;


-- =========================================================
-- 6. RETAIL VS WHOLESALE PRICE COMPARISON
-- =========================================================
-- Business question:
-- How do average recorded retail and wholesale prices compare?

SELECT
    pricetype,
    COUNT(*) AS total_observations,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price
FROM food_prices
WHERE price IS NOT NULL
GROUP BY pricetype
ORDER BY average_price DESC;




-- =========================================================

