
USE master;
GO

IF DB_ID(N'ShoppingDB') IS NULL
BEGIN
    CREATE DATABASE ShoppingDB;
END;
GO

USE ShoppingDB;
GO

IF OBJECT_ID(N'dbo.Products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Products
    (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        ProductName NVARCHAR(100) NOT NULL,
        Price DECIMAL(18,2) NOT NULL
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Products)
BEGIN
    INSERT INTO dbo.Products (ProductName, Price)
    VALUES
    (N'iPhone 16', 25000000),
    (N'Samsung Galaxy S24', 18000000),
    (N'Dell Inspiron', 21000000),
    (N'Logitech Mouse', 500000),
    (N'ASUS Monitor', 4500000);
END;
GO

SELECT Id, ProductName, Price
FROM dbo.Products
ORDER BY Id;
GO
