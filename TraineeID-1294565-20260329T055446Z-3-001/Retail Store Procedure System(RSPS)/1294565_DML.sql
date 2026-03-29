--*
				 --SQL Project: Retail Store Procedure System (RSPS)

--=========================================================================================
--Table of Contents: DML
----  *  DML_Part 01: INSERT DATA USING INSERT INTO KEYWORD
--    * DML_Part 02: INSERT DATA THROUGH STORED PROCEDURE WITH AN OUTPUT PARAMETER ,Update,Delete
--    * DML_Part 03: STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR
--    * DML_Part 04: RETRIEVE DATA USING FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED)
--    * DML_Part 05: TEST TRIGGER (FOR/AFTER TRIGGER ON TABLE, INSTEAD OF TRIGGER ON TABLE & VIEW)
--    * DML_Part 6.01: SELECT FROM TABLE
--    * DML_Part 6.02: SELECT FROM VIEW
--    * DML_Part 6.03: SELECT INTO
--    * DML_Part 6.04: IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE
--    * DML_Part 6.05: INNER JOIN WITH GROUP BY CLAUSE
--    * DML_Part 6.06: OUTER JOIN
--    * DML_Part 6.07: CROSS JOIN
--    * DML_Part 6.08: TOP CLAUSE WITH TIES
--    * DML_Part 6.09: DISTINCT
--    * DML_Part 6.10: COMPARISON, LOGICAL(AND OR NOT) & BETWEEN OPERATOR
--    * DML_Part 6.11: LIKE, IN, NOT IN, OPERATOR & IS NULL CLAUSE
--    * DML_Part 6.12: OFFSET FETCH
--    * DML_Part 6.13: UNION
--    * DML_Part 6.14: AGGREGATE FUNCTIONS
--    * DML_Part 6.15: GROUP BY & HAVING CLAUSE
--    * DML_Part 6.16: ROLLUP & CUBE OPERATOR
--    * DML_Part 6.17: GROUPING SETS
--    * DML_Part 6.18: EXISTS
--    * DML_Part 6.19: CTE
--    * DML_Part 6.20: MERGE
--    * DML_Part 6.21: CASE
--    * DML_Part 6.22: WHILE
--    * DML_Part 6.23: GROUPING FUNCTION
--    * DML_Part 6.24: RANKING FUNCTION
--    * DML_Part 6.25: IF ELSE & PRINT
--    * DML_Part 6.26: TRY CATCH
    --* DML_Part 6.27: TRANSACTION WITH SAVE POINT

/*
============================== DML Part 01  ==============================
					INSERT DATA USING INSERT INTO KEYWORD
==========================================================================
*/

USE RSPS
GO

INSERT INTO Gender VALUES('Male'),('Female'),('Other')
GO
SELECT * FROM Gender
GO

INSERT INTO  Customers
VALUES ('Rakib','rakib@gmail.com','Dhaka'),
       ('Imran','imran@gmail.com','Dhaka'),
	   ('Karim','karim@gmail.com','Barishal'),
	   ('Sopon','sopon@gmail.com','Rangpur'),
	   ('Kalam','kalam@gmail.com','Dinajpur'),
	   ('Jamal','jamal@gmail.com','Khulna'),
	   ('Asraf','asraf@gmail.com','sylhet'),
	   ('Naim','naim@gmail.com','Barishal'),
	   ('Rahim','rahim@gmail.com','Khulna'),
	   ('Anas','anas@gmail.com','Rangpur'),
	   ('Saif','saif@gmail.com','Sylhet'),
	   ('Robin','robin@gmail.com','Rajsahi'),
	   ('Monir','monir@gmail.com','Barishal');
GO
SELECT*FROM Customers
GO

INSERT INTO Productss 
VALUES('HDD', 'Electronics', 5000, 50),
      ('SDD', 'Electronics', 4000, 150),
      ('USB', 'Accessories', 3000, 0),
      ('CPU', 'Accessories', 2000, 50),
      ('Apple', 'Electronics', 150000, 4),
      ('Dell', 'Electronics', 50000, 8),
      ('LG', 'Accessories', 45000, 75),
      ('Samsung', 'Electronics', 65000, 10),
      ('Konka', 'Accessories', 100000, 35),
	  ('Nakia', 'Electronics', 45000, 15),
	  ('Sony', 'Accessories', 45000, 17);
GO
SELECT*FROM Productss
GO
--============== Insert data by specifying column name ============--
INSERT INTO Orders(ProductID,OrderQuantity,ExpectedDelivery)
VALUES(101, 5, '2027-05-30'),
      (102,7,'2026-03-31'),
	  (103,10,'2026-05-30'),
	  (104,9,'2025-06-30'),
	  (105,9,'2027-08-30'),
	  (106,9,'2026-06-30'),
	  (107,9,'2025-02-30');
