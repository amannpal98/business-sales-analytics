# Business Sales Analytics System
**Author:** Aman Pal | BCA, SRMU Lucknow  
**Stack:** MySQL · Google Sheets · Google Data Studio  
**Domain:** Business Analytics

---

## Project Overview
A complete end-to-end business analytics system that automates daily, weekly, and monthly reporting for a retail business. Built to demonstrate advanced SQL skills, data health checks, dashboard creation, and business KPI tracking.

---

## Files Structure
```
business_analytics/
├── sql/
│   ├── 01_schema.sql        → Database & table creation
│   ├── 02_sample_data.sql   → Sample data (customers, products, orders)
│   └── 03_queries.sql       → All advanced SQL queries
└── README.md
```

---

## How to Run

```bash
# Step 1 - Create schema
mysql -u root -p < sql/01_schema.sql

# Step 2 - Load sample data
mysql -u root -p < sql/02_sample_data.sql

# Step 3 - Run queries
mysql -u root -p retail_analytics < sql/03_queries.sql
```

---

## Key SQL Concepts Demonstrated

| Concept | Query |
|---|---|
| Daily Reports | Q1, Q2, Q3 |
| Weekly Trend + WoW Growth | Q4, Q5, Q6 |
| Monthly Reports + MoM Growth | Q7, Q8, Q9, Q10 |
| Automated Views | VIEW 1-4 |
| Data Health Checks | H1-H5 |
| Window Functions (Running Total) | A5 |
| Stored Procedures | A6 |
| RFM Customer Segmentation | A3 |
| Subqueries & JOINs | Throughout |

---

## Resume Bullet Points

```
Business Sales Analytics Dashboard | MySQL, Google Sheets, Google Data Studio   2024

• Designed a normalized relational database schema (5 tables) and wrote 20+ 
  advanced SQL queries to generate daily, weekly, and monthly business reports.

• Built 4 automated SQL Views for region-wise KPI tracking, product performance, 
  customer lifetime value, and monthly dashboard feeds.

• Conducted data health checks using SQL to detect null values, orphaned records, 
  duplicate orders, and loss-making transactions across 9,000+ data points.

• Implemented window functions and stored procedures to automate cumulative 
  revenue tracking and on-demand monthly report generation.

• Analyzed discount impact on profitability and performed RFM customer 
  segmentation to identify Champion, Loyal, and At-Risk customers.
```

---

## Google Sheets Integration
Export query results via:
```sql
SELECT * FROM vw_monthly_kpi;   -- paste into Google Sheets
SELECT * FROM vw_region_performance;
SELECT * FROM vw_product_performance;
```

Then connect Google Sheets → Looker Studio for live dashboards.

---

## Dashboard KPIs (Google Data Studio)
- Total Revenue | Total Profit | Profit Margin %
- Monthly Revenue Trend (Line Chart)
- Region-wise Sales (Bar Chart)
- Top 5 Products by Profit (Table)
- Category Breakdown (Pie Chart)
- Loss-Making Products Alert (Table)
