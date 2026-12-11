CREATE DATABASE Retail_Demand_Forecasting;
GO

USE Retail_Demand_Forecasting;
GO

CREATE SCHEMA staging;
GO

CREATE SCHEMA analytics;
GO

SELECT 'Train' AS TableName, COUNT(*) AS TotalRows
FROM [staging].[train]

UNION ALL

SELECT 'Test', COUNT(*)
FROM [staging].[test]

UNION ALL

SELECT 'Stores', COUNT(*)
FROM [staging].[stores]

UNION ALL

SELECT 'Transactions', COUNT(*)
FROM [staging].[transactions]

UNION ALL

SELECT 'Oil', COUNT(*)
FROM [staging].[oil]

UNION ALL

SELECT 'Holidays', COUNT(*)
FROM [staging].[holidays_events]

UNION ALL

SELECT 'SampleSubmission', COUNT(*)
FROM [staging].[sample_submission];

--Check 1: Missing values
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN date IS NULL THEN 1 ELSE 0 END) AS missing_date,
    SUM(CASE WHEN store_nbr IS NULL THEN 1 ELSE 0 END) AS missing_store,
    SUM(CASE WHEN family IS NULL THEN 1 ELSE 0 END) AS missing_family,
    SUM(CASE WHEN sales IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN onpromotion IS NULL THEN 1 ELSE 0 END) AS missing_promotion
FROM staging.Train;

--Check 2: Duplicate records
SELECT
    date,
    store_nbr,
    family,
    COUNT(*) AS duplicate_count
FROM staging.Train
GROUP BY
    date,
    store_nbr,
    family
HAVING COUNT(*) > 1;

--Check 3: Sales distribution
SELECT
    MIN(sales) AS minimum_sales,
    MAX(sales) AS maximum_sales,
    AVG(sales) AS average_sales,
    SUM(sales) AS total_sales,
    SUM(CASE WHEN sales = 0 THEN 1 ELSE 0 END) AS zero_sales_rows,
    SUM(CASE WHEN sales < 0 THEN 1 ELSE 0 END) AS negative_sales_rows
FROM staging.Train;

--Check 4: Date coverage
SELECT
    MIN(date) AS first_sales_date,
    MAX(date) AS last_sales_date,
    COUNT(DISTINCT date) AS distinct_sales_dates
FROM staging.Train;

SELECT
    MIN(date) AS first_test_date,
    MAX(date) AS last_test_date,
    COUNT(DISTINCT date) AS distinct_test_dates
FROM staging.Test;

--Check 5: Referential integrity
SELECT COUNT(*) AS unmatched_store_records
FROM staging.Train t
LEFT JOIN staging.Stores s
    ON t.store_nbr = s.store_nbr
WHERE s.store_nbr IS NULL;

--Check the number of unique stores and product families
SELECT
    COUNT(DISTINCT store_nbr) AS unique_stores,
    COUNT(DISTINCT family) AS unique_product_families
FROM staging.Train;