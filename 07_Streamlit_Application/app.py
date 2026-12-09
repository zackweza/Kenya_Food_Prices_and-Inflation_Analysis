from pathlib import Path

import pandas as pd
import streamlit as st

st.set_page_config(page_title="Kenya Food Prices", layout="wide")

# ---------- Professional dashboard styling ----------
st.markdown("""
<style>
    .stApp {
        background-color: #0b1724;
        color: #e6edf3;
    }

    [data-testid="stSidebar"] {
        background-color: #122638;
    }

    h1, h2, h3 {
        color: #39d5a0 !important;
    }

    p, label, .stMarkdown {
        color: #e6edf3;
    }

    [data-testid="stMetric"] {
        background-color: #142b3d;
        border: 1px solid #24516a;
        padding: 20px;
        border-radius: 12px;
    }

    [data-testid="stMetricLabel"] {
        color: #9db6c8;
    }

    [data-testid="stMetricValue"] {
        color: #39d5a0;
    }

    div[data-baseweb="select"] > div {
        background-color: #183247;
    }

    .stCaption {
        color: #9db6c8;
    }

    hr {
        border-color: #24516a;
    }
</style>
""", unsafe_allow_html=True)


# app.py is in 07_Streamlit_Application, so go up one folder to find 02_excel
DATA_PATH = Path(__file__).parent.parent / "02_excel" / "wfp_food_prices_ken.csv"


@st.cache_data
def load_data():
    df = pd.read_csv(DATA_PATH)
    df = df[~df["date"].astype(str).str.startswith("#")]  # drop the HXL tag row
    df["date"] = pd.to_datetime(df["date"])
    df["price"] = pd.to_numeric(df["price"], errors="coerce")
    return df.dropna(subset=["price"])


df = load_data()


st.title("Kenya Food Prices & Inflation Analysis")

st.markdown("""
Explore historical food price movements across Kenyan markets.
Analyse commodity prices, compare market-level differences,
and investigate changes in food prices over time.
""")

st.caption(
    "Data source: World Food Programme (WFP) | "
    "Humanitarian Data Exchange (HDX) | Currency: KES"
)

st.divider()


# ---------- Sidebar filters ----------
st.sidebar.header("Filters")
price_types = ["All"] + sorted(df["pricetype"].dropna().unique())
price_type = st.sidebar.selectbox("Price type", price_types)

min_year, max_year = int(df["date"].dt.year.min()), int(df["date"].dt.year.max())
year_range = st.sidebar.slider("Years", min_year, max_year, (min_year, max_year))

filtered = df[df["date"].dt.year.between(*year_range)]
if price_type != "All":
    filtered = filtered[filtered["pricetype"] == price_type]


# ---------- KPI cards ----------
c1, c2, c3 = st.columns(3)

with c1:
    st.metric("Total Observations", f"{len(filtered):,}")
    st.caption("Food price records in the selected period")

with c2:
    st.metric("Markets Covered", f"{filtered['market'].nunique():,}")
    st.caption("Unique markets represented in the data")

with c3:
    st.metric("Commodities Analysed", f"{filtered['commodity'].nunique():,}")
    st.caption("Unique food commodities represented")
    
st.divider()



# ---------- Price trend ----------
st.header("Monthly Food Price Trends")

st.markdown("""
Examine how the selected food commodity's median market price
has changed over time.
""")

commodity = st.selectbox(
    "Select Commodity",
    sorted(filtered["commodity"].unique())
)

units = sorted(
    filtered.loc[filtered["commodity"] == commodity, "unit"].unique()
)

unit = st.selectbox("Select Measurement Unit", units)

subset = filtered[
    (filtered["commodity"] == commodity) &
    (filtered["unit"] == unit)
].copy()

monthly_trend = (
    subset.assign(
        month=subset["date"].dt.to_period("M").dt.to_timestamp()
    )
    .groupby("month")["price"]
    .median()
)

if not monthly_trend.empty:
    st.line_chart(
        monthly_trend,
        x_label="Month",
        y_label="Median Price (KES)",
        use_container_width=True
    )
else:
    st.info("No price records are available for this selection.")

