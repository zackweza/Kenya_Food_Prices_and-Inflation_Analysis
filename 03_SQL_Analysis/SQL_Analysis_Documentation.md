# Kenya Food Prices and Inflation Analysis
# SQL Analysis Documentation

## 1. Introduction

The SQL analysis component of the Kenya Food Prices and Inflation Analysis project focuses on organising, validating and analysing historical food price data collected from the World Food Programme (WFP).

MySQL is used as the database management system to store, manage and query the dataset. Visual Studio Code (VS Code) is used as the development environment for writing, organising and maintaining SQL scripts.

The analysis examines food price patterns across commodities, markets, counties and different time periods in Kenya.

## 2. Objectives of SQL Analysis

The main objectives are:

- Establish a structured database for the Kenya food prices dataset.
- Validate the integrity and quality of the imported data.
- Examine the distribution of observations across markets and commodities.
- Analyse food price differences across commodities and geographical locations.
- Investigate historical price movements over time.
- Generate reliable query results to support further analysis and visualisation.
- Develop reproducible SQL scripts for future analytical work.

## 3. Database Information

| Component | Description |
|---|---|
| Database management system | MySQL |
| Development environment | Visual Studio Code |
| Database name | kenya_food_prices_analysis |
| Main analysis table | food_prices |
| Data source | World Food Programme (WFP) |
| Primary currency | Kenyan Shillings (KES) |
| Main analysis period | 2015–2026 |

The original WFP source dataset is preserved without modification. Database operations use the appropriate working dataset.

## 4. SQL Project File Structure

The SQL analysis folder contains three main SQL scripts and this documentation file.

### 4.1 database_setup.sql

This file is responsible for establishing and preparing the project database.

Its purpose includes:

- Creating the project database.
- Selecting the database for subsequent operations.
- Preparing the database environment.
- Supporting the creation or preparation of the analytical data table.

### 4.2 data_validation.sql

This file focuses on examining the quality and consistency of the imported dataset.

The validation process addresses:

- Missing values.
- Duplicate records.
- Invalid or non-positive prices.
- Data completeness.
- Consistency of important analytical fields.

The objective is to identify potential data quality issues before interpreting analytical results.

### 4.3 analytical_queries.sql

This file contains SQL queries designed to answer the project's analytical and business questions.

The analysis covers:

- Dataset size and geographical coverage.
- Commodity representation.
- Market observations.
- Descriptive food price statistics.
- Annual and monthly price trends.
- Commodity price comparisons.
- Market and county price comparisons.
- Retail and wholesale price analysis.
- Seasonal price patterns.
- Percentage price changes over time.

## 5. Business Questions

The SQL analysis is designed to answer the following questions:

1. How many food price observations are contained in the database?
2. How many markets and commodities are represented?
3. What is the geographical coverage of the dataset?
4. Are there missing, duplicated or invalid records?
5. Which markets contribute the highest number of observations?
6. Which commodities have the highest representation?
7. How do recorded prices vary across commodities?
8. How have food prices changed over time?
9. How do prices differ across Kenyan markets and counties?
10. How do retail and wholesale prices compare?
11. How do food prices vary across different months?
12. Which commodities have recorded the largest percentage price changes?

## 6. SQL Techniques Applied

The project uses MySQL analytical techniques, including:

| SQL technique | Application |
|---|---|
| SELECT | Retrieving data |
| WHERE | Filtering records |
| GROUP BY | Aggregating observations |
| ORDER BY | Ranking and sorting results |
| COUNT() | Counting records and distinct values |
| AVG() | Calculating average prices |
| MIN() and MAX() | Identifying minimum and maximum values |
| DISTINCT | Identifying unique values |
| Common Table Expressions | Organising complex analytical queries |
| Window functions | Supporting time-based comparisons |

## 7. Data Integrity and Analytical Considerations

Several considerations guide the interpretation of the results:

- The original source CSV must remain unchanged.
- Comparisons between food prices should use consistent commodities, measurement units and price types.
- Prices recorded in different units should not be compared directly without appropriate standardisation.
- Historical food prices should not automatically be interpreted as official inflation measurements.
- Direct inflation comparisons require official Consumer Price Index (CPI) data.
- Actual household affordability requires additional household income, expenditure or consumption information.

## 8. Relationship with Other Project Components

SQL forms part of the broader analytical workflow.

Its outputs support the other technologies used in the project:

