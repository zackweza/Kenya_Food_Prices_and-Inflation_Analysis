# KENYA FOOD PRICES AND INFLATION ANALYSIS

# TECHNICAL DOCUMENTATION

**Author:** Zack Wekesa  
**Project:** Kenya Food Prices and Inflation Analysis  
**Dataset Source:** World Food Programme (WFP) through Humanitarian Data Exchange (HDX)  
**Database Management System:** MySQL  
**Programming Language:** Python  
**Primary Currency:** Kenyan Shillings (KES)

---

# 1. Introduction

This document provides the technical details of the Kenya Food Prices and Inflation Analysis project.

It describes the project's directory organisation, data storage procedures, database configuration, analytical scripts, software requirements, and planned application components.

The purpose is to provide a technical reference that supports project maintenance, reproducibility, further development, and future deployment.

# 2. Project Overview

The project analyses historical food price observations collected across different markets in Kenya.

The dataset contains:

- 29,298 observations.
- 227 distinct markets.
- 51 distinct commodities.
- Historical records from 15 January 2006 to 15 October 2026.
- Retail and wholesale price classifications.
- Prices recorded in Kenyan Shillings (KES).

The main analytical period selected for the project is 2015–2026.

The technical workflow combines spreadsheet analysis, relational database querying, Python-based analysis, and planned interactive reporting tools.

# 3. Project Directory Structure

The project is organised into separate directories to distinguish raw data, processed data, analysis, applications, and documentation.

The main project components include:

| Directory or file | Purpose |
|---|---|
| `data/raw/` | Stores the original source dataset |
| `data/clean/` | Stores cleaned working data |
| `data/processed/` | Stores prepared datasets for further analysis |
| `02 Excel/` | Contains Excel workbooks and spreadsheet analysis |
| `03 SQL Analysis/` | Contains database setup, validation, and analytical SQL scripts |
| `04 Python Analysis/` | Contains the Jupyter Notebook and Python analysis resources |
| `05 BigQuery/` | Reserved for planned BigQuery development and documentation |
| `06 Tableau Dashboard/` | Reserved for Tableau dashboards and supporting files |
| `07 Streamlit Application/` | Contains the planned Streamlit application resources |
| `08 Reports and Documentation/` | Contains the final report, methodology, and technical documentation |
| `README.md` | Provides the main project overview and navigation |

The directory structure separates different stages of the analytical workflow and makes project resources easier to maintain.

# 4. Data Management and Storage

## 4.1 Original Dataset

The original CSV dataset was obtained from the WFP Food Prices collection through HDX.

The raw dataset is preserved in its original form.

It should not be modified directly. All cleaning, preparation, and analytical activities should use separate working copies.

## 4.2 Working Dataset

A cleaned dataset is used for database import and analytical operations.

The working data is stored separately from the original source file to maintain data integrity and support reproducibility.

## 4.3 Data Format

The source and working datasets use CSV format.

Excel workbooks are used for spreadsheet-based analysis, while MySQL stores the imported records in a relational database table.

# 5. Database Configuration

## 5.1 Database Management System

MySQL is used as the relational database management system for storing, validating, and querying the prepared food price dataset.

MySQL Workbench is used to manage the database and execute SQL scripts.

## 5.2 Database Name

`kenya_food_prices_analysis`

## 5.3 Main Table

`food_prices`

The main table stores the prepared food price observations imported from the working CSV dataset.

## 5.4 Database Contents

The table includes fields covering:

- Administrative identifiers.
- Market identifiers and names.
- Geographic coordinates.
- Commodity identifiers and names.
- Units of measurement.
- Price classifications.
- Currency.
- Recorded prices.
- Observation dates and years.

The table contains 29,298 imported records.

## 5.5 Currency

The principal recorded currency is Kenyan Shillings (KES).

# 6. SQL Script Organisation

The `03 SQL Analysis/` directory contains the SQL scripts used to configure, validate, and analyse the database.

The main scripts include:

### 6.1 `database_setup.sql`

Contains the database setup and table preparation instructions required for the SQL analysis environment.

### 6.2 `data_validation.sql`

Contains SQL queries used to assess the completeness, consistency, and validity of the imported dataset.

Validation includes record counts, missing values, duplicate records, price validity, currency, and date checks.

### 6.3 `analytical_queries.sql`

Contains queries designed to answer the project's business questions.

The analysis covers:

1. Overall dataset coverage.
2. Commodities with the highest average recorded prices.
3. Commodities with the highest maximum recorded prices.
4. Average recorded prices across markets.
5. Annual food price patterns by commodity, unit, and price type.
6. Retail and wholesale price comparisons.

### 6.4 Master SQL Script

The master SQL script consolidates the main SQL analysis workflow for convenient reference and execution.

# 7. Python Environment and Analysis