GO
SELECT*FROM Orders
GO

INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
VALUES(3, 103, 10, 250),
      (1, 101, 2, 500),
      (1, 102, 1, 1200), 
      (2, 105, 5, 300),
	  (2, 106, 3, 350),
	  (4, 105, 2, 500),
	  (1, 108, 3, 250),
	  (2, 107, 5, 375),
	  (3, 105, 1, 550),
	  (5, 107, 7, 700);
GO
SELECT*FROM OrderItems
GO
--============== Insert data by 3NF table ============--
INSERT INTO Sales 
VALUES (1, 10, 2, 1500), 
       (2, 12, 1, 500),  
       (1, 15, 5, 3750),
	   (3, 9, 7, 4000),
	   (4, 11, 5, 3600),
	   (2, 8, 3, 5000),
	   (5, 9 , 12, 4500),
	   (6, 13, 11, 1500),
	   (3, 4, 2, 1000),
	   (4, 7, 9, 3000),
	   (7, 9, 15, 1600),
	   (5, 1, 4, 2100),
	   (3, 4, 5 ,1700);
GO
SELECT*FROM Sales
  
  /*
==============================  DML_Part 2  ==============================
  INSERT DATA THROUGH STORED PROCEDURE WITH AN OUTPUT PARAMETER ,Update,Delete
=======================================================================
*/

EXEC spAddCustomer 'Mili', 'mili@gmail.com', 'Sylhet'
EXEC spAddCustomer 'Mariam', 'mariam@gmail.com', 'Dhaka'
EXEC spAddCustomer 'Kulsum', 'kulsum@gmail.com', 'Barishal'

SELECT*FROM Customer
GO
--============== INSERT CustomerId Return =========
DECLARE @NewID INT;
EXEC @NewID = spCustomerInsertWithReturn
    'Rafi', 'rafi@gmail.com', 'Kaligonj';
PRINT 'New Customer Inserted with ID: ' + CAST(@NewID AS NVARCHAR(10));
GO
--=======Update data===
EXEC spUpdateCustomer 1, 'Nilphamary';
EXEC spUpdateCustomer 2, 'Dinajpur';
EXEC spUpdateCustomer 5,'Dhaka';

SELECT*FROM Customer
GO
--==========Delete data========
EXEC spDeleteProduct 5;
EXEC spDeleteProduct 1;
GO
SELECT*FROM Products
/*
==============================  DML_Part 3 ==============================
    STORED PROCEDURE WITH TRY CATCH AND RAISE ERROR
=======================================================================
*/CREATE PROCEDURE  Orders
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        -- Example operation
        INSERT INTO  Orders (ProductID,OrderQuantity , ExpectedDelivery)
        VALUES (102, 7, '2026-03-31');
        
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'An error occurred: ' + ERROR_MESSAGE();
    END CATCH;
END;
GO
/*
==============================  DML_Part 04  ==============================
    RETRIEVE DATA USING FUNCTION(SCALAR, SIMPLE TABLE VALUED, MULTISTATEMENT TABLE VALUED)
=======================================================================
*/
-- Retrieve data using scalar function
SELECT dbo.CalculateSalesTotal(5)AS Totalamount;
GO

-- Retrieve data using simple table-valued function

SELECT * FROM dbo.fnSalesSummery(2024, 5);
GO
-- Retrieve data using multi-statement table-valued function

SELECT * FROM dbo.fn_GetOrderDetailsWithDiscount();
GO
/*
==============================  DML_Part 05  ==============================
    TEST TRIGGER (FOR/AFTER TRIGGER ON TABLE, INSTEAD OF TRIGGER ON TABLE & VIEW)
=======================================================================
*/
-- Test the AFTER INSERT trigger

INSERT INTO Gender (GenderName) 
VALUES ('Female');

-- Test the INSTEAD OF INSERT trigger
INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
VALUES (1, 1, 2, 500);

-- Test the INSTEAD OF DELETE trigger

