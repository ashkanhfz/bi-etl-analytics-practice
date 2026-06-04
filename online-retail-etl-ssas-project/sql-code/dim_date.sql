CREATE TABLE dbo.Dim_Date (
    Date_Key INT PRIMARY KEY,               
    Full_Date DATE,                         
    Year INT,                               
    Quarter INT,                            
    Month INT,                              
    Month_Name VARCHAR(20),                 
    Day INT,                                
    Day_Name VARCHAR(20),                   
    Week INT,                               
    Day_Of_Year INT,                        
    Week_Of_Year INT,                       
    Season VARCHAR(10)                      
);



DECLARE @StartDate DATE = '2009-01-01';    
DECLARE @EndDate DATE = '2011-12-31';      

WITH DateSeries AS (
    SELECT @StartDate AS Full_Date
    UNION ALL
    SELECT DATEADD(DAY, 1, Full_Date)
    FROM DateSeries
    WHERE Full_Date < @EndDate
)
INSERT INTO dbo.Dim_Date (Date_Key, Full_Date, Year, Quarter, Month, Month_Name, Day, Day_Name, Week, Day_Of_Year, Week_Of_Year, Season)
SELECT
    CONVERT(INT, CONVERT(VARCHAR, YEAR(Full_Date)) + RIGHT('00' + CONVERT(VARCHAR, MONTH(Full_Date)), 2) + RIGHT('00' + CONVERT(VARCHAR, DAY(Full_Date)), 2)) AS Date_Key,
    Full_Date,
    YEAR(Full_Date) AS Year,
    DATEPART(QUARTER, Full_Date) AS Quarter,
    MONTH(Full_Date) AS Month,
    DATENAME(MONTH, Full_Date) AS Month_Name,
    DAY(Full_Date) AS Day,
    DATENAME(WEEKDAY, Full_Date) AS Day_Name,
    DATEPART(WEEK, Full_Date) AS Week,
	DATEPART(DAYOFYEAR, Full_Date) AS Day_Of_Year
    DATEPART(WEEK, Full_Date) AS Week_Of_Year,
    CASE
        WHEN MONTH(Full_Date) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(Full_Date) IN (3, 4, 5) THEN 'Spring'
        WHEN MONTH(Full_Date) IN (6, 7, 8) THEN 'Summer'
        ELSE 'Fall'
    END AS Season
FROM DateSeries
OPTION (MAXRECURSION 0);
