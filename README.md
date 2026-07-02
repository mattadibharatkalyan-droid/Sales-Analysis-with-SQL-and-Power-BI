# Sales Analysis with SQL and Power BI

Beginner-to-intermediate business intelligence project using SQL and Power BI.

This project analyzes sales performance by month, product category, customer, and region. It is designed for a portfolio and demonstrates practical SQL querying, data modeling, KPI creation, and dashboard planning in Power BI.

## Project Objective

Build a sales analytics solution that helps a business understand:

- Total revenue, profit, and quantity sold
- Monthly sales trends
- Best-selling products and categories
- Top customers by revenue
- Regional performance
- Payment status and outstanding amounts

## Tools Used

- SQL Server for database design and analysis queries
- Power BI for dashboarding and data visualization
- DAX for KPI measures
- CSV files for easy import into Power BI

## Folder Structure

```text
data/
  customers.csv
  products.csv
  regions.csv
  orders.csv
  order_details.csv
  payments.csv
sql/
  01_schema.sql
  02_sample_data.sql
  03_analysis_queries.sql
powerbi/
  dax_measures.md
  dashboard_design.md
```

## Business Questions

1. What is the total revenue and total profit?
2. Which products generate the highest revenue?
3. Which product categories perform best?
4. Which customers contribute the most sales?
5. Which regions have the strongest sales performance?
6. How do monthly sales change over time?
7. What amount is still unpaid?

## How to Use

### Option 1: SQL Server

1. Create a SQL Server database using `sql/01_schema.sql`.
2. Insert sample records using `sql/02_sample_data.sql`.
3. Run `sql/03_analysis_queries.sql` to view business insights.
4. Connect Power BI to SQL Server.
5. Create the dashboard using the guide in `powerbi/dashboard_design.md`.

### Option 2: Power BI CSV Import

1. Open Power BI Desktop.
2. Import all CSV files from the `data/` folder.
3. Create relationships between the tables.
4. Add the DAX measures from `powerbi/dax_measures.md`.
5. Build the report pages from `powerbi/dashboard_design.md`.

## Data Model

- `Customers` connects to `Orders` by `CustomerID`
- `Regions` connects to `Orders` by `RegionID`
- `Orders` connects to `OrderDetails` by `OrderID`
- `Products` connects to `OrderDetails` by `ProductID`
- `Orders` connects to `Payments` by `OrderID`

## Portfolio Skills Demonstrated

- Relational database design
- SQL joins, aggregations, grouping, and date analysis
- Sales KPI reporting
- Power BI data modeling
- DAX measures
- Dashboard planning and business storytelling

