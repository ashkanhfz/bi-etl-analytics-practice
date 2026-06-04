# Online Retail ETL and SSAS Analysis

This project is a practice Business Intelligence and Data Warehouse project based on the Online Retail dataset.

The main goal of this project is to design an ETL process using SSIS, clean and transform retail transaction data, load it into a data warehouse, and create an analytical cube using SSAS.

## Project Overview

The project follows a complete BI workflow:

1. Load the raw Online Retail CSV dataset.
2. Clean and filter invalid records.
3. Store cleaned data in a staging area.
4. Create a data warehouse schema.
5. Load dimension and fact tables.
6. Build an SSAS cube for analytical reporting.

## Tools Used

* SQL Server
* SQL Server Integration Services (SSIS)
* SQL Server Analysis Services (SSAS)
* Visual Studio / SQL Server Data Tools
* CSV Dataset

## Files and Folders

| File / Folder          | Description                                                   |
| ---------------------- | ------------------------------------------------------------- |
| `online_retail_II.csv` | Source dataset used in the ETL process                        |
| `Online_Retail/`       | SSIS project for loading, cleaning, and transforming the data |
| `data_mining/`         | SSAS project used to build the analytical cube                |
| `sql-code/`            | SQL scripts for creating warehouse tables and date dimension  |

## Dataset

The Online Retail dataset contains transaction-level sales data, including:

* Invoice number
* Stock code
* Product description
* Quantity
* Invoice date
* Unit price
* Customer ID
* Country

## ETL Process

The SSIS project is used to read data from the CSV file, clean the data, and prepare it for the data warehouse.

The cleaning process includes:

* Removing duplicate records
* Filtering canceled invoices that start with `C`
* Removing records with missing `CustomerID`
* Removing records with empty product descriptions
* Using Lookup transformations to avoid inserting duplicate dimension records
* Preparing clean data for the staging area

## Data Warehouse Design

The data warehouse contains one transactional fact table and four main dimensions:

* Product Dimension
* Customer Dimension
* Country Dimension
* Date Dimension

The fact table stores transaction-related measures such as:

* Quantity
* Unit Price
* Total Amount

The `Total Amount` value is calculated using:

`Quantity * Unit Price`

The Date Key is created in `YYYYMMDD` format to connect transaction records with the Date Dimension.

## SSAS Cube

After loading the data warehouse, an SSAS cube is created for analysis.

The cube includes the main dimensions and measures needed for retail analysis. A Date hierarchy is also created using:

* Year
* Quarter
* Month
* Day

Some numeric columns are translated into more readable values, such as converting month numbers into month names.

## Analysis Possibilities

This cube can be used to analyze:

* Sales performance over time
* Product sales
* Customer behavior
* Country-based sales
* Quantity and revenue trends
* Total transaction amount

The cube can be explored using tools such as:

* Excel
* Power BI
* SSRS
* Visual Studio analysis tools

## How to Use

1. Download or clone this repository.
2. Open the SSIS project in Visual Studio or SQL Server Data Tools.
3. Update the connection managers based on your local SQL Server environment.
4. Run the SQL scripts inside the `sql-code/` folder.
5. Execute the SSIS packages to load and transform the data.
6. Open the SSAS project.
7. Process the cube.
8. Analyze the cube using Excel, Power BI, SSRS, or Visual Studio.

## Notes

This project was created for practice and learning purposes.

Local server settings, connection strings, temporary files, build files, personal documents, and answer files are not included in this repository.