Python is used for data preparation, statistical analysis, exploratory investigation, and visualisation.

## 7.1 Development Environment

The project uses:

- Python.
- Visual Studio Code.
- Jupyter Notebook.

## 7.2 Main Analysis File

`Kenya Food Prices Analysis.ipynb`

The notebook contains the completed Python analytical workflow.

## 7.3 Python Libraries

The analysis uses the following Python libraries:

| Library | Technical purpose |
|---|---|
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualisation |
| Jupyter | Interactive analytical environment |

Additional libraries may be documented if introduced during subsequent application development.

## 7.4 Python Analysis Components

The notebook covers:

- Dataset inspection and overview.
- Data cleaning and quality assessment.
- Measurement unit consistency.
- Price distribution and classification.
- IQR-based outlier detection.
- Commodity-level outlier analysis.
- Market-level outlier analysis.
- Monthly retail food price analysis.

# 8. Tableau Dashboard

The Tableau component is intended to provide an interactive visual representation of the project's analytical findings.

Planned dashboard elements include:

- Key performance indicators for observations, markets, and commodities.
- Historical food price trends.
- Commodity price comparisons.
- Commodity price rankings.
- Monthly price seasonality analysis.

The dashboard will support interactive exploration of food price patterns across selected commodities, markets, and periods.

**Implementation status:** Dashboard development and final validation remain in progress.

# 9. Streamlit Application

The project includes a Streamlit application component intended to provide a web-based interface for exploring analytical findings.

The application directory contains the initial resources:

- `app.py`
- `README.md`
- `requirements.txt`

The application is intended to present selected project findings through an accessible interface.

Further development, testing, and deployment will be documented after implementation.

# 10. BigQuery Component

The project directory includes a dedicated section for the planned BigQuery component.

This section is reserved for future development involving:

- BigQuery dataset configuration.
- Table definitions and schemas.
- SQL queries.
- Data loading procedures.
- Deployment and implementation documentation.

The component should be updated after the BigQuery workflow has been implemented and tested.

# 11. Data Validation and Technical Quality Controls

The technical workflow incorporates validation procedures to help maintain data reliability.

The main quality controls include:

- Preserving the original source dataset.
- Using separate working copies.
- Checking the number of imported database records.
- Verifying important field completeness.
- Checking for duplicate records.
- Examining invalid or non-positive prices.
- Reviewing date and year consistency.
- Confirming currency consistency.
- Organising SQL queries into separate functional scripts.

The database validation process confirmed 29,298 records, 227 markets, and 51 commodities.

No complete duplicate records or non-positive price records were identified in the validation checks.

# 12. Software and Technology Requirements

The project uses or plans to use the following technologies:

| Technology | Role |
|---|---|
| Microsoft Excel | Spreadsheet analysis |
| MySQL | Relational database management |
| MySQL Workbench | Database administration and SQL execution |
| Python | Data analysis and processing |
| Pandas | Data manipulation |
| NumPy | Numerical computation |
| Matplotlib | Visualisation |
| Jupyter Notebook | Interactive analysis |
| Visual Studio Code | Development and documentation |
| Tableau | Interactive dashboards |
| Streamlit | Web application development |
| Google BigQuery | Planned cloud data warehousing |
| Git and GitHub | Version control and project hosting |

# 13. Reproducibility and Maintenance

To support reproducibility and future maintenance, the following practices should be followed:

1. Preserve the original raw dataset.
2. Maintain separate raw, clean, and processed data directories.
3. Keep SQL scripts organised by function.
4. Retain the completed analytical notebook.
5. Document any changes to the data preparation process.
6. Keep application dependencies documented in `requirements.txt`.
7. Update project documentation when new components are implemented.
8. Use Git and GitHub to maintain version history and share completed project resources.

# 14. Current Implementation Status

| Component | Status |
|---|---|
| Dataset acquisition | Completed |
| Data organisation and preparation | Completed |
| Excel analysis | Completed |
| MySQL database setup | Completed |
| SQL validation | Completed |
| SQL analytical queries | Completed |
| SQL documentation | Completed |
| Python notebook analysis | Completed |
| Python standalone scripts | Deferred |
| BigQuery implementation | Planned |
| Tableau dashboard | In progress |
| Streamlit application | Pending implementation |
| Final report | Draft prepared |
| Methodology documentation | Draft prepared |
| Technical documentation | Prepared |

# 15. Conclusion

This technical documentation establishes the technical structure and implementation approach of the Kenya Food Prices and Inflation Analysis project.

It provides a reference for the project's data organisation, database configuration, SQL analysis, Python environment, and planned business intelligence applications.

As development progresses, this document should be updated to reflect the actual implementation, configuration, testing, and deployment of each project component.

---

**Document Status:** Working Technical Reference — to be updated following completion of the remaining project components.