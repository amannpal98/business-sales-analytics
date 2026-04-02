-- ============================================================
--  Sample Data — Retail Analytics
--  Run AFTER 01_schema.sql
-- ============================================================

USE retail_analytics;

-- ─────────────────────────────────────────
-- Customers
-- ─────────────────────────────────────────
INSERT INTO customers VALUES
('CUST001','Rahul Sharma','Consumer','East','Delhi','Delhi','2023-01-10'),
('CUST002','Priya Singh','Corporate','West','Mumbai','Maharashtra','2023-02-15'),
('CUST003','Amit Kumar','Home Office','Central','Lucknow','Uttar Pradesh','2023-03-01'),
('CUST004','Sneha Patel','Consumer','South','Chennai','Tamil Nadu','2023-03-20'),
('CUST005','Vikram Rao','Corporate','East','Kolkata','West Bengal','2023-04-05'),
('CUST006','Neha Gupta','Consumer','West','Pune','Maharashtra','2023-05-10'),
('CUST007','Rohit Verma','Home Office','South','Bangalore','Karnataka','2023-06-01'),
('CUST008','Anjali Mishra','Corporate','Central','Jaipur','Rajasthan','2023-07-15'),
('CUST009','Suresh Nair','Consumer','East','Hyderabad','Telangana','2023-08-01'),
('CUST010','Kavita Joshi','Corporate','West','Ahmedabad','Gujarat','2023-09-10');

-- ─────────────────────────────────────────
-- Products
-- ─────────────────────────────────────────
INSERT INTO products VALUES
('PROD001','Staples Boxes','Office Supplies','Storage',5.00),
('PROD002','Logitech Keyboard','Technology','Accessories',30.00),
('PROD003','Office Chair Mesh','Furniture','Chairs',120.00),
('PROD004','HP Laptop 15','Technology','Machines',45000.00),
('PROD005','Whiteboard Markers','Office Supplies','Art Supplies',2.00),
('PROD006','Canon Printer','Technology','Machines',8000.00),
('PROD007','Wooden Bookshelf','Furniture','Bookcases',2500.00),
('PROD008','A4 Paper Ream','Office Supplies','Paper',200.00),
('PROD009','USB Hub 7-Port','Technology','Accessories',500.00),
('PROD010','Executive Desk','Furniture','Tables',15000.00);

-- ─────────────────────────────────────────
-- Orders
-- ─────────────────────────────────────────
INSERT INTO orders VALUES
('ORD-2024-001','2024-01-05','2024-01-08','Standard Class','CUST001'),
('ORD-2024-002','2024-01-12','2024-01-14','First Class','CUST002'),
('ORD-2024-003','2024-01-20','2024-01-23','Second Class','CUST003'),
('ORD-2024-004','2024-02-02','2024-02-05','Standard Class','CUST004'),
('ORD-2024-005','2024-02-14','2024-02-15','Same Day','CUST005'),
('ORD-2024-006','2024-02-28','2024-03-02','Standard Class','CUST006'),
('ORD-2024-007','2024-03-10','2024-03-12','First Class','CUST007'),
('ORD-2024-008','2024-03-22','2024-03-25','Second Class','CUST008'),
('ORD-2024-009','2024-04-05','2024-04-08','Standard Class','CUST009'),
('ORD-2024-010','2024-04-18','2024-04-19','Same Day','CUST010'),
('ORD-2024-011','2024-05-02','2024-05-05','Standard Class','CUST001'),
('ORD-2024-012','2024-05-20','2024-05-22','First Class','CUST003'),
('ORD-2024-013','2024-06-08','2024-06-11','Second Class','CUST005'),
('ORD-2024-014','2024-06-25','2024-06-27','Standard Class','CUST007'),
('ORD-2024-015','2024-07-10','2024-07-12','First Class','CUST002'),
('ORD-2024-016','2024-07-28','2024-07-30','Same Day','CUST004'),
('ORD-2024-017','2024-08-15','2024-08-18','Standard Class','CUST006'),
('ORD-2024-018','2024-08-30','2024-09-02','Second Class','CUST008'),
('ORD-2024-019','2024-09-12','2024-09-15','First Class','CUST010'),
('ORD-2024-020','2024-09-28','2024-10-01','Standard Class','CUST009'),
('ORD-2024-021','2024-10-10','2024-10-13','Same Day','CUST001'),
('ORD-2024-022','2024-10-25','2024-10-28','Standard Class','CUST002'),
('ORD-2024-023','2024-11-05','2024-11-08','First Class','CUST003'),
('ORD-2024-024','2024-11-20','2024-11-22','Second Class','CUST005'),
('ORD-2024-025','2024-12-05','2024-12-07','Standard Class','CUST007'),
('ORD-2024-026','2024-12-15','2024-12-17','Same Day','CUST009'),
('ORD-2024-027','2024-12-28','2024-12-30','First Class','CUST010');