- **Excel:** Supports analytical calculations and structured summaries.
- **Python:** Supports statistical analysis, data processing and reproducible analytical workflows.
- **BigQuery:** Extends database querying and cloud-based data analysis.
- **Tableau:** Uses analytical results to support interactive visualisations.
- **Streamlit:** Can provide an interactive Python-based data exploration application.

## 9. Expected SQL Deliverables

The SQL stage is designed to produce:

- A structured MySQL database.
- Validated analytical data.
- Reusable SQL scripts.
- Business-question-driven query results.
- Documented analytical findings.
- A reproducible SQL analysis workflow.

## 10. Limitations

The WFP dataset provides historical market food price observations. It does not independently measure the official national inflation rate or household food affordability.

Price differences may also reflect variations in commodity units, price types, market coverage and observation periods.

These limitations must be considered when interpreting the findings and preparing recommendations.

## 11. Conclusion

The SQL analysis establishes a structured approach to managing and examining Kenya's historical food price data.

Through database preparation, data validation and analytical querying, the project develops a foundation for understanding commodity price patterns, geographical differences and historical market movements.

The results contribute to the wider Kenya Food Prices and Inflation Analysis project and support subsequent analysis using Python, BigQuery and Tableau.

---

**Project:** Kenya Food Prices and Inflation Analysis

**Data Source:** World Food Programme (WFP)

**Database:** MySQL

**Development Environment:** Visual Studio Code# Kenya Food Prices and Inflation Analysis
# SQL Analysis Documentation

## 1. Introduction

The SQL analysis component of the Kenya Food Prices and Inflation Analysis project focuses on organising, validating and analysing historical food price data collected from the World Food Programme (WFP).

MySQL is used as the database management system to store, manage and query the dataset. Visual Studio Code (VS Code) is used as the development environment for writing, organising and maintaining SQL scripts.

The analysis examines food price patterns across commodities, markets, counties and different time periods in Kenya.

## 2. Objectives of SQL Analysis

The main objectives are:

- Establish a structured database for the Kenya food prices dataset.
- Validate the integrity and quality of the imported data.
- Examine the distribution of observations across markets and commodities.
- Analyse food price differences across commodities and geographical locations.
- Investigate historical price movements over time.
- Generate reliable query results to support further analysis and visualisation.
- Develop reproducible SQL scripts for future analytical work.

## 3. Database Information

| Component | Description |
|---|---|
| Database management system | MySQL |
| Development environment | Visual Studio Code |
| Database name | kenya_food_prices_analysis |
| Main analysis table | food_prices |
| Data source | World Food Programme (WFP) |
| Primary currency | Kenyan Shillings (KES) |
| Main analysis period | 2015–2026 |

The original WFP source dataset is preserved without modification. Database operations use the appropriate working dataset.

## 4. SQL Project File Structure

The SQL analysis folder contains three main SQL scripts and this documentation file.

### 4.1 database_setup.sql

This file is responsible for establishing and preparing the project database.

Its purpose includes:

- Creating the project database.
- Selecting the database for subsequent operations.
- Preparing the database environment.
- Supporting the creation or preparation of the analytical data table.

### 4.2 data_validation.sql

This file focuses on examining the quality and consistency of the imported dataset.

The validation process addresses:

- Missing values.
- Duplicate records.
- Invalid or non-positive prices.
- Data completeness.
- Consistency of important analytical fields.

The objective is to identify potential data quality issues before interpreting analytical results.

### 4.3 analytical_queries.sql

This file contains SQL queries designed to answer the project's analytical and business questions.

The analysis covers:

- Dataset size and geographical coverage.
- Commodity representation.
- Market observations.
- Descriptive food price statistics.
- Annual and monthly price trends.
- Commodity price comparisons.
- Market and county price comparisons.
- Retail and wholesale price analysis.
- Seasonal price patterns.
- Percentage price changes over time.

## 5. Business Questions

The SQL analysis is designed to answer the following questions:

1. How many food price observations are contained in the database?
2. How many markets and commodities are represented?
3. What is the geographical coverage of the dataset?
4. Are there missing, duplicated or invalid records?
5. Which markets contribute the highest number of observations?
6. Which commodities have the highest representation?
7. How do recorded prices vary across commodities?
8. How have food prices changed over time?
9. How do prices differ across Kenyan markets and counties?
10. How do retail and wholesale prices compare?
11. How do food prices vary across different months?
12. Which commodities have recorded the largest percentage price changes?

