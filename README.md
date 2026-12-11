# 🛒 Retail Performance Analytics

### End-to-End Retail Business Intelligence Project | SQL Server • Python • Power BI

An end-to-end retail analytics project focused on analyzing sales performance, store operations, product-family contribution, and promotional trends using SQL Server, Python, and Power BI.

---

## 📌 Project Overview

This project analyzes approximately **3 million retail sales records** across **54 stores** and **33 product families** to identify business trends, evaluate store performance, and generate actionable insights.

The solution follows an end-to-end analytics workflow:

- **SQL Server:** Data preparation, quality checks, dimensional modelling, and business analysis.
- **Python:** Exploratory Data Analysis (EDA), trend analysis, and visualization.
- **Power BI:** Interactive dashboards, KPI tracking, and business reporting.

## 🎯 Business Objectives

- Monitor overall retail sales performance.
- Identify top-performing stores and product families.
- Analyze monthly, yearly, and weekday sales trends.
- Compare promotional and non-promotional sales performance.
- Build a structured star schema for analytical reporting.
- Deliver actionable insights through interactive dashboards.

## 🛠️ Tech Stack

| Technology | Application |
|---|---|
| SQL Server | Data preparation, transformation, validation, and analysis |
| Python | Exploratory Data Analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations and measures |

## 📂 Repository Structure

```text
Retail-Performance-Analytics/
│
├── SQL/
│   ├── README.md
│   ├── 01_Database_Setup_and_Data_Quality.sql
│   ├── 02_Fact_Tables_and_Business_Analysis.sql
│   ├── 03_Dimension_Tables_and_Star_Schema.sql
│   └── 04_Retail_Performance_and_Promotion_Analysis.sql
│
├── Python/
│   ├── README.md
│   └── Retail_Performance_Analysis.ipynb
│
├── screenshots/
│   ├── Overview.png
│   ├── Product & Store.png
│   ├── Promotion & trend.png
│   └── Starschema.png
│
├── BRD.docx
└── README.md
```

## 🔄 Project Workflow

1. **Data Preparation:** Loaded source datasets into SQL Server staging tables.
2. **Data Quality:** Checked missing values, duplicate records, date coverage, and referential integrity.
3. **Data Modelling:** Created fact and dimension tables using a star schema.
4. **SQL Analysis:** Performed aggregations, joins, CTEs, window functions, ranking, and business analysis.
5. **Python EDA:** Explored sales distributions, trends, stores, product families, and promotional activity.
6. **Power BI:** Developed an interactive three-page dashboard with KPIs, slicers, navigation, and reset filters.

## 🗄️ Data Model

The analytical database follows a **Star Schema**.

**Dimension Tables**
- `DimDate`
- `DimStore`
- `DimProductFamily`

**Fact Tables**
- `FactSales`
- `FactTransactions`
- `FactOil`

The model uses one-to-many relationships from dimension tables to their respective fact tables.

![Star Schema Data Model](screenshots/Starschema.png)

## 📊 Power BI Dashboard

The dashboard contains three pages designed for different business analysis requirements.

### 1. Executive Sales Overview

Provides a high-level view of retail performance.

**Key Analysis**
- Total Sales and Total Transactions
- Average Daily Sales
- Total Stores and Product Families
- Monthly Sales Trend
- Sales by Product Family
- Top Stores by Sales
- Yearly Sales Performance
- Store Performance Matrix

![Executive Sales Overview](screenshots/Overview.png)

### 2. Product & Store Performance

Evaluates store-level and product-family performance.

**Key Analysis**
- Sales by Product Family
- Store Sales vs Transactions
- Top 10 Stores by Transactions
- Store × Product Family Performance Matrix
- Average Sales per Store
- Top Store and Product Family Performance

![Product and Store Performance](screenshots/Product%20%26%20Store.png)

### 3. Promotion & Demand Trends

Explores promotional sales patterns and demand trends.

**Key Analysis**
- Promotion vs Non-Promotion Sales
- Promotion Sales Contribution
- Average Sales per Transaction
- Yearly Promotion Sales Trends
- Average Daily Sales by Weekday
- Promotion Impact by Product Family

![Promotion and Demand Trends](screenshots/Promotion%20%26%20trend.png)

## 📈 Key Business Findings

| Finding | Observation |
|---|---|
| Total Sales | Approximately 1.074 billion |
| Sales Records | Approximately 3 million |
| Store Network | 54 stores |
| Product Range | 33 product families |
| Leading Product Family | GROCERY I |
| Highest Average Sales Month | December |
| Highest Average Sales Weekday | Sunday |

### Additional Insights

- GROCERY I and BEVERAGES together contribute approximately 52.2% of total sales.
- Promotional records show substantially higher average sales than non-promotional records.
- Store performance varies significantly across locations.
- December records the highest average monthly sales in the exploratory analysis.

*Promotional comparisons show association, not proof of causation. The dataset covers January 2013 to August 15, 2017; 2017 is a partial year.*

## 📥 Download Power BI Dashboard

The complete Power BI Desktop report is available below:

[**Download Retail Performance Analytics (.pbix)**](https://drive.google.com/file/d/1JGnA03ocB3BpE_CMDRXWRhEN63jegYrp/view?usp=drive_link)

*File size: approximately 48 MB. Access requires the Google Drive link to be shared with Viewer permission.*

## 📁 Dataset Source

[Kaggle – Store Sales: Time Series Forecasting](https://www.kaggle.com/competitions/store-sales-time-series-forecasting/data)

The dataset includes historical sales, store information, transactions, oil prices, holidays, and promotional records.

## 📄 Business Requirements Document

The project's Business Requirements Document is available in the repository:

[**View BRD.docx**](BRD.docx)

## 🧠 Skills Demonstrated

- SQL querying and data analysis
- Data cleaning and validation
- Database design and dimensional modelling
- Star schema implementation
- Exploratory Data Analysis
- Python data manipulation and visualization
- Power BI dashboard development
- DAX measures and KPI reporting
- Business analysis and data storytelling

## 👨‍💻 Author

**Arpit Khandelwal**

B.Tech Computer Science & Engineering | Microsoft DP-600 & DP-700 Certified

- [LinkedIn](https://www.linkedin.com/in/arpitkhandelwal28/)
- [GitHub](https://github.com/arpitkhandelwal28)

---

*Turning retail data into meaningful business insights through analytics.*
