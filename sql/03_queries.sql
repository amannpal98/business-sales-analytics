-- ============================================================
--  ADVANCED SQL QUERIES — Business Analytics
--  Covers: Daily | Weekly | Monthly Reports
--           Views | Dashboards | Health Checks | Automation
--  Author : Aman Pal
-- ============================================================

USE retail_analytics;

-- ═══════════════════════════════════════════════════════════
--  SECTION 1: DAILY REPORTS
-- ═══════════════════════════════════════════════════════════

-- Q1. Today's Sales Summary
SELECT
    COUNT(DISTINCT o.order_id)          AS total_orders,
    SUM(oi.quantity)                    AS units_sold,
    ROUND(SUM(oi.sales), 2)             AS total_revenue,
    ROUND(SUM(oi.profit), 2)            AS total_profit,
    ROUND(AVG(oi.discount) * 100, 2)    AS avg_discount_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE DATE(o.order_date) = CURDATE();

-- Q2. Daily Revenue by Category
SELECT
    p.category,
    COUNT(DISTINCT o.order_id)      AS orders,
    SUM(oi.quantity)                AS units,
    ROUND(SUM(oi.sales), 2)         AS revenue,
    ROUND(SUM(oi.profit), 2)        AS profit
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p    ON oi.product_id = p.product_id
WHERE DATE(o.order_date) = CURDATE()
GROUP BY p.category
ORDER BY revenue DESC;

-- Q3. Last 7 Days Daily Trend
SELECT
    DATE(o.order_date)              AS sale_date,
    COUNT(DISTINCT o.order_id)      AS orders,
    ROUND(SUM(oi.sales), 2)         AS revenue,
    ROUND(SUM(oi.profit), 2)        AS profit
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)
GROUP BY sale_date
ORDER BY sale_date;


-- ═══════════════════════════════════════════════════════════
--  SECTION 2: WEEKLY REPORTS
-- ═══════════════════════════════════════════════════════════

-- Q4. Weekly Revenue Report (Current Year)
SELECT
    WEEK(o.order_date, 1)               AS week_number,
    MIN(DATE(o.order_date))             AS week_start,
    MAX(DATE(o.order_date))             AS week_end,
    COUNT(DISTINCT o.order_id)          AS total_orders,
    ROUND(SUM(oi.sales), 2)             AS total_revenue,
    ROUND(SUM(oi.profit), 2)            AS total_profit,
    ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS profit_margin_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE YEAR(o.order_date) = YEAR(CURDATE())
GROUP BY week_number
ORDER BY week_number;

-- Q5. Week-over-Week Growth
SELECT
    curr.week_number,
    curr.revenue                        AS this_week,
    prev.revenue                        AS last_week,
    ROUND(
        (curr.revenue - prev.revenue) / prev.revenue * 100, 2
    )                                   AS wow_growth_pct
FROM (
    SELECT WEEK(o.order_date,1) AS week_number,
           ROUND(SUM(oi.sales),2) AS revenue
    FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
    WHERE YEAR(o.order_date) = YEAR(CURDATE())
    GROUP BY week_number
) curr
LEFT JOIN (
    SELECT WEEK(o.order_date,1) AS week_number,
           ROUND(SUM(oi.sales),2) AS revenue
    FROM orders o JOIN order_items oi ON o.order_id = oi.order_id
    WHERE YEAR(o.order_date) = YEAR(CURDATE())
    GROUP BY week_number
) prev ON curr.week_number = prev.week_number + 1
ORDER BY curr.week_number;

-- Q6. Weekly Top Selling Products
SELECT
    WEEK(o.order_date, 1)           AS week_number,
    p.product_name,
    SUM(oi.quantity)                AS units_sold,
    ROUND(SUM(oi.sales), 2)         AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p    ON oi.product_id = p.product_id
WHERE o.order_date >= DATE_SUB(CURDATE(), INTERVAL 4 WEEK)
GROUP BY week_number, p.product_name
ORDER BY week_number, revenue DESC;


-- ═══════════════════════════════════════════════════════════
--  SECTION 3: MONTHLY REPORTS
-- ═══════════════════════════════════════════════════════════