DELETE FROM OrderItems WHERE OrderItemID = 1;
Go
/*
==============================  DML_Part 6.01  ==============================
    SELECT FROM TABLE
=======================================================================
*/
-- Select data from Customer table
SELECT*FROM Customer;
GO
/*
==============================  DML_Part 7.02  ==============================
    SELECT FROM VIEW
=======================================================================
*/
-- Select data from V_OrderItems
SELECT * FROM V_OrderItems;
GO
/*
==============================  DML_Part 6.03  ==============================
    SELECT INTO
=======================================================================
*/
-- Select into a new table from Customer
SELECT CustomerID, CustomerName INTO lessCustomer FROM Customer;
GO
/*
==============================  DML_Part 6.04  ==============================
    IMPLICIT JOIN WITH WHERE BY CLAUSE, ORDER BY CLAUSE
=======================================================================
*/
-- Implicit join example
SELECT CustomerName, ProductName
FROM Customer,Productss
WHERE Customer.productID = Productss.ProductID
ORDER BY CustomerName;
GO
/*
==============================  DML_Part 6.05  ==============================
    INNER JOIN WITH GROUP BY CLAUSE
=======================================================================
*/
-- Inner join with group by
SELECT p.productName, COUNT(o.OrderId) AS ordercount
FROM Orders 
INNER JOIN Productss p ON p.OrderID = o.OrderID
GROUP BY p.ProductName;
GO
/*
==============================  DML_Part 6.06  ==============================
    OUTER JOIN
=======================================================================
*/
-- Outer join example
SELECT c.CustomerName,p.ProductName
FROM Customer c
LEFT OUTER JOIN productss ON c.ProductID = p.ProductID;
GO
/*
==============================  DML_Part 6.07  ==============================
    CROSS JOIN
=======================================================================
*/
-- Cross join example
SELECT c.CustomerName,p.ProductName
FROM Customer c
CROSS JOIN Productss p;
GO
/*
==============================  DML_Part 6.08  ==============================
    TOP CLAUSE WITH TIES
=======================================================================
*/
-- Select top 2 products with order
SELECT TOP 2 WITH TIES ProductName
FROM Productss
ORDER BY ProductName;
GO
/*
==============================  DML_Part 6.09  ==============================
    DISTINCT
=======================================================================
*/
-- Select distinct  names
SELECT DISTINCT CustomerName
FROM Customer;
GO
/*
==============================  DML_Part 6.10  ==============================
    COMPARISON, LOGICAL(AND OR NOT) & BETWEEN OPERATOR
=======================================================================
*/
-- Comparison and logical operators
SELECT CustomerName
FROM Customer
WHERE CustomerID BETWEEN 1 AND 2
AND CustomerName LIKE 'J%';
GO
/*
==============================  DML_Part 6.11  ==============================
    LIKE, IN, NOT IN, OPERATOR & IS NULL CLAUSE
=======================================================================
*/
-- Using LIKE, IN, NOT IN, and IS NULL
SELECT CustomerName
FROM Customer
WHERE CustomerName LIKE 'J%'
AND CustomerID IN (1, 2)
AND CustomerID NOT IN (3)
AND CustomerName IS NOT NULL;
GO
/*
==============================  DML_Part 6.12  ==============================
    OFFSET FETCH
=======================================================================
*/
-- Offset fetch example
SELECT ProductName
FROM Productss
ORDER BY ProductName
OFFSET 0 ROWS
FETCH NEXT 5 ROWS ONLY;
GO
/*
==============================  DML_Part 6.13  ==============================
    UNION
=======================================================================
*/
-- Union example
SELECT Customername FROM Customer
UNION
SELECT ProductName FROM Productss;
GO
/*
==============================  DML_Part 6.14  ==============================
    AGGREGATE FUNCTIONS
=======================================================================
*/
-- Aggregate functions example
SELECT COUNT(*) AS TotalAmount, AVG(SaleID) AS AvgSalesID
FROM Sales;
GO
/*
==============================  DML_Part 6.15  ==============================
    GROUP BY & HAVING CLAUSE
=======================================================================
*/
-- Group by and having clause
SELECT SaleID, COUNT(*) AS SalesCount
FROM Sales
GROUP BY SaleID
HAVING COUNT(*) > 1;
GO
/*
==============================  DML_Part 6.16 ==============================
    ROLLUP & CUBE OPERATOR
=======================================================================
*/
-- Rollup example
SELECT SaleID, COUNT(*) AS Salecount
FROM Sales
GROUP BY ROLLUP(SaleID);
GO

