delete from  Dim_Product
delete from Dim_Country
CREATE TABLE Dim_Product (
    Product_Key INT IDENTITY(1,1),
    StockCode VARCHAR(255),
    Product_Description VARCHAR(255)
);

 
CREATE TABLE Dim_Customer (
    Customer_ID BIGINT ,
);

CREATE TABLE Dim_Country (
    Country_Key INT IDENTITY(1,1),
    Country_Name VARCHAR(255),
);


drop table Transaction_Fact_Sales
CREATE TABLE Transaction_Fact_Sales (
    Sales_Key INT IDENTITY(1,1),
    Date_Key INT,
    Product_Key INT,
    Customer_Key BIGINT,
    Country_Key INT,
    Invoice_No VARCHAR(255),
    Quantity BIGINT,
    Unit_Price float,
    Total_Amount float,
);


SET IDENTITY_INSERT Dim_Product ON;

IF NOT EXISTS (SELECT 1 FROM Dim_Product WHERE Product_Key = -1)
BEGIN
    INSERT INTO Dim_Product (Product_Key, StockCode, Product_Description)
    VALUES (-1, 'UNKNOWN', 'UNKNOWN PRODUCT');
END

SET IDENTITY_INSERT Dim_Product OFF;



IF NOT EXISTS (SELECT 1 FROM Dim_Customer WHERE Customer_ID  = -1)
BEGIN
    INSERT INTO Dim_Customer (Customer_ID)
    VALUES (-1);
END


SET IDENTITY_INSERT Dim_Country ON;

IF NOT EXISTS (SELECT 1 FROM Dim_Country WHERE Country_Key = -1)
BEGIN
    INSERT INTO Dim_Country (Country_Key, Country_Name)
    VALUES (-1, 'UNKNOWN');
END

SET IDENTITY_INSERT Dim_Country OFF;


