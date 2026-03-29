/*
					 SQL Project: Retail Store Procedure System (RSPS)
 =======================================================================================

Table of Contents: DDL
	* DDL_Part01: Create A Database
	* DDL_Part02: Create Tables with Column Definition Related to The Project
	* DDL_Part03: Alter, Drop and Modify Tables & Columns
	* DDL_Part04: Create Clustered & NonClustered Index 
	* DDL_Part05: Create A View & Alter View
	* DDL_Part06: Create Stored Procedure & Alter Stored Procedure
	* DDL_Part07: Create Function (Scalar, Simple Table Valued, Multi-statement Table Valued) & Alter Function
	* DDL_Part08: Create Trigger (For/After Trigger)
	* DDL_Part09: Create Trigger (Instead of Trigger)

==========================DDL_Part 1 =========================================
		Check Database Existence & Create Database with Attributes
=============================================================================
*/

USE master
GO

IF EXISTS(SELECT NAME FROM Sys.Databases WHERE NAME='RSPS')
BEGIN
DROP DATABASE RSPS
END
GO

CREATE DATABASE RSPS
ON PRIMARY
(   
   Name='RSPS_Data_File',
   Filename='C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\RSPS_Data_File.mdf',
   Size=20mb,
   Maxsize=60mb,
   Filgrowth=5%

)
LOG ON
(
   Name='RSPS_Log_File',
   Filename='C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\RSPS_Log_File.ldf',
   Size=2mb,
   Maxsize=10mb,
   Filgrowth=2mb 
)
GO

USE RSPS
GO

/*
===============================DDL_Part 2 ===============================
		          Create Tables with Column Definition 
=======================================================================
---------- Table with IDENTITY, PRIMARY KEY & nullability CONSTRAINT ---
*/
------USE RSPS

CREATE TABLE Customers -----Customer Information---
(
    CustomerID INT IDENTITY PRIMARY KEY,
    CustomerName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(50) UNIQUE,
    Address NVARCHAR(100)
);
GO

CREATE TABLE Productss -----Products Information--
(
    ProductID INT IDENTITY PRIMARY KEY,
    ProductName NVARCHAR(50) NOT NULL,
    Category NVARCHAR(50),
    Price MONEY NOT NULL,
    Stock INT DEFAULT 0
);
GO

CREATE TABLE Orders ------order Information--
(
    OrderID INT IDENTITY PRIMARY KEY ,
    ProductID INT,
    OrderQuantity INT,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    ExpectedDelivery DATE,
    FOREIGN KEY (ProductID) REFERENCES Productss(ProductID)
);
Go
---------------- Table With Primary Key , Foreign Key & Default Constraint --------------
CREATE TABLE OrderItems
(
    OrderItemID INT IDENTITY PRIMARY KEY,
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Productss(ProductID),
    Quantity INT NOT NULL,
    UnitPrice MONEY NOT NULL,
	discountPercent FLOAT DEFAULT .05
);
GO

