# Kenya Food Prices and Inflation Analysis

## 1. Project Overview

The Kenya Food Prices and Inflation Analysis project examines historical food price patterns across Kenyan markets using data collected by the World Food Programme (WFP).

The project aims to understand how food prices vary across commodities, markets, years, and price types. It uses data analytics and business intelligence tools to transform raw market price observations into meaningful insights that can support evidence-based decision-making.

The analysis combines Python, Excel, MySQL, and Tableau, with plans to integrate the results into an interactive Streamlit application.

## 2. Background and Problem Statement

Food prices are an important part of household expenditure and economic activity. Changes in the prices of essential commodities can affect consumers, traders, food markets, and policymakers.

Understanding historical food price patterns requires organised data, reliable analysis, and clear visual communication.

This project uses historical market price observations to investigate differences across commodities and markets and examine how recorded prices have changed over time.

## 3. Project Objectives

- Analyse historical food prices across selected Kenyan markets.
- Identify commodities with relatively high recorded prices.
- Examine price variations across markets.
- Investigate annual and monthly food price patterns.
- Compare recorded retail and wholesale prices.
- Identify unusual price observations and potential outliers.
- Present analytical findings through visualisations and dashboards.
- Develop an organised and reproducible analytical project.

## 4. Dataset Description

**Dataset:** WFP Food Prices for Kenya

**Source:** World Food Programme (WFP), accessed through the Humanitarian Data Exchange (HDX).

The dataset contains historical food price observations collected across different markets in Kenya.

| Dataset characteristic | Value |
|---|---:|
| Total observations | 29,298 |
| Markets | 227 |
| Commodities | 51 |
| Currency | Kenyan Shillings (KES) |
| Earliest observation | 15 January 2006 |
| Latest observation | 15 October 2026 |

The main analytical period selected for the project is 2015–2026.

The dataset includes information such as observation dates, administrative areas, markets, commodities, units of measurement, price types, and recorded prices.

## 5. Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data exploration, preparation, and analysis |
| MySQL | Database management, data validation, and analytical queries |
| Python | Data cleaning, statistical analysis, and visualisation |
| Jupyter Notebook | Interactive Python analysis |
| Visual Studio Code | Project development, SQL scripts, Python scripts, and documentation |
| Tableau | Planned interactive business intelligence dashboards |
| Streamlit | Planned interactive analytical application |
| Git and GitHub | Version control and project presentation |

## 6. Project Structure

The project is organised into separate directories to support reproducibility, documentation, and efficient project management.

```text
Kenya Food Prices and Inflation Analysis/
│
├── data/
│   ├── raw/
│   ├── clean/
│   └── processed/
│
├── 02 Excel/
│
├── 03 SQL Analysis/
│   ├── database_setup.sql
│   ├── data_validation.sql
│   ├── analytical_queries.sql
│   └── SQL_Analysis_Documentation.md
│
├── 04 Python Analysis/
│   ├── script/
│   └── Kenya Food Prices Analysis.ipynb
│
├── 05 BigQuery/
│
├── 06 Tableau Dashboard/
│
├── 07 Streamlit Application/
│
└── 08 Reports and Documentation/
    ├── Final Project Report
    ├── Methodology
    └── Technical Documentation
```

*Note: The structure represents the planned project organisation. Some components are still under development.*

## 7. Business Questions

The project addresses six main analytical questions:

1. What is the overall coverage of the food price dataset?
2. Which commodities have the highest average recorded prices?
3. Which commodities have the highest maximum recorded prices?
4. How do average recorded food prices differ across markets?
5. How have food prices changed over time?
6. How do recorded retail and wholesale prices compare?

## 8. Analytical Methodology

The project follows a structured analytical workflow:

1. Data acquisition and organisation.
2. Data inspection and preparation.
3. Data quality assessment and validation.
4. Exploratory data analysis.
5. Statistical analysis and outlier detection.
6. SQL-based analytical querying.
7. Data visualisation and dashboard development.
8. Interpretation of findings and preparation of recommendations.

Different tools are used for specific analytical tasks to minimise duplication and maintain a consistent workflow.

## 9. Key Analytical Areas

The analysis covers:

- Overall dataset coverage and structure.
- Food price distribution.
- Commodity-level price comparisons.
- Market-level price differences.
- Retail and wholesale price comparisons.
- Historical price patterns.
- Monthly price trends for selected essential commodities.
- Outlier identification and concentration.

Detailed numerical findings and interpretations are provided in the project's analysis notebooks and supporting documentation.

## 10. Project Limitations

- The dataset represents recorded market prices and does not necessarily capture every food market or transaction in Kenya.
- Market price observations are not equivalent to official Consumer Price Index (CPI) or national inflation statistics.
- Comparisons across commodities must account for differences in units of measurement and price types.
- The dataset alone cannot establish household food affordability without household income, expenditure, or consumption data.
- Differences in market coverage and observation frequency may affect comparisons over time.

## 11. Expected Deliverables

- Prepared and documented analytical datasets.
- Excel analysis.
- MySQL database and SQL analytical scripts.
- Python analysis notebook and organised scripts.
- Interactive Tableau dashboard.
- Streamlit analytical application.
- Final project report.
- Methodology and technical documentation.
- Project presentation.

## 12. Conclusion

This project demonstrates the application of data analytics and business intelligence techniques to a real-world economic and food market problem in Kenya.

By examining historical food prices across commodities and markets, the project seeks to produce meaningful insights that improve understanding of market price patterns and support evidence-based decision-making.

## 13. Author

**Zack Wekesa**

Data Analytics Final Capstone Project

**Project:** Kenya Food Prices and Inflation Analysis