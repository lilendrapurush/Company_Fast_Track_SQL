-- Company Fast Track | MySQL 8.0+
-- Run once before Sessions 1-3. Rerunning resets this teaching database.
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

SET FOREIGN_KEY_CHECKS = 0;
DROP VIEW IF EXISTS v_sales_detail;
DROP TABLE IF EXISTS sale;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS department;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE department (
 department_id INT AUTO_INCREMENT PRIMARY KEY,
 department_name VARCHAR(60) NOT NULL UNIQUE,
 location VARCHAR(60) NOT NULL,
 annual_budget DECIMAL(12,2) NOT NULL CHECK (annual_budget >= 0)
);

CREATE TABLE employee (
 employee_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(40) NOT NULL,
 last_name VARCHAR(40) NOT NULL,
 email VARCHAR(100) NOT NULL UNIQUE,
 hire_date DATE NOT NULL,
 salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
 department_id INT NOT NULL,
 manager_id INT NULL,
 CONSTRAINT fk_employee_department FOREIGN KEY (department_id)
   REFERENCES department(department_id) ON DELETE RESTRICT,
 CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id)
   REFERENCES employee(employee_id) ON DELETE SET NULL
);

CREATE TABLE customer (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_name VARCHAR(100) NOT NULL,
 email VARCHAR(100) UNIQUE,
 city VARCHAR(60) NOT NULL,
 credit_limit DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (credit_limit >= 0)
);

CREATE TABLE sale (
 sale_id INT AUTO_INCREMENT PRIMARY KEY,
 sale_date DATE NOT NULL,
 product_name VARCHAR(100) NOT NULL,
 quantity INT NOT NULL CHECK (quantity > 0),
 unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
 employee_id INT NOT NULL,
 customer_id INT NOT NULL,
 CONSTRAINT fk_sale_employee FOREIGN KEY (employee_id)
   REFERENCES employee(employee_id) ON DELETE RESTRICT,
 CONSTRAINT fk_sale_customer FOREIGN KEY (customer_id)
   REFERENCES customer(customer_id) ON DELETE RESTRICT
);

INSERT INTO department (department_name,location,annual_budget) VALUES
('Sales','Kathmandu',3600000),('Finance','Lalitpur',2400000),
('Operations','Pokhara',4200000),('Marketing','Kathmandu',3000000),
('Research','Bhaktapur',2800000);

INSERT INTO employee
(employee_id,first_name,last_name,email,hire_date,salary,department_id,manager_id) VALUES
(1,'Asha','Sharma','asha.sharma@company.test','2018-04-10',125000,1,NULL),
(2,'Bikash','Karki','bikash.karki@company.test','2019-07-15',110000,3,NULL),
(3,'Nima','Tamang','nima.tamang@company.test','2020-01-20',90000,2,NULL),
(4,'Rita','Gurung','rita.gurung@company.test','2021-03-01',85000,4,NULL),
(5,'Suman','Rai','suman.rai@company.test','2022-06-12',65000,1,1),
(6,'Anil','Thapa','anil.thapa@company.test','2023-02-05',58000,2,3),
(7,'Maya','Lama','maya.lama@company.test','2024-09-18',52000,4,4),
(8,'Pema','Sherpa','pema.sherpa@company.test','2022-11-02',76000,3,2),
(9,'Kiran','Basnet','kiran.basnet@company.test','2025-01-14',70000,1,1),
(10,'Tara','KC','tara.kc@company.test','2025-05-09',61000,1,1),
(11,'Hari','Bhandari','hari.bhandari@company.test','2023-08-22',45000,2,3);

INSERT INTO customer (customer_name,email,city,credit_limit) VALUES
('Himalayan Traders','contact@himalayan.test','Kathmandu',500000),
('Everest Retail','sales@everest.test','Pokhara',350000),
('Valley Stores','info@valley.test','Lalitpur',250000),
('Green Field Co','office@greenfield.test','Chitwan',180000),
('New Market Ltd','hello@newmarket.test','Kathmandu',300000),
('Summit Supplies','team@summit.test','Biratnagar',220000);

INSERT INTO sale (sale_date,product_name,quantity,unit_price,employee_id,customer_id) VALUES
('2025-01-08','Laptop',4,95000,5,1),('2025-01-12','Office Chair',12,8500,9,2),
('2025-01-19','Printer',3,28000,10,3),('2025-01-25','Laptop',2,95000,5,5),
('2025-02-03','Desk',5,22000,9,1),('2025-02-11','Office Chair',20,8500,10,4),
('2025-02-14','Printer',6,28000,5,2),('2025-02-20','Desk',4,22000,9,3),
('2025-02-25','Monitor',8,32000,10,5),('2025-03-04','Laptop',3,95000,5,1),
('2025-03-10','Monitor',5,32000,9,2),('2025-03-18','Printer',2,28000,10,4),
('2025-03-22','Desk',7,22000,5,5),('2025-03-29','Office Chair',10,8500,9,1);

SELECT 'department' AS table_name,COUNT(*) AS rows_count FROM department
UNION ALL SELECT 'employee',COUNT(*) FROM employee
UNION ALL SELECT 'customer',COUNT(*) FROM customer
UNION ALL SELECT 'sale',COUNT(*) FROM sale;
