# Power BI Dashboard Specification

## Report name
E-Commerce Sales & Profit Performance

## Data sources
- `data/orders_clean.csv`
- `data/returns.csv`
- `data/regional_managers.csv`

## Data model
- Main table: Orders
- Returns table: Returns (connect using Order ID only after validating key uniqueness and relationship cardinality)
- Regional Managers table: Regional Managers (Region should be unique on this table's side)

## Suggested measures (DAX)
```dax
Total Sales = SUM(Orders[sales])
Total Profit = SUM(Orders[profit])
Total Orders = DISTINCTCOUNT(Orders[order_id])
Unique Customers = DISTINCTCOUNT(Orders[customer_id])
Units Sold = SUM(Orders[quantity_ordered_new])
Profit Margin % = DIVIDE([Total Profit], [Total Sales], 0)
Average Order Value = DIVIDE([Total Sales], [Total Orders], 0)
```

## Suggested report layout
1. KPI cards: Total Sales, Total Profit, Total Orders, Unique Customers, Profit Margin %.
2. Line chart: Sales by Order Month.
3. Bar chart: Sales and Profit by Region.
4. Bar chart: Profit by Product Category and Sub-Category.
5. Top 10 Products by Sales.
6. Table: Negative-profit order lines to investigate.
7. Slicers: Order Date, Region, Product Category, Customer Segment, Ship Mode.

## Business questions
- Which regions contribute the most sales and profit?
- Which categories/sub-categories are profitable?
- How do sales and profit change over time?
- Which products have high sales but weak/negative profit?
- How do discounts relate to profit?
- What share of order IDs in the Returns table match the Orders table?

## Data quality notes
- `Product Base Margin` has missing values; investigate and document before deciding whether to impute.
- The source `Discount` values appear to be rates (e.g., 0.01); confirm interpretation before presenting percentages.
- Returns contains 1,634 order IDs, but verify the matching and cardinality before using return metrics.
- This is a historical Superstore sample dataset spanning 2010-01-01 to 2013-12-31 for order dates, not current company data.
