# BigQuery Deployment Documentation

## Overview

The cleaned WFP Kenya food prices data is stored in Google BigQuery (sandbox, no billing) so it can be queried with SQL and used by the Streamlit app.

## Resources created

| Item | Value |
|---|---|
| Project name | Kenya Food Prices Analysis |
| Project ID | kenya-food-prices-analysis |
| Dataset | food_prices |
| Data location | US (multiple regions in United States) |
| Table | market_prices |
| Source file | wfp_food_prices_ken.csv |

## Steps taken

1. Opened Google Cloud Console and selected the project `kenya-food-prices-analysis`.
2. In BigQuery Studio, opened the Explorer panel and created the dataset `food_prices`.
3. Created a table with **Create table from: Upload**, file format CSV.
4. Set the table name to `market_prices` and ticked **Auto detect** for the schema.
5. In Advanced options, set **Header rows to skip** to 1 and **Number of errors allowed** to 10.
6. Created the table and checked the Schema tab (date was detected as DATE, ids as INTEGER, coordinates as FLOAT).
7. Ran a test query that averaged price by commodity. It completed and returned 10 rows.

## Findings during setup

- Average prices were very high because different units (KG, bags) were mixed. Queries must group by `unit` and filter on `pricetype`.
- BigQuery cannot load Excel files. The data must be a CSV.

## Limits of the sandbox

- Tables expire after 60 days without billing. Keep the source CSV and the SQL in `queries.sql` so the table can be rebuilt.

## Connecting the Streamlit app

Add to `requirements.txt`:

```
google-cloud-bigquery
db-dtypes
pandas
```

Example code for `app.py`:

```python
from google.cloud import bigquery

client = bigquery.Client(project="kenya-food-prices-analysis")

query = """
SELECT commodity, unit, ROUND(AVG(price), 2) AS avg_price
FROM `kenya-food-prices-analysis.food_prices.market_prices`
WHERE pricetype = 'Retail'
GROUP BY commodity, unit
ORDER BY avg_price DESC
LIMIT 10
"""

df = client.query(query).to_dataframe()
```

How it works: `bigquery.Client` opens a connection to your project. `client.query(query)` sends the SQL to BigQuery. `.to_dataframe()` turns the result into a pandas table that Streamlit can show.

Authentication: on your computer, install the Google Cloud CLI and run `gcloud auth application-default login` once. The client then uses your Google login.
