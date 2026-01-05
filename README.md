# superstore-data-analysis
superstore_analysis.sql
# Superstore Sales Analysis – SQL

This project focuses on analyzing Superstore sales data using SQL.  
All queries were executed and validated in MySQL Workbench.

## Tools Used
- MySQL
- MySQL Workbench

## Dataset
Superstore sales dataset containing order details, customer information, sales, profit, and shipping data.  
The dataset was imported from a CSV file into MySQL using the Table Data Import Wizard.

## Key SQL Concepts Used
- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate functions (SUM, AVG, COUNT)
- CASE statements
- Date functions (STR_TO_DATE, YEAR, DAYOFWEEK)
- Data type conversion using CAST
- Business-focused analytical queries

## Analysis Performed
- Total sales and profit analysis
- Year-wise and month-wise sales trends using derived date values
- Region-wise sales and profit performance
- Top customers based on total sales
- Product-wise profit analysis
- Weekday vs Weekend sales comparison derived from order dates
- Average delivery time analysis

## Highlights
- Derived time-based fields (Year, Weekday/Weekend) using SQL date functions instead of relying on precomputed columns
- Handled text-based numeric columns by casting them to appropriate data types for aggregation
- Designed queries based on validated dataset columns to ensure accuracy

## File Description
- `superstore_analysis.sql` – Contains all SQL queries used for data analysis

## Conclusion
This project demonstrates practical SQL skills for data analysis, including data cleaning, transformation, aggregation, and generating business insights from raw data.
