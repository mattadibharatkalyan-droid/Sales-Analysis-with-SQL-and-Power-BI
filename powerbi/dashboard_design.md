# Power BI Dashboard Design

## Data Model Relationships

Create these relationships:

- `Customers[CustomerID]` to `Orders[CustomerID]`
- `Regions[RegionID]` to `Orders[RegionID]`
- `Orders[OrderID]` to `OrderDetails[OrderID]`
- `Products[ProductID]` to `OrderDetails[ProductID]`
- `Orders[OrderID]` to `Payments[OrderID]`

Use single-direction filtering from dimension tables to fact tables.

## Page 1: Sales Overview

Recommended visuals:

- KPI card: Revenue
- KPI card: Profit
- KPI card: Profit Margin %
- KPI card: Quantity Sold
- Line chart: Revenue by Order Month
- Column chart: Revenue by Region
- Donut chart: Revenue by Category
- Table: OrderID, CustomerName, Revenue, Paid Amount, Outstanding Amount

Slicers:

- OrderDate
- RegionName
- Category
- Segment

## Page 2: Product Performance

Recommended visuals:

- Bar chart: Revenue by ProductName
- Bar chart: Profit by ProductName
- Matrix: Category and ProductName with Revenue, Profit, Quantity Sold
- KPI card: Best Category by Revenue

## Page 3: Customer and Region Analysis

Recommended visuals:

- Bar chart: Revenue by CustomerName
- Bar chart: Revenue by Segment
- Map or filled map: Revenue by City or RegionName
- Table: CustomerName, Segment, Total Orders, Revenue, Profit

## Page 4: Payment Analysis

Recommended visuals:

- KPI card: Paid Amount
- KPI card: Outstanding Amount
- Donut chart: PaymentStatus
- Table: OrderID, PaymentMethod, PaymentStatus, PaymentAmount

## Design Tips

- Use blue for revenue, green for profit, and amber/red for outstanding payments.
- Place KPI cards at the top of each page.
- Keep slicers on the left side or top row.
- Use consistent number formatting for currency and percentages.

