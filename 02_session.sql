-- ============================================================================
-- SESSION 2 | JOINS, AGGREGATES, SUBQUERIES, AND SET OPERATIONS (90 minutes)
-- Purpose: Combine related rows and summarize company activity.
-- Use: Run after 00_setup.sql. Queries are read-only examples and exercises.
-- ============================================================================

-- 1. Join sales to customers, employees, and departments for a sales detail list
USE company_db;
SELECT s.sale_id,s.sale_date,s.product_name,s.quantity*s.unit_price AS sale_total,
       c.customer_name,CONCAT(e.first_name,' ',e.last_name) AS salesperson,
       d.department_name
FROM sale s JOIN customer c ON s.customer_id=c.customer_id
JOIN employee e ON s.employee_id=e.employee_id
JOIN department d ON e.department_id=d.department_id
ORDER BY s.sale_date;

-- 2. Compare join types
-- LEFT JOIN includes customers who have never purchased.
SELECT c.customer_name,s.sale_id,s.sale_date FROM customer c
LEFT JOIN sale s ON c.customer_id=s.customer_id;
-- RIGHT JOIN equivalent: preserve all customers.
SELECT c.customer_name,s.sale_id FROM sale s
RIGHT JOIN customer c ON s.customer_id=c.customer_id;
-- CROSS JOIN gives every department/product combination.
SELECT d.department_name,p.product_name FROM department d
CROSS JOIN (SELECT DISTINCT product_name FROM sale) p;

-- 3. Aggregate data with GROUP BY and filter groups with HAVING
SELECT d.department_name,COUNT(e.employee_id) AS headcount,
       ROUND(AVG(e.salary),2) AS average_salary
FROM department d LEFT JOIN employee e ON d.department_id=e.department_id
GROUP BY d.department_id,d.department_name HAVING COUNT(e.employee_id)>=2;
SELECT product_name,SUM(quantity) AS units_sold,
       ROUND(SUM(quantity*unit_price),2) AS revenue
FROM sale GROUP BY product_name HAVING SUM(quantity*unit_price)>200000
ORDER BY revenue DESC;
SELECT customer_id,ROUND(SUM(quantity*unit_price),2) AS lifetime_spend
FROM sale GROUP BY customer_id HAVING SUM(quantity*unit_price)>200000;

-- 4. Self join: match each employee to their manager in the employee table
SELECT CONCAT(e.first_name,' ',e.last_name) AS employee,
       CONCAT(m.first_name,' ',m.last_name) AS manager
FROM employee e LEFT JOIN employee m ON e.manager_id=m.employee_id;

-- 5. Subqueries: compare membership and existence patterns
SELECT customer_name FROM customer WHERE customer_id IN
 (SELECT customer_id FROM sale WHERE sale_date>='2025-03-01');
SELECT customer_name FROM customer WHERE customer_id NOT IN
 (SELECT customer_id FROM sale);
SELECT d.department_name FROM department d WHERE EXISTS
 (SELECT 1 FROM employee e WHERE e.department_id=d.department_id AND e.salary>100000);
SELECT c.customer_name FROM customer c WHERE NOT EXISTS
 (SELECT 1 FROM sale s WHERE s.customer_id=c.customer_id);

-- 6. Set operations: UNION removes duplicates; UNION ALL retains duplicates
SELECT city AS place FROM customer WHERE city='Kathmandu'
UNION SELECT location FROM department WHERE location='Kathmandu';
-- MySQL 8.0 lacks INTERSECT / EXCEPT. Use JOIN/EXISTS for intersection,
-- and NOT EXISTS for difference. Customers who bought in Jan and Feb:
SELECT c.customer_id,c.customer_name FROM customer c
WHERE EXISTS (SELECT 1 FROM sale s WHERE s.customer_id=c.customer_id AND MONTH(s.sale_date)=1)
AND EXISTS (SELECT 1 FROM sale s WHERE s.customer_id=c.customer_id AND MONTH(s.sale_date)=2);
-- Customers with January purchases but no February purchases:
SELECT c.customer_id,c.customer_name FROM customer c
WHERE EXISTS (SELECT 1 FROM sale s WHERE s.customer_id=c.customer_id AND MONTH(s.sale_date)=1)
AND NOT EXISTS (SELECT 1 FROM sale s WHERE s.customer_id=c.customer_id AND MONTH(s.sale_date)=2);

-- 7. Practice prompts: 1) employees whose salary exceeds department average;
-- 2) total monthly revenue; 3) salespeople with >= 3 sales (GROUP BY/HAVING);
-- 4) list every customer and purchase total, retaining customers with no sales.
