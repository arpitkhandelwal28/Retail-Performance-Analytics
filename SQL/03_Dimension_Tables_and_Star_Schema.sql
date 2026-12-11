USE Retail_Demand_Forecasting;
GO

SET DATEFIRST 7;
GO

-- 1. Store Dimension
SELECT DISTINCT
    store_nbr,
    city,
    state,
    type,
    cluster
INTO analytics.DimStore
FROM staging.Stores;

-- 2. Product Family Dimension
SELECT
    ROW_NUMBER() OVER (ORDER BY family) AS family_id,
    family
INTO analytics.DimProductFamily
FROM (
    SELECT DISTINCT family
    FROM staging.Train
) AS products;

-- 3. Date Dimension
WITH DateRange AS (
    SELECT CAST('2013-01-01' AS DATE) AS calendar_date

    UNION ALL

    SELECT DATEADD(DAY, 1, calendar_date)
    FROM DateRange
    WHERE calendar_date < '2017-08-31'
)
SELECT
    CONVERT(INT, FORMAT(calendar_date, 'yyyyMMdd')) AS date_key,
    calendar_date,
    YEAR(calendar_date) AS year,
    MONTH(calendar_date) AS month,
    DATENAME(MONTH, calendar_date) AS month_name,
    DAY(calendar_date) AS day,
    DATENAME(WEEKDAY, calendar_date) AS weekday_name,
    DATEPART(WEEKDAY, calendar_date) AS weekday_number,
    CASE
        WHEN DATEPART(WEEKDAY, calendar_date) IN (1, 7)
        THEN 1 ELSE 0
    END AS is_weekend
INTO analytics.DimDate
FROM DateRange
OPTION (MAXRECURSION 0);

-- Validate your dimensions
SELECT 'DimStore' AS TableName, COUNT(*) AS TotalRows
FROM analytics.DimStore

UNION ALL

SELECT 'DimProductFamily', COUNT(*)
FROM analytics.DimProductFamily

UNION ALL

SELECT 'DimDate', COUNT(*)
FROM analytics.DimDate;