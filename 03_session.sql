-- ============================================================================
-- SESSION 3 | VIEWS, SCHEMA CHANGES, AND REPORTING (90 minutes)
-- Purpose: Build a reusable sales view, review referential actions, and report
--          monthly performance by department.
-- Use: Run after 00_setup.sql. The schema-change example restores its prior shape.
-- ============================================================================

-- 1. Create and query a reusable sales detail view
USE company_db;
CREATE OR REPLACE VIEW v_sales_detail AS
SELECT s.sale_id,s.sale_date,s.product_name,s.quantity,s.unit_price,
       s.quantity*s.unit_price AS sale_total,c.customer_name,c.city,
       CONCAT(e.first_name,' ',e.last_name) AS salesperson,d.department_name
FROM sale s JOIN customer c ON s.customer_id=c.customer_id
JOIN employee e ON s.employee_id=e.employee_id
JOIN department d ON e.department_id=d.department_id;
SELECT * FROM v_sales_detail WHERE sale_total>100000 ORDER BY sale_date;
SHOW CREATE VIEW v_sales_detail;
-- DROP VIEW v_sales_detail;

-- 2. Demonstrate schema changes; the temporary column is removed at the end
ALTER TABLE customer ADD COLUMN contact_number VARCHAR(20) NULL;
ALTER TABLE customer RENAME COLUMN contact_number TO phone;
ALTER TABLE customer DROP COLUMN phone;

-- 3. Review referential actions and transaction rollback
-- RESTRICT protects customers/employees with sales;
-- SET NULL clears manager links when a manager is removed. Observe only on
-- a disposable reset database. Sales use RESTRICT to preserve transaction history.
START TRANSACTION;
SELECT employee_id,manager_id FROM employee WHERE manager_id=1;
SELECT COUNT(*) AS sales_for_employee FROM sale WHERE employee_id=1;
-- DELETE FROM employee WHERE employee_id=1; -- fails: sales reference employee
ROLLBACK;

-- 4. Integrated company performance report by month and department
SELECT d.department_name,DATE_FORMAT(s.sale_date,'%Y-%m') AS sales_month,
       COUNT(DISTINCT s.sale_id) AS transactions,
       SUM(s.quantity) AS units_sold,
       ROUND(SUM(s.quantity*s.unit_price),2) AS revenue
FROM department d JOIN employee e ON e.department_id=d.department_id
JOIN sale s ON s.employee_id=e.employee_id
GROUP BY d.department_id,d.department_name,DATE_FORMAT(s.sale_date,'%Y-%m')
ORDER BY sales_month,d.department_name;

-- 5. Compare row deletion, table clearing, and table removal
-- DELETE removes chosen rows; TRUNCATE clears all rows; DROP removes a table.
-- Destructive actions are intentionally commented out: reset using 00_setup.sql.
-- TRUNCATE TABLE sale;
-- DROP TABLE sale;