-- Cube example
SELECT SaleID, COUNT(*) AS Salecount
FROM Sales
GROUP BY CUBE(SaleID);
GO
/*
==============================  DML_Part 6.17  ==============================
    GROUPING SETS
=======================================================================
*/
-- Grouping sets example
SELECT saleID, COUNT(*) AS  Salecount
FROM Sales
GROUP BY GROUPING SETS ((SaleID), ());
GO
/*
==============================  DML_Part 6.18  ==============================
    EXISTS
=======================================================================
*/
-- Exists example
SELECT CustomerName
FROM Customer
WHERE EXISTS (SELECT 1 FROM Productss WHERE Productss.ProductID = Customer.ProductID);
GO
/*
==============================  DML_Part 6.19  ==============================
    CTE
=======================================================================
*/
-- Common Table Expression (CTE) example
WITH CustomerCTE AS
(
    SELECT CustomerName, ROW_NUMBER() OVER (ORDER BY CustomerID) AS CustomerNo
    FROM Customer
)
SELECT * FROM  CustomerCTE;
GO
/*
==============================  DML_Part 6.20  ==============================
    MERGE
=======================================================================
*/
-- Create the purchase table
CREATE TABLE dbo.purchase (
    purchaseID INT PRIMARY KEY,
    ProductNames VARCHAR(50) NOT NULL
);
GO

-- Insert data into purchase table
INSERT INTO dbo.Purchase (purchaseID,ProductNames)
VALUES (1, 'Rice'), (2, 'Vegetables');
GO

-- Create the Category  table
CREATE TABLE dbo.Categories  (
     purchaseID INT PRIMARY KEY,
     ProductNames VARCHAR(50)
);
GO

-- Insert sample data into CategoryName table
INSERT INTO dbo.Categories (purchaseID, ProductNames)
VALUES 
    (3, 'Fruits'),
    (4, 'Groceries'),
    (5, 'Vegetables'),
    (6, 'Rice');
GO
-- Perform the MERGE operation 
MERGE INTO dbo.purchase AS target
USING dbo.Categories AS source
ON target.purchaseID = source.purchaseID 
WHEN MATCHED THEN
    UPDATE SET target.ProductNames = source.ProductNames
WHEN NOT MATCHED BY TARGET THEN
    INSERT (purchaseID,ProductNames)
    VALUES (source.purchaseID, source.ProductNames)
WHEN NOT MATCHED BY SOURCE THEN
    DELETE;
GO
-- Show contents of the purchase table after the MERGE operation
SELECT * FROM dbo.Purchase;
GO

-- Show contents of Source table
SELECT * FROM dbo.Categories;
GO
/*
==============================  DML_Part 6.21  ==============================
    CASE
=======================================================================
*/
-- CASE example
SELECT CustomerName,
    CASE 
        WHEN CustomerID = 1 THEN 'Best'
        WHEN CustomerID = 2 THEN 'Better'
        ELSE 'Other Customer'
    END AS customerDescription
FROM Customer;
GO
/*
==============================  DML_Part 6.22  ==============================
    WHILE
=======================================================================
*/
-- WHILE loop example
DECLARE @CustomerID INT = 1;
WHILE @CustomerID <= 5
BEGIN
    PRINT 'Purchase value is ' + CAST(@CustomerName AS VARCHAR(10));
    SET @CustomerID = @CustomerID + 1;
END;
GO
/*
==============================  DML_Part 6.23  ==============================
    GROUPING FUNCTION
=======================================================================
*/
-- GROUPING function example
SELECT CustomerID, COUNT(*) AS Customercount,
    GROUPING(CustomerID) AS Customers
FROM Customer
GROUP BY CUBE(CustomerID);
GO
/*
==============================  DML_Part 6.24  ==============================
    RANKING FUNCTION
=======================================================================
*/
-- Ranking function example
SELECT CustomerName, RANK() OVER (ORDER BY CustomerName) AS Rank
FROM Customer;
GO
/*
==============================  DML_Part 6.25  ==============================
    IF ELSE & PRINT
=======================================================================
*/
-- IF ELSE and PRINT example
DECLARE @saleID BIT = 1;
IF @saleID = 1
    PRINT 'Condition is true';
ELSE
    PRINT 'Condition is false';
GO
/*
==============================  DML_Part 6.26  ==============================
    TRY CATCH
=======================================================================
*/
-- TRY CATCH example
BEGIN TRY
    SELECT 1 / 0;
END TRY
BEGIN CATCH
    PRINT 'An error occurred: ' + ERROR_MESSAGE();
END CATCH;
GO
/*
==============================  DML_Part 6.27 ==============================
    TRANSACTION WITH SAVE POINT
=======================================================================
*/
-- Transaction with save point example
BEGIN TRANSACTION;
SAVE TRANSACTION SavePoint1;

-- Example operations
INSERT INTO Customer (CustomerName, CustomerID) VALUES ('Saif', 1);

-- Rollback to save point if needed
ROLLBACK TRANSACTION SavePoint1;

-- Commit the transaction
COMMIT TRANSACTION;
GO