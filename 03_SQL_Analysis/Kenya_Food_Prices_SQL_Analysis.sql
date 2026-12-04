/*
================================================================
PROJECT: KENYA FOOD PRICES AND INFLATION ANALYSIS
TOOL: MySQL
FILE: Kenya_Food_Prices_SQL_Analysis.sql

PURPOSE:
To analyse historical food prices across Kenyan markets,
commodities, counties and time periods.

ORIGINAL DATA:
WFP Food Prices Kenya.csv
IMPORTANT: Original source file must remain untouched.

================================================================
*/



CREATE DATABASE IF NOT EXISTS kenya_food_prices_analysis;
USE kenya_food_prices_analysis;

CREATE TABLE IF NOT EXISTS food_prices (
    date              DATE,
    admin1            VARCHAR(60),
    admin2            VARCHAR(60),
    market            VARCHAR(100),
    market_id         INT,
    latitude          DECIMAL(9,6),
    longitude         DECIMAL(9,6),
    category          VARCHAR(60),
    commodity         VARCHAR(100),
    commodity_id      INT,
    unit              VARCHAR(30),
    priceflag         VARCHAR(30),
    pricetype         VARCHAR(20),
    currency          VARCHAR(10),
    price             DECIMAL(14,4),
    usdprice          DECIMAL(14,4),
    year              SMALLINT,
    location_imputed  VARCHAR(5)
);

/*
=========================================================
KENYA FOOD PRICES AND INFLATION ANALYSIS
MASTER SQL ANALYSIS SCRIPT
Database: MySQL
=========================================================

SECTIONS:
01. Database setup
02. Data import and table preparation
03. Dataset inspection
04. Data quality assessment
05. Market analysis
06. Commodity analysis
07. Price analysis
08. Time-series analysis
09. Commodity price comparison
10. Market price comparison
11. Regional analysis
12. Retail vs wholesale analysis
13. Seasonal analysis
14. Commodity price growth
15. Final analytical summary

=========================================================
*/


-- 01. DATABASE SETUP

CREATE DATABASE IF NOT EXISTS
kenya_food_prices_analysis;

USE kenya_food_prices_analysis;


-- 02. TABLE INSPECTION

SHOW TABLES;

-- The food_prices table has been created
-- and populated using the clean CSV dataset.


-- 03. DATASET INSPECTION

SELECT COUNT(*) AS total_observations
FROM food_prices;

SELECT COUNT(DISTINCT market) AS total_markets
FROM food_prices;

SELECT COUNT(DISTINCT commodity) AS total_commodities
FROM food_prices;

SELECT MIN(date) AS first_observation,
       MAX(date) AS last_observation
FROM food_prices;


-- 04. DATA QUALITY

SELECT
    COUNT(*) AS total_rows,
    SUM(date IS NULL) AS missing_dates,
    SUM(market IS NULL) AS missing_markets,
    SUM(commodity IS NULL) AS missing_commodities,
    SUM(price IS NULL) AS missing_prices
FROM food_prices;

SELECT *
FROM food_prices
WHERE price <= 0;


-- 05. MARKET ANALYSIS

SELECT
    market,
    COUNT(*) AS observations
FROM food_prices
GROUP BY market
ORDER BY observations DESC;


-- 06. COMMODITY ANALYSIS

SELECT
    commodity,
    COUNT(*) AS observations
FROM food_prices
GROUP BY commodity
ORDER BY observations DESC;


-- 07. PRICE ANALYSIS

SELECT
    commodity,
    unit,
    pricetype,
    COUNT(*) AS observations,
    ROUND(AVG(price), 2) AS average_price,
    ROUND(MIN(price), 2) AS minimum_price,
    ROUND(MAX(price), 2) AS maximum_price
FROM food_prices
GROUP BY commodity, unit, pricetype
ORDER BY average_price DESC;


-- 08. TIME-SERIES ANALYSIS

SELECT
    YEAR(date) AS analysis_year,
    MONTH(date) AS analysis_month,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
GROUP BY YEAR(date), MONTH(date)
ORDER BY analysis_year, analysis_month;


-- 09. COMMODITY PRICE COMPARISON

SELECT
    commodity,
    unit,
    pricetype,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
GROUP BY commodity, unit, pricetype
ORDER BY average_price DESC;


-- 10. MARKET PRICE COMPARISON

SELECT
    market,
    commodity,
    unit,
    pricetype,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
GROUP BY market, commodity, unit, pricetype
ORDER BY commodity, average_price DESC;


-- 11. REGIONAL ANALYSIS

SELECT
    admin1,
    commodity,
    unit,
    pricetype,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
GROUP BY admin1, commodity, unit, pricetype
ORDER BY admin1, average_price DESC;

-- Inspect available price types

SELECT
    DISTINCT pricetype
FROM food_prices
ORDER BY pricetype;


-- 12. RETAIL VS WHOLESALE

SELECT
    commodity,
    unit,
    pricetype,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
GROUP BY commodity, unit, pricetype
ORDER BY commodity, pricetype;


-- 13. SEASONAL ANALYSIS

SELECT
    MONTH(date) AS month_number,
    MONTHNAME(date) AS month_name,
    commodity,
    unit,
    pricetype,
    ROUND(AVG(price), 2) AS average_price
FROM food_prices
GROUP BY
    MONTH(date),
    MONTHNAME(date),
    commodity,
    unit,
    pricetype
ORDER BY month_number, commodity;



-- 14. COMMODITY PRICE GROWTH
-- Compare first and last available annual average prices
-- for each commodity, unit and price type.

WITH annual_prices AS (
    SELECT
        commodity,
        unit,
        pricetype,
        YEAR(date) AS price_year,
        AVG(price) AS annual_average_price
    FROM food_prices
    WHERE date IS NOT NULL
      AND price IS NOT NULL
      AND price > 0
    GROUP BY
        commodity,
        unit,
        pricetype,
        YEAR(date)
),

ranked_prices AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY commodity, unit, pricetype
            ORDER BY price_year ASC
        ) AS first_rank,

        ROW_NUMBER() OVER (
            PARTITION BY commodity, unit, pricetype
            ORDER BY price_year DESC
        ) AS last_rank
    FROM annual_prices
),

price_comparison AS (
    SELECT
        commodity,
        unit,
        pricetype,

        MAX(
            CASE WHEN first_rank = 1
            THEN price_year END
        ) AS first_year,

        MAX(
            CASE WHEN first_rank = 1
            THEN annual_average_price END
        ) AS first_average_price,

        MAX(
            CASE WHEN last_rank = 1
            THEN price_year END
        ) AS last_year,

        MAX(
            CASE WHEN last_rank = 1
            THEN annual_average_price END
        ) AS last_average_price

    FROM ranked_prices
    GROUP BY commodity, unit, pricetype
)

SELECT
    commodity,
    unit,
    pricetype,
    first_year,
    ROUND(first_average_price, 2) AS first_average_price,
    last_year,
    ROUND(last_average_price, 2) AS last_average_price,

    ROUND(
        (
            (last_average_price - first_average_price)
            / NULLIF(first_average_price, 0)
        ) * 100,
        2
    ) AS percentage_price_change

FROM price_comparison
ORDER BY percentage_price_change DESC;



-- 15. FINAL SUMMARY

SELECT
    COUNT(*) AS total_observations,
    COUNT(DISTINCT market) AS total_markets,
    COUNT(DISTINCT commodity) AS total_commodities,
    ROUND(AVG(price), 2) AS overall_average_price
FROM food_prices;


/*
=========================================================
END OF MASTER SQL ANALYSIS
=========================================================
*/


