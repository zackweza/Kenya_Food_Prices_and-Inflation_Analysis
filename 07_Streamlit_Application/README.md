# Kenya Food Prices & Inflation Analysis — Streamlit Application

## 1. Project Overview

This Streamlit application provides an interactive interface for exploring historical food price observations across Kenyan markets.

The application enables users to investigate commodity price movements, compare recorded prices across markets, and examine changes in food prices over selected periods.

## 2. Data Source

The application uses the World Food Programme (WFP) food prices dataset for Kenya, obtained through the Humanitarian Data Exchange (HDX).

The dataset contains market-level food price observations, including:

- Observation dates
- Administrative regions
- Markets
- Food commodities
- Measurement units
- Price types
- Recorded prices in Kenyan Shillings (KES)

## 3. Application Features

### Interactive Filters
Users can filter observations by:
- Price type (Retail or Wholesale, where available)
- Year range

### Key Performance Indicators
The dashboard displays:
- Total observations
- Number of markets represented
- Number of commodities represented

These figures respond to the selected filters.

### Monthly Food Price Trends
Displays monthly median prices for a selected commodity and measurement unit.

### Market-Level Price Comparison
Identifies the ten markets with the highest average recorded prices for the selected commodity and unit.

### Commodity Price Changes
Ranks commodities according to the percentage difference between their first and latest available monthly median prices, subject to a minimum of twelve monthly observations.

## 4. Tools and Technologies

- Python
- Pandas
- Streamlit
- VS Code

## 5. Running the Application

### Requirements

Python, Pandas and Streamlit must be installed.

Install the required packages using:

```bash
pip install pandas streamlit
```

### Launching the Application

Open the terminal in the `07_Streamlit_Application` directory and execute:

```bash
python -m streamlit run app.py
```

If the `python` command is