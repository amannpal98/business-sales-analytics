-- ============================================================
--  Business Analytics Database Schema
--  Project: Retail Sales Analytics System
--  Author : Aman Pal
--  Tools  : MySQL | Google Sheets | Google Data Studio
-- ============================================================

CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;

-- ─────────────────────────────────────────
-- TABLE 1: Customers
-- ─────────────────────────────────────────
CREATE TABLE customers (
    customer_id     VARCHAR(10) PRIMARY KEY,
    customer_name   VARCHAR(100) NOT NULL,
    segment         ENUM('Consumer', 'Corporate', 'Home Office') NOT NULL,
    region          ENUM('East', 'West', 'Central', 'South') NOT NULL,
    city            VARCHAR(50),
    state           VARCHAR(50),
    created_at      DATE DEFAULT (CURRENT_DATE)
);

-- ─────────────────────────────────────────
-- TABLE 2: Products
-- ─────────────────────────────────────────
CREATE TABLE products (
    product_id      VARCHAR(20) PRIMARY KEY,
    product_name    VARCHAR(150) NOT NULL,
    category        ENUM('Furniture', 'Office Supplies', 'Technology') NOT NULL,
    sub_category    VARCHAR(50) NOT NULL,
    cost_price      DECIMAL(10,2) NOT NULL
);

-- ─────────────────────────────────────────
-- TABLE 3: Orders
-- ─────────────────────────────────────────
CREATE TABLE orders (
    order_id        VARCHAR(20) PRIMARY KEY,
    order_date      DATE NOT NULL,
    ship_date       DATE,
    ship_mode       ENUM('Standard Class','Second Class','First Class','Same Day'),
    customer_id     VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ─────────────────────────────────────────
-- TABLE 4: Order Items (Fact Table)
-- ─────────────────────────────────────────
CREATE TABLE order_items (
    item_id         INT AUTO_INCREMENT PRIMARY KEY,
    order_id        VARCHAR(20),
    product_id      VARCHAR(20),
    quantity        INT NOT NULL CHECK (quantity > 0),
    sales           DECIMAL(10,2) NOT NULL,
    discount        DECIMAL(4,2) DEFAULT 0.00 CHECK (discount BETWEEN 0 AND 1),
    profit          DECIMAL(10,2),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ─────────────────────────────────────────
-- TABLE 5: Returns (for health checks)
-- ─────────────────────────────────────────
CREATE TABLE returns (
    return_id       INT AUTO_INCREMENT PRIMARY KEY,
    order_id        VARCHAR(20),
    return_date     DATE,
    reason          VARCHAR(200),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
