USE kenya_food_prices_analysis;

-- 1. Verify total observations
SELECT COUNT(*) AS total_observations
FROM food_prices;


-- 2. Verify markets and commodities
SELECT
    COUNT(DISTINCT market) AS total_markets,
    COUNT(DISTINCT commodity) AS total_commodities
FROM food_prices;


-- 3. Check missing values
SELECT
    COUNT(*) AS total_records,
    SUM(date IS NULL) AS missing_dates,
    SUM(market IS NULL) AS missing_markets,
    SUM(commodity IS NULL) AS missing_commodities,
    SUM(unit IS NULL) AS missing_units,
    SUM(price IS NULL) AS missing_prices,
    SUM(currency IS NULL) AS missing_currencies
FROM food_prices;


-- 4. Check invalid prices
SELECT
    COUNT(*) AS total_records,
    SUM(price <= 0) AS invalid_prices,
    SUM(price < 0) AS negative_prices,
    SUM(price = 0) AS zero_prices
FROM food_prices;


-- 5. Check complete duplicate records
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT CONCAT_WS('|',
        date, admin1, admin2, market, market_id,
        latitude, longitude, category, commodity,
        commodity_id, unit, priceflag, pricetype,
        currency, price, usdprice, year, location_imputed
    )) AS unique_records
FROM food_prices;


-- 6. Check date consistency
SELECT
    MIN(date) AS earliest_date,
    MAX(date) AS latest_date,
    SUM(date IS NULL) AS missing_dates,
    SUM(YEAR(date) <> year) AS year_mismatches
FROM food_prices;


-- 7. Examine retail and wholesale distribution
SELECT
    pricetype,
    COUNT(*) AS total_records
FROM food_prices
GROUP BY pricetype
ORDER BY total_records DESC;


-- 8. Check currency consistency
SELECT
    currency,
    COUNT(*) AS total_records
FROM food_prices
GROUP BY currency
ORDER BY total_records DESC;