## 6. SQL Techniques Applied

The project uses MySQL analytical techniques, including:

| SQL technique | Application |
|---|---|
| SELECT | Retrieving data |
| WHERE | Filtering records |
| GROUP BY | Aggregating observations |
| ORDER BY | Ranking and sorting results |
| COUNT() | Counting records and distinct values |
| AVG() | Calculating average prices |
| MIN() and MAX() | Identifying minimum and maximum values |
| DISTINCT | Identifying unique values |
| Common Table Expressions | Organising complex analytical queries |
| Window functions | Supporting time-based comparisons |

## 7. Data Integrity and Analytical Considerations

Several considerations guide the interpretation of the results:

- The original source CSV must remain unchanged.
- Comparisons between food prices should use consistent commodities, measurement units and price types.
- Prices recorded in different units should not be compared directly without appropriate standardisation.
- Historical food prices should not automatically be interpreted as official inflation measurements.
- Direct inflation comparisons require official Consumer Price Index (CPI) data.
- Actual household affordability requires additional household income, expenditure or consumption information.

## 8. Relationship with Other Project Components

SQL forms part of the broader analytical workflow.

Its outputs support the other technologies used in the project:

- **Excel:** Supports analytical calculations and structured summaries.
- **Python:** Supports statistical analysis, data processing and reproducible analytical workflows.
- **BigQuery:** Extends database querying and cloud-based data analysis.
- **Tableau:** Uses analytical results to support interactive visualisations.
- **Streamlit:** Can provide an interactive Python-based data exploration application.

## 9. Expected SQL Deliverables

The SQL stage is designed to produce:

- A structured MySQL database.
- Validated analytical data.
- Reusable SQL scripts.
- Business-question-driven query results.
- Documented analytical findings.
- A reproducible SQL analysis workflow.

## 10. Limitations

The WFP dataset provides historical market food price observations. It does not independently measure the official national inflation rate or household food affordability.

Price differences may also reflect variations in commodity units, price types, market coverage and observation periods.

These limitations must be considered when interpreting the findings and preparing recommendations.

## 11. Conclusion
## Database Import and Initial Validation

After importing the clean Kenya food prices dataset into the MySQL database, initial validation queries were executed to confirm successful data loading and verify the dataset structure.

### Initial Validation Results

| Validation Metric | Result |
|---|---:|
| Total observations | 29,298 |
| Total unique markets | 227 |
| Total unique commodities | 51 |

### Validation Outcome

The imported dataset contains 29,298 observations, covering 227 distinct markets and 51 distinct commodities.

These results match the expected dataset metrics and provide initial evidence that the data was successfully imported into the `food_prices` table.

Further data quality checks will examine missing values, invalid prices, duplicate records, and date consistency.

### Missing Value Assessment

A missing-value assessment was conducted on six important dataset columns using SQL aggregate functions.

**Results**

| Column | Missing Values |
|---|---:|
| Date | 0 |
| Market | 0 |
| Commodity | 0 |
| Unit | 0 |
| Price | 0 |
| Currency | 0 |

**Interpretation**

The assessment identified no missing values across the six selected columns in all 29,298 records.

This indicates that the essential fields required for the planned market, commodity, date and price analyses are populated.

**Conclusion**

No missing values were detected in the selected fields. Further validation is required to assess invalid prices, duplicate records and other potential data-quality issues.

### Price Validity Assessment

A price validity assessment was conducted to identify zero, negative and otherwise non-positive prices.

**Results**

| Validation Metric | Result |
|---|---:|
| Total records | 29,298 |
| Non-positive prices | 0 |
| Negative prices | 0 |
| Zero prices | 0 |

**Interpretation**

The assessment found no zero or negative prices across the 29,298 observations. All recorded prices are positive.

**Conclusion**

No non-positive prices were identified during this validation check. This supports the suitability of the price field for subsequent descriptive and comparative analysis.

### Duplicate Record Assessment

A duplicate record assessment was performed by comparing the total number of observations with the number of distinct records across all dataset columns.

**Results**

| Validation Metric | Result |
|---|---:|
| Total records | 29,298 |
| Unique records | 29,298 |
| Complete duplicate records | 0 |

**Interpretation**

The total number of records matches the number of unique records. This indicates that no complete duplicate rows were detected.

**Conclusion**

No complete duplicate records were identified during this assessment. The dataset retains all 29,298 distinct observations.

