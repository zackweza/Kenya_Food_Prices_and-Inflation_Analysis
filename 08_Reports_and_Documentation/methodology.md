# KENYA FOOD PRICES AND INFLATION ANALYSIS

# METHODOLOGY DOCUMENTATION

**Author:** Zack Wekesa  
**Dataset:** World Food Programme (WFP) Food Prices — Kenya  
**Geographical Scope:** Kenya  
**Main Analytical Period:** 2015–2026  
**Currency:** Kenyan Shillings (KES)

---

# 1. Introduction

This document describes the methodology used to conduct the Kenya Food Prices and Inflation Analysis project.

The project applies data analytics and business intelligence techniques to historical food price observations collected across Kenyan markets by the World Food Programme (WFP).

The methodology explains the processes followed to acquire, prepare, validate, analyse, and interpret the dataset.

It also documents the analytical tools, statistical techniques, and procedures used to generate meaningful insights from the available food price information.

# 2. Research and Analytical Approach

The project follows a quantitative, descriptive, and exploratory analytical approach.

The quantitative approach involves examining numerical food price observations using statistical and computational techniques.

The descriptive approach summarises the characteristics of the dataset, including the number of observations, markets, commodities, recorded prices, and price types.

The exploratory approach investigates patterns, differences, distributions, and unusual observations within the dataset.

The project focuses on historical market price patterns rather than attempting to establish causal relationships or calculate official national inflation rates.

# 3. Data Source and Acquisition

## 3.1 Data Source

The primary dataset was obtained from the World Food Programme (WFP) Food Prices collection for Kenya through the Humanitarian Data Exchange (HDX).

The dataset contains historical food price observations recorded across different markets in Kenya.

## 3.2 Data Acquisition

The dataset was downloaded in CSV format and organised within the project directory.

The original raw dataset was preserved as an unchanged source file.

Separate working copies were used for data preparation, validation, and analysis to maintain the integrity of the original data.

# 4. Dataset Description

The dataset contains 29,298 observations covering 227 markets and 51 commodities.

The recorded observations span from 15 January 2006 to 15 October 2026.

The main analytical period selected for the project is 2015–2026.

The dataset includes the following categories of information:

| Variable category | Description |
|---|---|
| Date information | Observation date and year |
| Administrative information | Administrative regions and areas |
| Market information | Market names and market identifiers |
| Geographic information | Latitude and longitude |
| Commodity information | Commodity categories, names, and identifiers |
| Measurement information | Units of measurement |
| Price classification | Retail and wholesale price types |
| Price information | Recorded prices and USD price values |
| Data quality information | Location imputation indicator |

The principal monetary analysis uses Kenyan Shillings (KES).

# 5. Data Preparation Procedures

Data preparation was conducted to ensure that the dataset was appropriately organised for analysis.

The preparation process involved the following activities:

## 5.1 Dataset Inspection

The dataset was examined to understand its structure, dimensions, variable names, data types, and overall contents.

This stage helped establish the characteristics of the data before further processing.

## 5.2 Data Cleaning

A working copy of the dataset was used for cleaning and preparation.

The process involved examining missing values, reviewing important analytical fields, and assessing the consistency of recorded information.

The original raw dataset was retained without modification.

## 5.3 Data Type Preparation

Date and numerical variables were examined to ensure they were represented appropriately for statistical calculations and time-based analysis.

Date fields were prepared for year and monthly grouping.

## 5.4 Measurement Unit Assessment

The dataset contains commodities recorded using different units of measurement.

Unit consistency was therefore examined to support meaningful commodity comparisons.

Where standardised price values were used, the analysis relied on the prepared `price_per_base` variable.

Comparisons across different commodities and measurement units were treated cautiously.

# 6. Data Quality Assessment and Validation

Data quality assessment was conducted using Python and MySQL.

The purpose was to examine the completeness, validity, consistency, and reliability of important dataset fields.

The validation procedures included:

- Checking total observations.
- Counting distinct markets and commodities.
- Examining missing values in important fields.
- Identifying non-positive price records.
- Checking complete duplicate records.
- Validating date fields and year consistency.
- Examining currency values.
- Reviewing retail and wholesale price distributions.

## 6.1 Validation Results

The MySQL validation process produced the following results:

| Validation check | Result |
|---|---:|
| Total observations | 29,298 |
| Distinct markets | 227 |
| Distinct commodities | 51 |
| Missing dates | 0 |
| Missing market values | 0 |
| Missing commodity values | 0 |
| Missing units | 0 |
| Missing prices | 0 |
| Missing currency values | 0 |
| Non-positive price records | 0 |
| Complete duplicate records | 0 |
| Recorded currency | KES |

The earliest recorded observation was 15 January 2006, while the latest was 15 October 2026.