-- Q7. Monthly Revenue & Profit Report
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')  AS month,
    DATE_FORMAT(o.order_date, '%b %Y')  AS month_name,
    COUNT(DISTINCT o.order_id)          AS total_orders,
    COUNT(DISTINCT o.customer_id)       AS unique_customers,
    SUM(oi.quantity)                    AS units_sold,
    ROUND(SUM(oi.sales), 2)             AS total_revenue,
    ROUND(SUM(oi.profit), 2)            AS total_profit,
    ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS profit_margin_pct,
    ROUND(AVG(oi.discount)*100, 2)      AS avg_discount_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month, month_name
ORDER BY month;

-- Q8. Month-over-Month Growth
SELECT
    curr.month,
    curr.revenue                        AS this_month,
    prev.revenue                        AS last_month,
    ROUND(
        (curr.revenue - prev.revenue) / prev.revenue * 100, 2
    )                                   AS mom_growth_pct
FROM (
    SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS month,
           ROUND(SUM(oi.sales),2) AS revenue
    FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
    GROUP BY month
) curr
LEFT JOIN (
    SELECT DATE_FORMAT(o.order_date,'%Y-%m') AS month,
           ROUND(SUM(oi.sales),2) AS revenue
    FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
    GROUP BY month
) prev ON curr.month = DATE_FORMAT(DATE_ADD(STR_TO_DATE(CONCAT(prev.month,'-01'),'%Y-%m-%d'), INTERVAL 1 MONTH),'%Y-%m')
ORDER BY curr.month;

-- Q9. Monthly Category Breakdown
SELECT
    DATE_FORMAT(o.order_date, '%b %Y')  AS month,
    p.category,
    p.sub_category,
    ROUND(SUM(oi.sales), 2)             AS revenue,
    ROUND(SUM(oi.profit), 2)            AS profit,
    ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS margin_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p    ON oi.product_id = p.product_id
GROUP BY month, p.category, p.sub_category
ORDER BY month, revenue DESC;

-- Q10. Monthly Region Performance
SELECT
    DATE_FORMAT(o.order_date, '%b %Y')  AS month,
    c.region,
    COUNT(DISTINCT o.order_id)          AS orders,
    ROUND(SUM(oi.sales), 2)             AS revenue,
    ROUND(SUM(oi.profit), 2)            AS profit
FROM orders o
JOIN order_items oi  ON o.order_id  = oi.order_id
JOIN customers c     ON o.customer_id = c.customer_id
GROUP BY month, c.region
ORDER BY month, revenue DESC;


-- ═══════════════════════════════════════════════════════════
--  SECTION 4: VIEWS (Dashboard Automation)
-- ═══════════════════════════════════════════════════════════

-- VIEW 1: Region Performance Dashboard
CREATE OR REPLACE VIEW vw_region_performance AS
SELECT
    c.region,
    c.segment,
    COUNT(DISTINCT o.order_id)          AS total_orders,
    ROUND(SUM(oi.sales), 2)             AS total_revenue,
    ROUND(SUM(oi.profit), 2)            AS total_profit,
    ROUND(AVG(oi.discount)*100, 2)      AS avg_discount_pct,
    ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS profit_margin_pct
FROM orders o
JOIN order_items oi  ON o.order_id    = oi.order_id
JOIN customers c     ON o.customer_id = c.customer_id
GROUP BY c.region, c.segment;

-- VIEW 2: Product Performance Dashboard
CREATE OR REPLACE VIEW vw_product_performance AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.sub_category,
    COUNT(oi.item_id)                   AS times_ordered,
    SUM(oi.quantity)                    AS total_units_sold,
    ROUND(SUM(oi.sales), 2)             AS total_revenue,
    ROUND(SUM(oi.profit), 2)            AS total_profit,
    ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS profit_margin_pct,
    ROUND(AVG(oi.discount)*100, 2)      AS avg_discount_pct,
    CASE
        WHEN SUM(oi.profit) < 0 THEN 'Loss Maker'
        WHEN SUM(oi.profit)/SUM(oi.sales)*100 < 10 THEN 'Low Margin'
        WHEN SUM(oi.profit)/SUM(oi.sales)*100 < 25 THEN 'Medium Margin'
        ELSE 'High Margin'
    END                                 AS margin_category
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category, p.sub_category;