### Date Consistency Assessment

A date consistency assessment was conducted to examine the observation period, identify missing dates and verify consistency between the `date` and `year` columns.

**Results**

| Validation Metric | Result |
|---|---|
| Earliest observation date | 2006-01-15 |
| Latest observation date | 2026-10-15 |
| Missing dates | 0 |
| Year mismatches | 0 |

**Interpretation**

The dataset contains observations spanning January 2006 to October 2026. No missing dates or inconsistencies between the observation dates and their corresponding year values were identified.

**Conclusion**

The date and year fields passed the consistency checks, supporting their use in subsequent time-series analysis.

**Interpretation**

Retail observations account for approximately 67.91% of the dataset, while wholesale observations represent approximately 32.09%.

This indicates that retail prices form the larger share of the collected observations.

**Conclusion**

The dataset contains both retail and wholesale price observations, providing an opportunity to examine differences in food prices across the two market categories.

### Currency Consistency Assessment

A currency consistency assessment was conducted to identify the currencies represented in the dataset.

**Results**

| Currency | Number of Records |
|---|---:|
| Kenyan Shillings (KES) | 29,298 |

**Interpretation**

All 29,298 observations are recorded in Kenyan Shillings (KES), indicating consistent currency representation across the dataset.

**Conclusion**

No currency variations were identified in the `currency` column. The price field can therefore be interpreted consistently in Kenyan Shillings.

## 8\. SQL Analytical Findings

### 8.1 Overall Dataset Summary

The initial SQL summary query was used to establish the overall coverage of the food prices dataset.

**Results:**

| Metric | Result |
| --- | ---: |
| Total observations | 29,298 |
| Total markets | 227 |
| Total commodities | 51 |
| Earliest observation | 2006-01-15 |
| Latest observation | 2026-10-15 |

**Interpretation:**

The dataset contains 29,298 food-price observations collected across 227 markets and covering 51 commodities. The historical records span January 2006 to October 2026, providing a broad foundation for examining food price patterns over time.

Although the complete dataset covers this historical period, the selected analysis period for the main dashboard is 2015–2026.

### 8.2 Average Price Analysis by Commodity

**Business question:** Which food commodities have the highest average recorded prices?

The SQL query calculated the number of observations, average price, minimum price, and maximum price for each commodity, grouped by commodity, unit of measurement, and currency.

The first five results were:

| Commodity | Unit | Observations | Average price (KES) |
| --- | --- | ---: | ---: |
| Yellow beans | 90 kg | 382 | 10,753.01 |
| Dolichos beans | 90 kg | 253 | 10,186.28 |
| Mung beans | 90 kg | 56 | 9,872.07 |
| Rosecoco beans | 90 kg | 2,702 | 9,301.23 |
| Cowpeas | 90 kg | 257 | 8,555.87 |

**Key findings:**

- Yellow beans recorded the highest average price among the five commodities examined, at KES 10,753.01 per 90 kg.
- Cowpeas recorded the lowest average price among the five, at KES 8,555.87 per 90 kg.
- Rosecoco beans had the highest observation count among these five commodities, with 2,702 records.
- Mung beans had the lowest observation count, with 56 records.

**Business interpretation:**

The results demonstrate differences in average recorded prices across food commodities. Such comparisons can help identify commodities with relatively higher market prices and support further investigation into price movements and market-level differences.

However, these figures represent averages across the available observations. They do not independently establish inflation rates or household affordability. The comparison also applies to commodities measured in the same 90 kg unit and recorded in Kenyan shillings.
### 8.3 Highest Recorded Price Analysis

**Business question:** Which commodities have the highest individual recorded prices?

The SQL analysis identified the highest recorded price for each commodity, alongside its unit of measurement and number of observations.

**Results from the reported records:**

| Commodity | Unit | Highest recorded price (KES) |
|---|---|---:|
| Rosecoco beans | 90 kg | 19,800 |
| Yellow beans | 90 kg | 18,900 |
| Cowpeas | 90 kg | 18,000 |
| Dolichos beans | 90 kg | 17,100 |

**Key findings:**

- Rosecoco beans recorded the highest maximum price among the results examined, at KES 19,800 per 90 kg.
- Yellow beans followed with a maximum recorded price of KES 18,900.
- Cowpeas recorded a maximum of KES 18,000.
- Dolichos beans recorded a maximum of KES 17,100.

**Business interpretation:**

