
-- =====================================================
-- KENYA FOOD PRICES AND INFLATION ANALYSIS
-- DATABASE SETUP
-- =====================================================

-- 1. Create the project database
CREATE DATABASE IF NOT EXISTS kenya_food_prices_analysis;

-- 2. Select the project database
USE kenya_food_prices_analysis;

-- 3. Create the main food prices table
CREATE TABLE IF NOT EXISTS food_prices (
    date DATE,
    admin1 VARCHAR(60),
    admin2 VARCHAR(60),
    market VARCHAR(100),
    market_id INT,
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    category VARCHAR(60),
    commodity VARCHAR(100),
    commodity_id INT,
    unit VARCHAR(30),
    priceflag VARCHAR(30),
    pricetype VARCHAR(20),
    currency VARCHAR(10),
    price DECIMAL(14,4),
    usdprice DECIMAL(14,4),
    year SMALLINT,
    location_imputed VARCHAR(5)
);

-- 4. Verify database selection
SELECT DATABASE();

-- 5. Display available tables
SHOW TABLES;

-- 6. Inspect the food prices table structure
DESCRIBE food_prices;
