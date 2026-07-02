CREATE DATABASE SalesAnalytics;
GO

USE SalesAnalytics;
GO

CREATE TABLE dbo.Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Segment VARCHAR(50) NOT NULL,
    City VARCHAR(60) NOT NULL,
    Country VARCHAR(60) NOT NULL
);

CREATE TABLE dbo.Regions (
    RegionID INT PRIMARY KEY,
    RegionName VARCHAR(60) NOT NULL,
    SalesManager VARCHAR(100) NOT NULL
);

CREATE TABLE dbo.Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(60) NOT NULL,
    UnitCost DECIMAL(10, 2) NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL
);

CREATE TABLE dbo.Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE NOT NULL,
    CustomerID INT NOT NULL,
    RegionID INT NOT NULL,
    OrderStatus VARCHAR(30) NOT NULL CHECK (OrderStatus IN ('Completed', 'Processing', 'Cancelled')),
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID),
    CONSTRAINT FK_Orders_Regions FOREIGN KEY (RegionID) REFERENCES dbo.Regions(RegionID)
);

CREATE TABLE dbo.OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    DiscountRate DECIMAL(5, 2) NOT NULL,
    CONSTRAINT FK_OrderDetails_Orders FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID)
);

CREATE TABLE dbo.Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    PaymentDate DATE NULL,
    PaymentMethod VARCHAR(40) NOT NULL,
    PaymentAmount DECIMAL(12, 2) NOT NULL,
    PaymentStatus VARCHAR(30) NOT NULL CHECK (PaymentStatus IN ('Paid', 'Partial', 'Pending')),
    CONSTRAINT FK_Payments_Orders FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID)
);

