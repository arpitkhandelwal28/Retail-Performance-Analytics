SELECT
    d.year,
    d.month,
    SUM(f.sales) AS total_sales
FROM analytics.FactSales f
INNER JOIN analytics.DimDate d
    ON f.date_key = d.date_key
GROUP BY
    d.year,
    d.month
ORDER BY
    d.year ASC,
    d.month ASC;

-- Top 10 stores based on average daily sales.
WITH DailyStoreSales AS (
    SELECT
        f.store_nbr,
        d.calendar_date,
        SUM(f.sales) AS daily_sales
    FROM analytics.FactSales f
    INNER JOIN analytics.DimDate d
        ON f.date_key = d.date_key
    GROUP BY
        f.store_nbr,
        d.calendar_date
)
SELECT TOP 10
    ds.store_nbr,
    s.city,
    AVG(ds.daily_sales) AS avg_daily_sales
FROM DailyStoreSales ds
INNER JOIN analytics.DimStore s
    ON ds.store_nbr = s.store_nbr
GROUP BY
    ds.store_nbr,
    s.city
ORDER BY
    avg_daily_sales DESC;

--Sales Contribution % by Product Family.
WITH FamilySales AS (
    SELECT
        p.family,
        SUM(f.sales) AS total_sales
    FROM analytics.FactSales f
    INNER JOIN analytics.DimProductFamily p
        ON f.family_id = p.family_id
    GROUP BY
        p.family
)
SELECT
    family,
    total_sales,
    SUM(total_sales) OVER () AS overall_sales,
    CAST(
        total_sales * 100.0 /
        NULLIF(SUM(total_sales) OVER (), 0)
        AS DECIMAL(10,2)
    ) AS sales_contribution_pct
FROM FamilySales
ORDER BY sales_contribution_pct DESC;

-- Promotion Impact Analysis
SELECT
    CASE
        WHEN onpromotion > 0 THEN 'Promotion'
        ELSE 'No Promotion'
    END AS promotion_status,

    COUNT(*) AS total_records,
    SUM(sales) AS total_sales,
    AVG(sales) AS average_sales

FROM analytics.FactSales

GROUP BY
    CASE
        WHEN onpromotion > 0 THEN 'Promotion'
        ELSE 'No Promotion'
    END;

--Daily sales trend analysis
SELECT TOP 10
    d.calendar_date,
    SUM(f.sales) AS total_sales
FROM analytics.FactSales f
INNER JOIN analytics.DimDate d
    ON f.date_key = d.date_key
GROUP BY
    d.calendar_date
ORDER BY
    total_sales DESC;

--Store sales contribution percentage
WITH StoreSales AS (
    SELECT
        store_nbr,
        SUM(sales) AS total_sales
    FROM analytics.FactSales
    GROUP BY store_nbr
)
SELECT
    store_nbr,
    total_sales,
    CAST(
        total_sales * 100.0 /
        SUM(total_sales) OVER ()
        AS DECIMAL(10,2)
    ) AS sales_contribution_pct
FROM StoreSales
ORDER BY sales_contribution_pct DESC;

