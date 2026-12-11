# E-Commerce Sales & Profit Analytics

**Portfolio project:** Data Analyst  
**Tools:** Excel, MySQL, Python (Pandas/Matplotlib), Power BI  
**Dataset:** Sample Superstore workbook (Orders, Returns, Users/Regional Managers)

## Business objective
Analyze sales, profit, order trends, customer activity, products, regions, and returns to identify business opportunities and reporting risks.

## Project contents
- `data/orders_clean.csv`: normalized and lightly cleaned Orders table
- `data/returns.csv`: Returns table
- `data/regional_managers.csv`: regional manager lookup
- `sql/create_tables.sql`: MySQL schema
- `sql/analysis_queries.sql`: 12 example analysis queries
- `python/analysis.py`: reproducible summary and chart generation
- `outputs/`: example summaries and charts
- `docs/powerbi_dashboard_spec.md`: Power BI model, measures, layout, and data-quality notes
- `Ecommerce_Sales_Analytics.xlsx`: Excel workbook with source tables and summaries

## How to run
1. Open `Ecommerce_Sales_Analytics.xlsx` in Excel and review the Orders, Returns, and Regional Managers sheets.
2. In MySQL, run `sql/create_tables.sql`, then import the CSVs into their corresponding tables. Column names are lowercase snake_case.
3. Run the queries in `sql/analysis_queries.sql`.
4. Install dependencies: `pip install -r requirements.txt`
5. Run Python analysis: `python python/analysis.py`
6. In Power BI Desktop, import the CSV files and follow `docs/powerbi_dashboard_spec.md`.

## Initial data profile
- Order rows: 9,426
- Distinct order IDs: 6,455
- Distinct customers: 2,703
- Total sales: $8,951,931.32
- Total profit: $1,312,442.40
- Profit margin (profit / sales): 14.66%
- Quantity: 130,064
- Missing Product Base Margin values: 72
- Duplicate full rows in source Orders sheet: 0

## Early observations (validate after import)
- Central has the highest sales and profit in the supplied dataset.
- Technology has the highest sales and profit among the three top-level product categories.
- Product Base Margin contains missing values; don't automatically replace them without documenting a rule.
- Validate Returns-to-Orders matching and relationship cardinality before calculating return rate.
- Treat `Discount` as a rate only after verifying its meaning in the source documentation.

## Resume bullet (use only after you have personally reviewed and can explain the work)
Built an E-Commerce Sales & Profit Analytics project using SQL, Excel, Python, and Power BI to analyze sales trends, product/region performance, customer activity, and profitability; developed KPI measures and documented data-quality limitations.

## Important
This is a portfolio analysis using a historical sample dataset, not live company data. Do not describe the analysis as professional business experience. Update the README with your own observations and screenshots after completing the Power BI dashboard.
