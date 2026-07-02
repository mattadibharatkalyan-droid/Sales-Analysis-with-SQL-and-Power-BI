USE SalesAnalytics;
GO

INSERT INTO dbo.Customers (CustomerID, CustomerName, Segment, City, Country) VALUES
(1, 'Apex Retail Group', 'Corporate', 'Bangalore', 'India'),
(2, 'Nova Home Stores', 'Retail', 'Hyderabad', 'India'),
(3, 'BluePeak Traders', 'Wholesale', 'Chennai', 'India'),
(4, 'Urban Market Hub', 'Retail', 'Mumbai', 'India'),
(5, 'Bright Office Solutions', 'Corporate', 'Pune', 'India'),
(6, 'Metro Supplies Co.', 'Wholesale', 'Delhi', 'India');

INSERT INTO dbo.Regions (RegionID, RegionName, SalesManager) VALUES
(1, 'South', 'Anita Rao'),
(2, 'West', 'Rohit Mehta'),
(3, 'North', 'Priya Sharma'),
(4, 'East', 'Sanjay Das');

INSERT INTO dbo.Products (ProductID, ProductName, Category, UnitCost, UnitPrice) VALUES
(1, 'Office Chair', 'Furniture', 4200.00, 6500.00),
(2, 'Standing Desk', 'Furniture', 9500.00, 14500.00),
(3, 'Laptop Bag', 'Accessories', 800.00, 1500.00),
(4, 'Wireless Mouse', 'Electronics', 450.00, 950.00),
(5, 'LED Monitor', 'Electronics', 7200.00, 11200.00),
(6, 'Notebook Pack', 'Stationery', 120.00, 250.00),
(7, 'Printer Paper Box', 'Stationery', 900.00, 1550.00),
(8, 'USB-C Hub', 'Electronics', 1100.00, 2100.00);

INSERT INTO dbo.Orders (OrderID, OrderDate, CustomerID, RegionID, OrderStatus) VALUES
(1001, '2026-01-08', 1, 1, 'Completed'),
(1002, '2026-01-18', 2, 1, 'Completed'),
(1003, '2026-02-04', 3, 1, 'Completed'),
(1004, '2026-02-22', 4, 2, 'Processing'),
(1005, '2026-03-06', 5, 2, 'Completed'),
(1006, '2026-03-21', 6, 3, 'Completed'),
(1007, '2026-04-10', 1, 1, 'Completed'),
(1008, '2026-04-25', 3, 4, 'Processing'),
(1009, '2026-05-09', 2, 1, 'Completed'),
(1010, '2026-05-28', 4, 2, 'Completed'),
(1011, '2026-06-12', 5, 2, 'Completed'),
(1012, '2026-06-24', 6, 3, 'Processing');

INSERT INTO dbo.OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, DiscountRate) VALUES
(1, 1001, 1, 8, 0.05),
(2, 1001, 4, 15, 0.00),
(3, 1002, 3, 20, 0.10),
(4, 1002, 6, 60, 0.00),
(5, 1003, 2, 5, 0.05),
(6, 1003, 5, 7, 0.08),
(7, 1004, 7, 18, 0.00),
(8, 1004, 8, 10, 0.03),
(9, 1005, 5, 12, 0.06),
(10, 1005, 4, 25, 0.00),
(11, 1006, 1, 10, 0.08),
(12, 1006, 6, 80, 0.00),
(13, 1007, 2, 4, 0.04),
(14, 1007, 8, 14, 0.05),
(15, 1008, 3, 35, 0.10),
(16, 1008, 7, 22, 0.02),
(17, 1009, 5, 9, 0.05),
(18, 1009, 4, 30, 0.00),
(19, 1010, 1, 6, 0.06),
(20, 1010, 2, 3, 0.05),
(21, 1011, 5, 15, 0.07),
(22, 1011, 8, 18, 0.04),
(23, 1012, 6, 100, 0.00),
(24, 1012, 7, 25, 0.03);

INSERT INTO dbo.Payments (PaymentID, OrderID, PaymentDate, PaymentMethod, PaymentAmount, PaymentStatus) VALUES
(1, 1001, '2026-01-12', 'Bank Transfer', 63512.50, 'Paid'),
(2, 1002, '2026-01-24', 'Card', 40500.00, 'Paid'),
(3, 1003, '2026-02-10', 'Bank Transfer', 132796.00, 'Paid'),
(4, 1004, NULL, 'Bank Transfer', 18000.00, 'Partial'),
(5, 1005, '2026-03-12', 'Bank Transfer', 154060.00, 'Paid'),
(6, 1006, '2026-03-28', 'Cheque', 78200.00, 'Paid'),
(7, 1007, '2026-04-16', 'Bank Transfer', 82724.00, 'Paid'),
(8, 1008, NULL, 'Bank Transfer', 25000.00, 'Partial'),
(9, 1009, '2026-05-15', 'Card', 128730.00, 'Paid'),
(10, 1010, '2026-06-02', 'Bank Transfer', 79140.00, 'Paid'),
(11, 1011, '2026-06-18', 'Bank Transfer', 203118.00, 'Paid'),
(12, 1012, NULL, 'Bank Transfer', 0.00, 'Pending');