CREATE TABLE Sales -------Salse Table---
(
    SaleID INT IDENTITY PRIMARY KEY NONCLUSTERED,
    ProductID INT,
    CustomerID INT,
    Quantity INT,
    SaleDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (ProductID) REFERENCES Productss(ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
GO

CREATE TABLE Gender -----------Type of Customer---
(
    GenderID INT IDENTITY PRIMARY KEY,  
    GenderName NVARCHAR(20) NOT NULL  
);
GO
/*
=============================DDL_Part 3 ============================
		          Alter, Drop And Modify Tables & Columns
====================================================================
*/
  ---------------- Alter Table Schema--------------
    ALTER TABLE Productss
    ADD ReorderLevel INT DEFAULT 10,
        BasePrice MONEY;
--------------- Update Column Definition --------------
  ALTER TABLE  Orders_Info
  ALTER COLUMN OrderDate DATE NOT NULL
 GO
 ------------- Add Column With Default Constraint --------
  ALTER TABLE OrderItems
  ADD UnitPrice MONEY DEFAULT 0.00
GO

---------------- Drop Column --------------
ALTER TABLE Productss
DROP COLUMN  ProductName
GO
--------------Drop table------
IF OBJECT_ID('Productss')IS NOT NULL
DROP TABLE Productss
GO
/*
=================================DDL_Part 4  =========================
		          Create Clustered And Nonclustered Index
=========================================================================
*/
--------Clustered index------------
CREATE CLUSTERED INDEX IX_Sales_SaleDate
ON Sales(SaleDate);
Go

-- NonClustered Index----
CREATE NONCLUSTERED INDEX IX_OrderItems
ON OrderItems
(
   OrderID,
   ProductID
)
GO
/*
============================ DDL_Part 5 ==============================
						 Create A View & Alter View
=======================================================================
*/
------Create A view----
CREATE VIEW View_OrderDetails AS
SELECT OrderID,ProductID,(Quantity * UnitPrice) AS TotalPrice
FROM OrderItems;
GO
---create a view  WITH ENCRYPTION-----
CREATE VIEW dbo.vw_SalesEncrypted
WITH ENCRYPTION
AS
SELECT 
        SaleID ,
        ProductID ,
        CustomerID ,
        Quantity ,
        SaleDate,
        TotalAmount

 FROM Sales
 GO
 ----------create a view  WITH Schemabinding----
 CREATE VIEW  dbo.VW_OrderItems
 WITH SCHEMABINDING
 AS
 SELECT 
     OrderItemID,
	 OrderID,
	 ProductID, 
    Quantity, 
    UnitPrice,
	discountPercent 
FROM dbo.OrderItems
GO
--create a view for today gym package sales information WITH ENCRYPTION, SCHEMABINDING & WITH CHECK OPTION
CREATE VIEW V_OrderItems
WITH ENCRYPTION, SCHEMABINDING
AS
SELECT OrderID,ProductID, Quantity,UnitPrice
FROM dbo.OrderItems
Where UnitPrice>100
WITH CHECK OPTION
GO
---------------- Alter View --------------
ALTER VIEW V_OrderItems
AS
SELECT OrderID,ProductID, Quantity,UnitPrice 
FROM OrderItems
GO
/*
===================================DDL_Part 6 =====================
							 Stored Procedure
===================================================================
*/
-----------Create Sp --------
CREATE PROC spGetAllProducts        
AS
SELECT * FROM Products;
GO
-----Stored Procedure For Insert Data Using Parameter----
CREATE PROC spAddCustomer          
    @CustomerName NVARCHAR(50),
    @Email NVARCHAR(50),
    @Phone NVARCHAR(20),
    @Address NVARCHAR(100)
AS
INSERT INTO Customers (CustomerName, Email, Address)
VALUES (@CustomerName, @Email, @Phone, @Address);
GO

------Stored Procedure For Insert Data With Output Parameter-------
CREATE PROC spPlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT
AS
BEGIN
    DECLARE @Price MONEY;
    SELECT @Price = Price FROM Products WHERE ProductID = @ProductID;

    DECLARE @OrderID INT;
    INSERT INTO Orders (CustomerID) VALUES (@CustomerID);
    SET @OrderID = SCOPE_IDENTITY();

    INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
    VALUES (@OrderID, @ProductID, @Quantity, @Price);
END;
GO
-----------place order----
CREATE PROC spPlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT
AS
BEGIN
    DECLARE @Price MONEY;
    SELECT @Price = Price FROM Products WHERE ProductID = @ProductID;

    DECLARE @OrderID INT;
    INSERT INTO Orders (CustomerID) VALUES (@CustomerID);
    SET @OrderID = SCOPE_IDENTITY();

    INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
    VALUES (@OrderID, @ProductID, @Quantity, @Price);
END;
---------------- Stored Procedure For Update Data --------------
CREATE PROC spUpdateCustomer
    @CustomerID INT,
    @Phone NVARCHAR(20),
    @Address NVARCHAR(100)
AS
UPDATE Customers
SET Phone = @Phone, Address = @Address
WHERE CustomerID = @CustomerID;
GO
SELECT * FROM Customers;                    -- Test
GO
------Stored Procedure For Delete Table Dat------
CREATE PROC spDeleteProduct
    @ProductID INT
AS
DELETE FROM Products WHERE ProductID = @ProductID;
GO
---------------- Alter Stored Procedure --------------
ALTER PROC spDeleteProduct
    @ProductID INT
AS
BEGIN
    DELETE FROM OrderItems WHERE ProductID = @ProductID;    
    DELETE FROM Products WHERE ProductID = @ProductID; 
END;
GO
/*
==========================DDL_Part 7  ======================
								 Function
=============================================================
*/
---------------- A Scalar Function --------------

CREATE FUNCTION dbo.CalculateSalesTotal (@ProductID AS INT)
RETURNS MONEY
AS
BEGIN
     DECLARE @TotalAmount MONEY;
	 SELECT @TotalAmount=sum(TotalAmount)
	 From dbo.Sales
	 Where ProductID=@ProductID;
	 RETURN ISNULL(@TotalAmount, 0);
	 END;

------Table Funcation-------
CREATE FUNCTION fnSalesSummery(@year INT, @month INT)
RETURNS TABLE
AS
RETURN
(
    SELECT 
		SUM(UnitPrice * Quantity) AS [Total Sales],
        SUM(UnitPrice * Quantity * discountPercent) AS [Total Discount],
        SUM(UnitPrice * Quantity * (1 - discountPercent)) AS [Net Amount]
    FROM OrderItems oi
    JOIN Orders o ON oi.OrderID = o.OrderID
    WHERE YEAR(o.OrderDate) = @year AND MONTH(o.OrderDate) = @month
);
GO
-------Multi statement Function-----

CREATE FUNCTION dbo.fn_GetOrderDetailsWithDiscount()
RETURNS @OrderReport TABLE 
(
    OrderID INT,
    ProductName NVARCHAR(50),
    OrderQty INT,
    UnitPrice MONEY,
    DiscountPercent FLOAT,
    GrossTotal MONEY,
    DiscountAmount AS (GrossTotal * DiscountPercent),
    NetTotal AS (GrossTotal - (GrossTotal * DiscountPercent))
)
AS
BEGIN
    INSERT INTO @OrderReport (OrderID, ProductName, OrderQty, UnitPrice, DiscountPercent, GrossTotal)
    SELECT 
        O.OrderID,
        P.ProductName,
        OI.Quantity,
        OI.UnitPrice,
        OI.discountPercent,
        (OI.Quantity * OI.UnitPrice) 
    FROM Orders O
    INNER JOIN OrderItems OI ON O.OrderID = OI.OrderID
    INNER JOIN Productss P ON OI.ProductID = P.ProductID;
    RETURN;
END;
GO
/*
=======================================DDL_Part 8 =======================
							For/After Trigger
=========================================================================
*/
----Creating trigger----
CREATE TRIGGER trGenderInsert
ON Gender
FOR INSERT
AS
BEGIN
    PRINT 'Trigger Fired: Insert not allowed.';
    ROLLBACK TRANSACTION;
END;
GO
---------------- An After/For Trigger For Insert, Update--------------
CREATE TRIGGER trAfterOrderItemInsert
ON OrderItems
AFTER INSERT
AS
BEGIN
    DECLARE @pid INT, @qty INT;
    SELECT @pid = ProductID, @qty = Quantity FROM inserted;

    UPDATE Products
    SET Stock = Stock - @qty
    WHERE ProductID = @pid;
END;
GO
------An After/For Trigger For Insert, Update,delete-----
CREATE TRIGGER trAfterOrderItemDelete
ON OrderItems
AFTER DELETE
AS
BEGIN
    DECLARE @pid INT, @qty INT;
    SELECT @pid = ProductID, @qty = Quantity FROM deleted;

    UPDATE Products
    SET Stock = Stock + @qty
    WHERE ProductID = @pid;
END;
GO
/*
==============================DDL_ Part 9 ==========================
							Instead Of Trigger
======================================================================
*/
---------------- An Instead Of Trigger On View --------------
CREATE OR ALTER TRIGGER trViewInsteadInsert
ON V_membership_info
INSTEAD OF INSERT
AS
BEGIN
    INSERT INTO Sales (ProductID, CustomerID, Quantity, TotalAmount)
    SELECT i.ProductID, i.CustomerID, i.Quantity, i.TotalAmount 
    FROM  inserted i;
END;
GO
