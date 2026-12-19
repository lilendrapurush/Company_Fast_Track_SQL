-- ============================================================================
-- SESSION 1 | TABLES, CONSTRAINTS, AND BASIC DATA WORK (90 minutes)
-- Purpose: Inspect the schema, query sample data, and practice basic DML.
-- Use: Run after 00_setup.sql. Demo rows are inserted and removed in this file.
-- ============================================================================

-- 1. Select the database and inspect the available tables and schema
USE company_db;
SHOW TABLES;
DESCRIBE employee;
SHOW CREATE TABLE sale;

-- 2. Use SELECT, expressions, WHERE, DISTINCT, BETWEEN, and ORDER BY
SELECT employee_id,CONCAT(first_name,' ',last_name) AS employee_name,
       salary,salary*12 AS annual_salary
FROM employee WHERE salary>=60000 ORDER BY salary DESC;

SELECT DISTINCT city FROM customer ORDER BY city;

SELECT customer_name,city,credit_limit FROM customer
WHERE credit_limit BETWEEN 200000 AND 400000 ORDER BY credit_limit DESC;

SELECT sale_id,sale_date,product_name,quantity,unit_price,
       quantity*unit_price AS sale_total FROM sale ORDER BY sale_date;

-- 3. Practice INSERT, UPDATE, SELECT, and DELETE with temporary demo rows
-- Remove dependent sales first, then customer/employee, then department.
INSERT INTO department (department_name,location,annual_budget)
VALUES ('Legal','Kathmandu',1500000);

INSERT INTO employee (first_name,last_name,email,hire_date,salary,department_id)
VALUES ('Demo','Employee','demo.employee@company.test','2025-06-01',60000,
        (SELECT department_id FROM department WHERE department_name='Legal'));

INSERT INTO customer (customer_name,city,credit_limit)
VALUES ('Demo Customer','Dharan',50000);

INSERT INTO sale (sale_date,product_name,quantity,unit_price,employee_id,customer_id)
VALUES ('2025-06-02','Sample Product',2,1000,
        (SELECT employee_id FROM employee WHERE email='demo.employee@company.test'),
        (SELECT customer_id FROM customer WHERE customer_name='Demo Customer'));

UPDATE customer SET credit_limit=75000 WHERE customer_name='Demo Customer';

SELECT * FROM customer WHERE customer_name='Demo Customer';

DELETE FROM sale WHERE product_name='Sample Product';

DELETE FROM customer WHERE customer_name='Demo Customer';

DELETE FROM employee WHERE email='demo.employee@company.test';

DELETE FROM department WHERE department_name='Legal';

-- 4. Optional constraint and schema-change demonstrations
-- Uncomment individual statements to observe constraint failures.
-- INSERT INTO department (department_name,location,annual_budget)
-- VALUES ('Sales','Dharan',100000); -- duplicate UNIQUE name
-- UPDATE employee SET salary=-1 WHERE employee_id=1; -- CHECK failure
-- INSERT INTO sale (sale_date,product_name,quantity,unit_price,employee_id,customer_id)
-- VALUES ('2025-01-01','Invalid',1,50,999,1); -- FK failure
-- Practice: add and then remove a contact_number column on customer.
-- ALTER TABLE customer ADD COLUMN contact_number VARCHAR(20);
-- ALTER TABLE customer DROP COLUMN contact_number;

-- 5. Discussion prompts: primary keys, foreign keys, candidate keys, one-to-many relations,
-- the employee-to-manager self-reference, and why sales are separate rows.