-- VIEW 3: Customer Lifetime Value
CREATE OR REPLACE VIEW vw_customer_ltv AS
SELECT
    c.customer_id,
    c.customer_name,
    c.segment,
    c.region,
    COUNT(DISTINCT o.order_id)          AS total_orders,
    ROUND(SUM(oi.sales), 2)             AS lifetime_value,
    ROUND(AVG(oi.sales), 2)             AS avg_order_value,
    MIN(o.order_date)                   AS first_order,
    MAX(o.order_date)                   AS last_order,
    DATEDIFF(MAX(o.order_date), MIN(o.order_date)) AS customer_tenure_days
FROM customers c
JOIN orders o       ON c.customer_id  = o.customer_id
JOIN order_items oi ON o.order_id     = oi.order_id
GROUP BY c.customer_id, c.customer_name, c.segment, c.region;

-- VIEW 4: Monthly KPI Summary (for Google Data Studio)
CREATE OR REPLACE VIEW vw_monthly_kpi AS
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m-01') AS report_month,
    c.region,
    p.category,
    COUNT(DISTINCT o.order_id)             AS orders,
    SUM(oi.quantity)                       AS units,
    ROUND(SUM(oi.sales), 2)                AS revenue,
    ROUND(SUM(oi.profit), 2)               AS profit,
    ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS margin_pct
FROM orders o
JOIN order_items oi  ON o.order_id    = oi.order_id
JOIN customers c     ON o.customer_id = c.customer_id
JOIN products p      ON oi.product_id = p.product_id
GROUP BY report_month, c.region, p.category;


-- ═══════════════════════════════════════════════════════════
--  SECTION 5: DATA HEALTH CHECKS
-- ═══════════════════════════════════════════════════════════

-- H1. Full Database Health Check
SELECT
    'order_items'                                           AS table_name,
    COUNT(*)                                                AS total_rows,
    SUM(CASE WHEN sales    IS NULL THEN 1 ELSE 0 END)       AS null_sales,
    SUM(CASE WHEN profit   IS NULL THEN 1 ELSE 0 END)       AS null_profit,
    SUM(CASE WHEN quantity <= 0    THEN 1 ELSE 0 END)       AS invalid_qty,
    SUM(CASE WHEN discount < 0 OR discount > 1 THEN 1 ELSE 0 END) AS invalid_discount,
    SUM(CASE WHEN profit < 0      THEN 1 ELSE 0 END)        AS loss_making_rows,
    ROUND(SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END)/COUNT(*)*100, 2) AS loss_pct
FROM order_items;

-- H2. Orphaned Records Check
SELECT 'Orphaned order_items' AS issue, COUNT(*) AS count
FROM order_items oi
LEFT JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_id IS NULL

UNION ALL

SELECT 'Orphaned orders (no customer)', COUNT(*)
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- H3. Duplicate Order Detection
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- H4. Discount Impact Analysis (High discount = low profit?)
SELECT
    CASE
        WHEN discount = 0          THEN '0% - No Discount'
        WHEN discount <= 0.10      THEN '1-10% Discount'
        WHEN discount <= 0.20      THEN '11-20% Discount'
        ELSE '20%+ Heavy Discount'
    END                             AS discount_band,
    COUNT(*)                        AS transactions,
    ROUND(AVG(profit), 2)           AS avg_profit,
    ROUND(SUM(profit), 2)           AS total_profit,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_count
FROM order_items
GROUP BY discount_band
ORDER BY discount_band;

-- H5. Shipping Delay Analysis
SELECT
    ship_mode,
    COUNT(*)                                            AS orders,
    ROUND(AVG(DATEDIFF(ship_date, order_date)), 1)      AS avg_ship_days,
    MAX(DATEDIFF(ship_date, order_date))                AS max_ship_days,
    SUM(CASE WHEN DATEDIFF(ship_date,order_date) > 5 THEN 1 ELSE 0 END) AS delayed_orders
FROM orders
WHERE ship_date IS NOT NULL
GROUP BY ship_mode
ORDER BY avg_ship_days;


