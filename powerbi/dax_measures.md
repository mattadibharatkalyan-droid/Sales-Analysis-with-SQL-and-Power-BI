# Power BI DAX Measures

Create these measures after importing the CSV files or connecting Power BI to SQL Server.

## Core Measures

```DAX
Revenue =
SUMX(
    OrderDetails,
    OrderDetails[Quantity]
        * RELATED(Products[UnitPrice])
        * (1 - OrderDetails[DiscountRate])
)

Total Cost =
SUMX(
    OrderDetails,
    OrderDetails[Quantity] * RELATED(Products[UnitCost])
)

Profit = [Revenue] - [Total Cost]

Profit Margin % =
DIVIDE([Profit], [Revenue], 0)

Quantity Sold =
SUM(OrderDetails[Quantity])

Total Orders =
DISTINCTCOUNT(Orders[OrderID])

Average Order Value =
DIVIDE([Revenue], [Total Orders], 0)

Paid Amount =
SUM(Payments[PaymentAmount])

Outstanding Amount =
[Revenue] - [Paid Amount]
```

## Time Measures

```DAX
Revenue MTD =
TOTALMTD([Revenue], Orders[OrderDate])

Revenue YTD =
TOTALYTD([Revenue], Orders[OrderDate])
```

## Useful Calculated Columns

```DAX
Order Month =
FORMAT(Orders[OrderDate], "YYYY-MM")

Payment Status Group =
SWITCH(
    TRUE(),
    Payments[PaymentStatus] = "Paid", "Paid",
    Payments[PaymentStatus] = "Partial", "Partially Paid",
    "Pending"
)
```