-- ─────────────────────────────────────────
-- Order Items
-- ─────────────────────────────────────────
INSERT INTO order_items (order_id,product_id,quantity,sales,discount,profit) VALUES
('ORD-2024-001','PROD001',5,250.00,0.00,200.00),
('ORD-2024-001','PROD005',10,180.00,0.10,140.00),
('ORD-2024-002','PROD002',2,4500.00,0.05,1800.00),
('ORD-2024-002','PROD009',3,1350.00,0.00,600.00),
('ORD-2024-003','PROD003',1,8500.00,0.10,2000.00),
('ORD-2024-004','PROD004',1,55000.00,0.05,8000.00),
('ORD-2024-005','PROD006',1,9500.00,0.00,1200.00),
('ORD-2024-006','PROD008',20,3800.00,0.00,1200.00),
('ORD-2024-007','PROD007',1,3200.00,0.15,-300.00),
('ORD-2024-008','PROD010',1,18000.00,0.20,-2000.00),
('ORD-2024-009','PROD001',8,380.00,0.00,300.00),
('ORD-2024-010','PROD002',1,2300.00,0.10,800.00),
('ORD-2024-011','PROD005',15,250.00,0.00,190.00),
('ORD-2024-012','PROD003',2,15000.00,0.05,3500.00),
('ORD-2024-013','PROD006',2,17000.00,0.10,2000.00),
('ORD-2024-014','PROD009',5,2200.00,0.00,950.00),
('ORD-2024-015','PROD004',2,108000.00,0.00,18000.00),
('ORD-2024-016','PROD008',30,5500.00,0.05,1800.00),
('ORD-2024-017','PROD007',2,5800.00,0.10,-500.00),
('ORD-2024-018','PROD010',1,17500.00,0.15,-1500.00),
('ORD-2024-019','PROD001',12,560.00,0.00,440.00),
('ORD-2024-020','PROD002',3,6500.00,0.00,2800.00),
('ORD-2024-021','PROD005',20,320.00,0.00,240.00),
('ORD-2024-022','PROD006',1,9200.00,0.05,1000.00),
('ORD-2024-023','PROD003',1,7800.00,0.00,1800.00),
('ORD-2024-024','PROD004',1,52000.00,0.00,7500.00),
('ORD-2024-025','PROD009',4,1850.00,0.00,820.00),
('ORD-2024-026','PROD008',50,9200.00,0.00,3000.00),
('ORD-2024-027','PROD010',2,32000.00,0.10,1800.00);

-- ─────────────────────────────────────────
-- Returns
-- ─────────────────────────────────────────
INSERT INTO returns (order_id, return_date, reason) VALUES
('ORD-2024-007','2024-03-20','Product damaged on arrival'),
('ORD-2024-008','2024-04-01','Wrong item delivered'),
('ORD-2024-017','2024-08-25','Customer changed mind');
