-- Kenya Food Prices Analysis: BigQuery queries
-- Table: kenya-food-prices-analysis.food_prices.market_prices

-- 1. Preview the first 10 rows
-- SELECT * returns every column. LIMIT 10 stops it after 10 rows, so the check is quick.
SELECT *
FROM `kenya-food-prices-analysis.food_prices.market_prices`
LIMIT 10;

-- 2. Count all rows
-- COUNT(*) counts every row. AS total_rows names the result column.
SELECT COUNT(*) AS total_rows
FROM `kenya-food-prices-analysis.food_prices.market_prices`;

-- 3. Average price per commodity (all units mixed, so the numbers are misleading)
-- GROUP BY puts all rows of one commodity together. AVG averages each group.
-- ROUND(..., 2) keeps 2 decimals. ORDER BY ... DESC sorts the highest first.
SELECT commodity, ROUND(AVG(price), 2) AS avg_price
FROM `kenya-food-prices-analysis.food_prices.market_prices`
GROUP BY commodity
ORDER BY avg_price DESC
LIMIT 10;

-- 4. See which price types, currencies and units exist
-- DISTINCT returns each unique combination once.
SELECT DISTINCT pricetype, currency, unit
FROM `kenya-food-prices-analysis.food_prices.market_prices`
ORDER BY pricetype, currency, unit;

-- 5. Average retail price per commodity and unit (fairer comparison)
-- WHERE keeps only retail rows before averaging.
-- Grouping by unit stops a 90 KG bag being averaged with a single KG.
-- If this returns no rows, check the spelling of pricetype with query 4.
SELECT commodity, unit, ROUND(AVG(price), 2) AS avg_price
FROM `kenya-food-prices-analysis.food_prices.market_prices`
WHERE pricetype = 'Retail'
GROUP BY commodity, unit
ORDER BY avg_price DESC
LIMIT 10;

-- 6. Average price per year (starting point for inflation analysis)
-- EXTRACT(YEAR FROM date) pulls the year out of the DATE column.
-- Pick one commodity and unit so the yearly numbers are comparable.
-- Replace 'Maize' and 'KG' with values you saw in query 4 and your data.
SELECT EXTRACT(YEAR FROM date) AS year, ROUND(AVG(price), 2) AS avg_price
FROM `kenya-food-prices-analysis.food_prices.market_prices`
WHERE commodity = 'Maize' AND unit = 'KG' AND pricetype = 'Retail'
GROUP BY year
ORDER BY year;