These results indicate that the principal fields examined during validation were complete and that no complete duplicate records were identified.

# 7. Analytical Techniques

Several analytical techniques were applied to investigate the characteristics and patterns of food prices.

## 7.1 Descriptive Statistics

Descriptive statistics were used to summarise food price observations.

The analysis included:

- Observation counts.
- Mean prices.
- Median prices.
- Minimum recorded prices.
- Maximum recorded prices.
- Commodity and market counts.

These measures provided an overview of the dataset and supported comparisons across selected analytical groups.

## 7.2 Commodity-Level Analysis

Commodity-level analysis was conducted to investigate differences in recorded food prices.

The analysis examined average and maximum prices for individual commodities.

Comparisons were organised around appropriate measurement units to avoid combining incompatible price observations.

## 7.3 Market-Level Analysis

Market-level analysis examined differences in recorded prices across selected markets.

The analysis considered the number of observations and average recorded prices associated with each market.

Because market averages may combine different commodities, they were interpreted cautiously rather than treated as direct like-for-like comparisons.

## 7.4 Time-Based Analysis

Historical price analysis was conducted using year-based and monthly groupings.

For annual analysis, records were separated by year, commodity, unit of measurement, and price type.

For monthly retail price analysis, selected essential commodities were grouped by month and commodity.

The median of the standardised price variable was used to summarise monthly observations.

## 7.5 Retail and Wholesale Analysis

Retail and wholesale observations were grouped separately to examine their respective observation counts and recorded price distributions.

The pooled averages were treated as descriptive summaries because different commodities and measurement units were represented.

## 7.6 Outlier Detection Using the IQR Method

The Interquartile Range (IQR) method was applied to investigate unusual price observations.

The method uses the first quartile (Q1), third quartile (Q3), and interquartile range.

The interquartile range is calculated as:

\[
IQR = Q3 - Q1
\]

The lower and upper boundaries are calculated as:

\[
Lower\ Bound = Q1 - 1.5(IQR)
\]

\[
Upper\ Bound = Q3 + 1.5(IQR)
\]

Observations outside these boundaries are identified as statistical outliers.

The analysis also investigated the commodities and markets contributing to the identified outliers.

Statistical outliers were not automatically treated as data errors because unusual values may reflect genuine market conditions.

# 8. Tools and Technologies

The following tools were used throughout the project:

| Tool | Methodological role |
|---|---|
| Microsoft Excel | Initial data exploration, preparation, and analysis |
| MySQL | Database management, data validation, and analytical queries |
| Python | Data preparation, statistical analysis, and exploratory investigation |
| Pandas | Data manipulation and aggregation |
| Matplotlib | Data visualisation |
| Jupyter Notebook | Interactive Python analysis |
| Visual Studio Code | Development environment and project documentation |
| Tableau | Planned interactive dashboard development |
| Streamlit | Planned analytical application development |

# 9. Data Analysis Workflow

The project followed a structured sequence of activities:

1. Obtain the WFP Kenya Food Prices dataset.
2. Preserve the original raw dataset.
3. Create working copies for preparation and analysis.
4. Inspect the dataset structure and variables.
5. Conduct data cleaning and quality assessment.
6. Prepare the dataset for analytical use.
7. Load the prepared dataset into MySQL.
8. Conduct SQL validation and analytical queries.
9. Perform exploratory and statistical analysis using Python.
10. Investigate commodity, market, and time-based price patterns.
11. Identify and examine statistical outliers.
12. Prepare analytical documentation and reporting.
13. Develop interactive dashboards and applications as subsequent project components.

# 10. Methodological Limitations

The methodology has several limitations:

- The dataset represents recorded market observations and may not capture every food market or transaction in Kenya.
- The analysis is descriptive and exploratory; it does not establish the causes of food price changes.
- Market coverage and observation frequency may differ across commodities and periods.
- Different units of measurement limit direct price comparisons unless appropriate standardisation is applied.
- Pooled market averages may be influenced by differences in commodity composition.
- The IQR method identifies statistical outliers but does not independently determine whether an observation is incorrect.
- The dataset does not contain sufficient household income and expenditure information to measure household food affordability.
- Recorded market prices should not be treated as official national CPI or inflation statistics.

# 11. Conclusion

The methodology provides a structured framework for analysing historical food price observations across Kenyan markets.

By combining data preparation, validation, descriptive statistics, exploratory analysis, SQL querying, and outlier detection, the project establishes a consistent approach to investigating food price patterns.

The methodology also emphasises the importance of preserving raw data, using appropriate measurement units, considering observation coverage, and interpreting findings within the limitations of the available dataset.

The documented procedures provide a foundation for reproducible analysis, professional reporting, and further development of interactive business intelligence tools.

---

**Document Status:** Working Draft — to be reviewed and updated following final dashboard development and project validation.