The analysis highlights commodities with particularly high individual market price observations. These results can help identify commodities that may require closer monitoring.

Maximum recorded prices should not be interpreted as typical market prices or evidence of sustained inflation. They represent the highest individual observations within the available dataset.

### 8.4 Average Food Prices Across Markets

**Business question:** How do average recorded food prices differ across markets?

The SQL query grouped food-price observations by market, administrative region and currency. It calculated the average recorded price and number of observations for each market.

**Selected results:**

| Market | Administrative region | Observations | Average price (KES) |
|---|---|---:|---:|
| Kibuye | Nyanza | 339 | 5,970.31 |
| Wakulima | Rift Valley | 450 | 5,500.59 |
| Takaba | North Eastern | 198 | 5,374.88 |
| Kitengela | Nairobi region | 366 | 4,956.40 |

**Key findings:**

- Kibuye recorded the highest average price among the four markets presented.
- Kitengela recorded the lowest average price among the four.
- Wakulima had the highest number of observations among the four markets.

**Business interpretation:**

The findings indicate differences in average recorded food prices across markets. This provides an initial basis for examining geographical variations in food prices and identifying markets that may require further monitoring.

However, these averages combine different commodities. They should therefore be interpreted as overall market-level indicators rather than direct comparisons of the price of an identical commodity across markets.

### 8.5 Annual Food Price Trends by Commodity

**Business Question:**  
How have food prices changed over time for individual commodities?

**Analysis Method:**  
MySQL was used to examine annual food price patterns between 2015 and 2026. The analysis grouped records by year, commodity, unit of measurement, and price type (retail or wholesale). The average price and total number of observations were calculated for each group.

Grouping the records by commodity, unit, and price type helps prevent unrelated products and different price categories from being combined into misleading averages.

**Key Findings:**  
The query returned annual price records for individual commodities, with each result showing:
- Year of observation.
- Commodity being analysed.
- Unit of measurement.
- Price type (retail or wholesale).
- Total number of observations.
- Average recorded price in Kenyan Shillings (KES).

Some commodity-year combinations had only one observation. For example, the banana records examined included a retail observation in 2018 and a unit-price observation in 2019, each with a recorded price of KES 10.00.

**Interpretation:**  
The analysis provides a more consistent way to examine historical price patterns because it separates commodities, measurement units, and price types. However, results with very few observations should be interpreted cautiously because they may not represent the wider market.

The analysis describes recorded market prices and should not be interpreted as an official measure of national inflation. It also does not establish household food affordability.

**Business Relevance:**  
Monitoring annual prices for individual commodities can help identify products that may require closer price monitoring. It can also support comparisons of market price patterns over time, provided that the same commodity, unit, and price type are compared.


### 8.6 Retail and Wholesale Price Comparison

**Business question:** How do average recorded retail and wholesale prices compare?

The SQL analysis grouped food-price observations according to price type (retail and wholesale). It calculated the total number of observations, average price, minimum price and maximum price for each category.

**Results:**

| Price type | Observations | Average price (KES) | Minimum price (KES) | Maximum price (KES) |
|---|---:|---:|---:|---:|
| Wholesale | 9,401 | 3,678.62 | 10.00 | 19,800.00 |
| Retail | 19,897 | 136.60 | 5.00 | 900.00 |
| **Total** | **29,298** | | | |

**Key findings:**

- Retail observations accounted for approximately 67.91% of the dataset.
- Wholesale observations accounted for approximately 32.09%.
- The average recorded wholesale price was KES 3,678.62, compared with KES 136.60 for retail.

**Business interpretation:**

The analysis reveals substantial differences between the recorded retail and wholesale price averages. It also shows that retail observations make up a larger proportion of the dataset.

However, these averages combine different commodities and measurement units. Consequently, the difference should not be interpreted as proof that wholesale prices are generally higher than retail prices. A more reliable comparison would examine the same commodities, units and comparable markets across both price types.

The SQL analysis establishes a structured approach to managing and examining Kenya's historical food price data.

Through database preparation, data validation and analytical querying, the project develops a foundation for understanding commodity price patterns, geographical differences and historical market movements.

The results contribute to the wider Kenya Food Prices and Inflation Analysis project and support subsequent analysis using Python, BigQuery and Tableau.

---

**Project:** Kenya Food Prices and Inflation Analysis

**Data Source:** World Food Programme (WFP)

**Database:** MySQL

**Development Environment:** Visual Studio Code