USE Retail_Demand_Forecasting;
GO

SELECT
    t.id,
    d.date_key,
    t.store_nbr,
    p.family_id,
    t.sales,
    t.onpromotion

INTO analytics.FactSales

FROM staging.Train t

INNER JOIN analytics.DimDate d
    ON t.date = d.calendar_date

INNER JOIN analytics.DimStore s
    ON t.store_nbr = s.store_nbr

INNER JOIN analytics.DimProductFamily p
    ON t.family = p.family;

    --Validate FactSales
    SELECT
    COUNT(*) AS total_records,
    SUM(sales) AS total_sales,
    AVG(sales) AS average_sales,
    COUNT(DISTINCT store_nbr) AS total_stores,
    COUNT(DISTINCT family_id) AS total_families
FROM analytics.FactSales;

--Check for missing foreign keys
SELECT COUNT(*) AS invalid_records
FROM analytics.FactSales f
LEFT JOIN analytics.DimDate d
    ON f.date_key = d.date_key
LEFT JOIN analytics.DimStore s
    ON f.store_nbr = s.store_nbr
LEFT JOIN analytics.DimProductFamily p
    ON f.family_id = p.family_id
WHERE
    d.date_key IS NULL
    OR s.store_nbr IS NULL
    OR p.family_id IS NULL;

--Create FactTransactions
SELECT
    d.date_key,
    t.store_nbr,
    t.transactions

INTO analytics.FactTransactions

FROM staging.Transactions t

INNER JOIN analytics.DimDate d
    ON t.date = d.calendar_date

INNER JOIN analytics.DimStore s
    ON t.store_nbr = s.store_nbr;

--Create FactOil
SELECT
    d.date_key,
    o.dcoilwtico

INTO analytics.FactOil

FROM staging.Oil o

INNER JOIN analytics.DimDate d
    ON o.date = d.calendar_date;

--Validate both tables
SELECT
    'FactTransactions' AS TableName,
    COUNT(*) AS TotalRecords
FROM analytics.FactTransactions

UNION ALL

SELECT
    'FactOil',
    COUNT(*)
FROM analytics.FactOil;

--Which 10 stores have the highest total transactions?
SELECT TOP 10
    s.store_nbr,
    s.city,
    s.state,
    SUM(f.transactions) AS total_transactions

FROM analytics.FactTransactions f

INNER JOIN analytics.DimStore s
    ON f.store_nbr = s.store_nbr

GROUP BY
    s.store_nbr,
    s.city,
    s.state

ORDER BY
    total_transactions DESC;

    --total sales for each product family
    select f.family_id, f.family, sum(s.sales) as total_sales
    from [analytics].[FactSales] s join [analytics].[DimProductFamily] f
    on s.family_id = f.family_id 
    group by f.family_id,f.family
    order by total_sales desc;

--Top 5 stores by total sales
select top 5 d.store_nbr, d.city, sum(f.sales) as total_sales
from [analytics].[FactSales] f join [analytics].[DimStore] d
on f.store_nbr = d.store_nbr 
group by d.store_nbr, d.city
order by total_sales desc;

--monthly total sales for each store.
select s.store_nbr, d.year, d.month, sum(s.sales) as total_sales
from [analytics].[FactSales] s join
[analytics].[DimDate] d on 
s.date_key = d.date_key 
group by s.store_nbr, d.year, d.month
order by total_sales desc;

--Top 3 product families by total sales within each store.
WITH FamilySales AS (
    SELECT
        s.store_nbr,
        p.family,
        SUM(s.sales) AS total_sales
    FROM analytics.FactSales s
    INNER JOIN analytics.DimProductFamily p
        ON s.family_id = p.family_id
    GROUP BY
        s.store_nbr,
        p.family
),
RankedFamilies AS (
    SELECT
        store_nbr,
        family,
        total_sales,
        DENSE_RANK() OVER (
            PARTITION BY store_nbr
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM FamilySales
)
SELECT
    store_nbr,
    family,
    total_sales,
    sales_rank
FROM RankedFamilies
WHERE sales_rank <= 3
ORDER BY
    store_nbr,
    sales_rank;

--second-highest selling store based on total sales.
WITH StoreSales AS (
    SELECT
        store_nbr,
        SUM(sales) AS total_sales
    FROM analytics.FactSales
    GROUP BY store_nbr
),
RankedStores AS (
    SELECT
        store_nbr,
        total_sales,
        DENSE_RANK() OVER (
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM StoreSales
)
SELECT
    store_nbr,
    total_sales,
    sales_rank
FROM RankedStores
WHERE sales_rank = 2;

---classify sales into three categories:
select id,
    store_nbr,
    family_id,
    sales,
case when sales >= 1000 then 'High'
when sales between 500 and 999 then 'Medium'
else 'low'
end as sales_category
from [analytics].[FactSales];