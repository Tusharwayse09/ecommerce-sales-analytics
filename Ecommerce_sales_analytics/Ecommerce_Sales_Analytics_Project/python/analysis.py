from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"
OUT = ROOT / "outputs"
OUT.mkdir(exist_ok=True)

df = pd.read_csv(DATA / "orders_clean.csv", parse_dates=["order_date", "ship_date"])
returns = pd.read_csv(DATA / "returns.csv")

# Basic validation
print("Rows:", len(df))
print("Duplicate rows:", df.duplicated().sum())
print("Missing values by column:\n", df.isna().sum().sort_values(ascending=False).head(10))

# KPIs
kpis = pd.DataFrame([{
    "total_sales": df["sales"].sum(),
    "total_profit": df["profit"].sum(),
    "total_orders": df["order_id"].nunique(),
    "unique_customers": df["customer_id"].nunique(),
    "units_sold": df["quantity_ordered_new"].sum(),
    "profit_margin_pct": df["profit"].sum() / df["sales"].sum() * 100
}])
kpis.to_csv(OUT / "kpis.csv", index=False)

# Region, category, monthly trends
region = df.groupby("region").agg(sales=("sales", "sum"), profit=("profit", "sum")).reset_index()
region["profit_margin_pct"] = region["profit"] / region["sales"] * 100
region.to_csv(OUT / "region_summary.csv", index=False)

category = df.groupby("product_category").agg(
    sales=("sales", "sum"), profit=("profit", "sum"),
    units=("quantity_ordered_new", "sum")
).reset_index()
category.to_csv(OUT / "category_summary.csv", index=False)

df["order_month"] = df["order_date"].dt.to_period("M").astype(str)
monthly = df.groupby("order_month").agg(
    sales=("sales", "sum"), profit=("profit", "sum"),
    orders=("order_id", "nunique")
).reset_index()
monthly.to_csv(OUT / "monthly_trends.csv", index=False)

plt.figure(figsize=(8, 4.5))
region.sort_values("sales", ascending=False).plot(x="region", y="sales", kind="bar", legend=False)
plt.title("Sales by Region")
plt.ylabel("Sales")
plt.tight_layout()
plt.savefig(OUT / "sales_by_region.png", dpi=150)
plt.close()

plt.figure(figsize=(10, 4.5))
plt.plot(monthly["order_month"], monthly["sales"])
plt.title("Monthly Sales Trend")
plt.ylabel("Sales")
plt.xticks(range(0, len(monthly), 6), monthly["order_month"].iloc[::6], rotation=45, ha="right")
plt.tight_layout()
plt.savefig(OUT / "monthly_sales_trend.png", dpi=150)
plt.close()

print("\nKPI summary:\n", kpis.to_string(index=False))
print("\nRegion summary:\n", region.sort_values("sales", ascending=False).to_string(index=False))
print("\nCategory summary:\n", category.sort_values("sales", ascending=False).to_string(index=False))
