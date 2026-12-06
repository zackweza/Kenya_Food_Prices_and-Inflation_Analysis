# Schema: market_prices

Full table address: `kenya-food-prices-analysis.food_prices.market_prices`

Source file: `wfp_food_prices_ken.csv` (WFP Kenya food prices)

Schema was generated with Auto detect. Types below were read from the BigQuery Schema tab.

| Column | Type | Notes |
|---|---|---|
| date | DATE | Observation date |
| admin1 | STRING | Region (first-level area) |
| admin2 | STRING | District (second-level area) |
| market | STRING | Market name |
| market_id | INTEGER | Market identifier |
| latitude | FLOAT | Market location |
| longitude | FLOAT | Market location |
| category | STRING | Food group |
| commodity | STRING | Food item |
| commodity_id | INTEGER | Commodity identifier |
| unit | STRING | Unit the price refers to (KG, bag, litre and so on) |
| priceflag | STRING | Flag for how the price was recorded |
| pricetype | STRING | Retail or wholesale |
| currency | STRING | Currency of the price |
| price | numeric | Price in local currency (used by AVG in queries, so it is numeric) |
| usdprice | numeric | Price in USD (check this on the Schema tab; I did not see it in the screenshot) |

## Things to remember

- Always group by `unit` as well as `commodity`. Prices for different units are not comparable.
- Filter on `pricetype` before averaging so retail and wholesale are not mixed.
