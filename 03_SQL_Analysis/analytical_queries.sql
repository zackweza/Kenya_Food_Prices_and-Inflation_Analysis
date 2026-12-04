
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