st.caption(
    "Measure: Monthly median market price | "
    "Currency: Kenyan Shillings (KES)"
)

st.divider()



# ---------- Market analysis ----------
st.header("Market-Level Price Comparison")

st.markdown("""
Identify the markets with the highest average recorded prices
for the selected commodity and measurement unit.
""")

top_markets = (
    subset.groupby("market")["price"]
    .mean()
    .sort_values(ascending=False)
    .head(10)
)

if not top_markets.empty:
    st.bar_chart(
        top_markets,
        horizontal=True,
        x_label="Average Price (KES)",
        y_label="Market",
        use_container_width=True
    )
else:
    st.info("No market price records are available for this selection.")

st.caption(
    "Measure: Average recorded market price | "
    "Ranking: Top 10 markets"
)

st.divider()



# ---------- Commodity price changes ----------
st.header("Commodities with the Largest Price Increases")
st.markdown("""
Compare the percentage change between the first and latest
available monthly median prices for each commodity and unit.
""")

monthly = (
    filtered.assign(
        month=filtered["date"].dt.to_period("M").dt.to_timestamp()
    )
    .groupby(["commodity", "unit", "month"])["price"]
    .median()
    .reset_index()
    .sort_values("month")
)

g = (
    monthly.groupby(["commodity", "unit"])["price"]
    .agg(
        start_price="first",
        end_price="last",
        months="count"
    )
)

# Require at least 12 monthly observations and a positive starting price
g = g[
    (g["months"] >= 12) &
    (g["start_price"] > 0)
].copy()

g["change_pct"] = (
    (g["end_price"] / g["start_price"] - 1) * 100
)

g.index = [f"{c} ({u})" for c, u in g.index]

top_increases = (
    g["change_pct"]
    .sort_values(ascending=False)
    .head(10)
)

if not top_increases.empty:
    st.bar_chart(
        top_increases,
        horizontal=True,
        x_label="Price Change (%)",
        y_label="Commodity and Unit",
        use_container_width=True
    )
else:
    st.info(
        "Insufficient monthly price observations to calculate "
        "commodity price changes for the selected filters."
    )

st.caption(
    "Measure: Percentage change between first and latest monthly median. "
    "This is a period-to-period comparison, not official annual inflation."
)


# ---------- Data coverage and methodology ----------
st.divider()

st.header("About This Analysis")

col1, col2 = st.columns(2)

with col1:
    st.subheader("Data Source")
    st.write("""
    World Food Programme (WFP) food price observations
    for Kenya, obtained through the Humanitarian Data Exchange (HDX).

    The dataset contains market-level food price records
    covering multiple commodities and locations.
    """)

with col2:
    st.subheader("Analytical Approach")
    st.write("""
    - Historical price trend analysis
    - Monthly median price calculations
    - Market-level price comparisons
    - First-to-latest price change calculations
    - Interactive filtering by year and price type
    """)

st.warning("""
Interpretation note: This dashboard analyses observed food market prices.
Price changes calculated here are not equivalent to official consumer
price inflation. Household affordability is also not directly measured.
""")

st.divider()

st.caption(
    "Kenya Food Prices & Inflation Analysis | "
    "Data Analytics Portfolio | 2026"
)
from google.cloud import bigquery
from google.oauth2 import service_account


@st.cache_resource
def get_client():
    creds = service_account.Credentials.from_service_account_info(
        st.secrets["gcp_service_account"]
    )
    return bigquery.Client(
        credentials=creds,
        project="kenya-food-prices-analysis",
    )


@st.cache_data
def load_retail_summary():
    query = """
    SELECT commodity, unit, ROUND(AVG(price), 2) AS avg_price
    FROM `kenya-food-prices-analysis.food_prices.market_prices`
    WHERE pricetype = 'Retail'
    GROUP BY commodity, unit
    ORDER BY avg_price DESC
    LIMIT 10
    """
    return get_client().query(query).to_dataframe()


retail_summary = load_retail_summary()
st.divider()
st.subheader("Highest-Priced Retail Commodities (BigQuery)")
st.dataframe(retail_summary)