-- ═══════════════════════════════════════════════════════════
--  SECTION 6: ADVANCED ANALYTICS
-- ═══════════════════════════════════════════════════════════

-- A1. Top 5 Products by Profit
SELECT
    p.product_name,
    p.category,
    ROUND(SUM(oi.sales), 2)             AS total_sales,
    ROUND(SUM(oi.profit), 2)            AS total_profit,
    ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS profit_margin_pct
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_profit DESC
LIMIT 5;

-- A2. Bottom 5 Loss-Making Products
SELECT
    p.product_name,
    p.category,
    ROUND(SUM(oi.sales), 2)             AS total_sales,
    ROUND(SUM(oi.profit), 2)            AS total_profit
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name, p.category
HAVING total_profit < 0
ORDER BY total_profit ASC
LIMIT 5;

-- A3. Customer Segmentation (RFM Simplified)
SELECT
    c.customer_name,
    c.segment,
    c.region,
    COUNT(DISTINCT o.order_id)          AS frequency,
    ROUND(SUM(oi.sales), 2)             AS monetary_value,
    DATEDIFF(CURDATE(), MAX(o.order_date)) AS recency_days,
    CASE
        WHEN DATEDIFF(CURDATE(),MAX(o.order_date)) < 60
             AND SUM(oi.sales) > 50000  THEN 'Champion'
        WHEN DATEDIFF(CURDATE(),MAX(o.order_date)) < 90
             AND SUM(oi.sales) > 20000  THEN 'Loyal Customer'
        WHEN DATEDIFF(CURDATE(),MAX(o.order_date)) > 180 THEN 'At Risk'
        ELSE 'Regular'
    END                                 AS customer_segment
FROM customers c
JOIN orders o       ON c.customer_id  = o.customer_id
JOIN order_items oi ON o.order_id     = oi.order_id
GROUP BY c.customer_id, c.customer_name, c.segment, c.region
ORDER BY monetary_value DESC;

-- A4. Return Rate Impact
SELECT
    p.category,
    COUNT(DISTINCT oi.order_id)         AS total_orders,
    COUNT(DISTINCT r.order_id)          AS returned_orders,
    ROUND(COUNT(DISTINCT r.order_id)/COUNT(DISTINCT oi.order_id)*100, 2) AS return_rate_pct,
    ROUND(SUM(oi.profit), 2)            AS total_profit
FROM order_items oi
JOIN products p      ON oi.product_id = p.product_id
LEFT JOIN returns r  ON oi.order_id   = r.order_id
GROUP BY p.category
ORDER BY return_rate_pct DESC;

-- A5. Running Total (Cumulative Revenue by Month)
SELECT
    month_name,
    monthly_revenue,
    ROUND(SUM(monthly_revenue) OVER (ORDER BY month_key), 2) AS cumulative_revenue
FROM (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m')  AS month_key,
        DATE_FORMAT(o.order_date, '%b %Y')  AS month_name,
        ROUND(SUM(oi.sales), 2)             AS monthly_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY month_key, month_name
) monthly
ORDER BY month_key;

-- A6. Stored Procedure: Get Monthly Report for any Month
DELIMITER $$
CREATE PROCEDURE GetMonthlyReport(IN report_year INT, IN report_month INT)
BEGIN
    SELECT
        DATE_FORMAT(o.order_date, '%b %Y')  AS month,
        c.region,
        p.category,
        COUNT(DISTINCT o.order_id)          AS orders,
        ROUND(SUM(oi.sales), 2)             AS revenue,
        ROUND(SUM(oi.profit), 2)            AS profit,
        ROUND(SUM(oi.profit)/SUM(oi.sales)*100, 2) AS margin_pct
    FROM orders o
    JOIN order_items oi  ON o.order_id    = oi.order_id
    JOIN customers c     ON o.customer_id = c.customer_id
    JOIN products p      ON oi.product_id = p.product_id
    WHERE YEAR(o.order_date)  = report_year
      AND MONTH(o.order_date) = report_month
    GROUP BY c.region, p.category
    ORDER BY revenue DESC;
END$$
DELIMITER ;

-- Usage:
-- CALL GetMonthlyReport(2024, 12);
