-- Question 1: (Create Database)
-- Write SQL statements to create a database named “SchoolSystem” that contains
-- the following two tables:
-- Students Table:
-- id → INT, Primary Key
-- name → VARCHAR(100)
-- email → VARCHAR(100)
-- class_id → INT (foreign key)
-- Classes Table:
-- id → INT, Primary Key
-- class_name → VARCHAR(100)
CREATE DATABASE SchoolSystem;

USE SchoolSystem;
CREATE TABLE Classes 
(
    id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(100) not null
);
CREATE TABLE Students 
(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) not null,
    email VARCHAR(100) unique not null,
     class_id INT,
    CONSTRAINT stu_class_id FOREIGN KEY (class_id) REFERENCES Classes(id)
);
-- ____________________________________________________________________________
-- Question 2: (SELECT, INSERT, UPDATE, and DELETE)
-- Answer the following SQL tasks:
-- 1. Add a new student named "Ali Ahmed", with email ali@gmail.com, and class_id = 2
INSERT INTO Students(name,email,class_id)values("Ali Ahmed","ali@gmail.com",2);
-- 2. Update the name of the student whose ID is 3 to "Mohamed Adel"
UPDATE Students set name = "Mohamed Adel" where id = 3;
-- 3. Delete the student whose ID is 5
delete from Students where id = 5;
-- 4. Display all students in the table
SELECT * from Students;
________________________________________________________________________________
Question 3: (True or False)
Write (✔) for true and (❌) for false, and correct the statement if it's false:
1. A One-to-Many relationship requires an intermediate table.(false)(MANY TO MANY)
2. A single table can have more than one foreign key.(true)
3. When deleting a row in a parent table, the related table is not affected if ON
DELETE CASCADE is set.(false)(AFFECTED)(The related rows are deleted)
4. The function COUNT(*) is used to calculate the sum of numeric columns.(false) (SUM(*))
______________________________________________________________________________________
-- Question 4: (Aggregate Functions + GROUP BY)
-- You have a table named `Orders` with the following columns:
--  id
--  customer_name
-- order_date
--  total_price
-- Write an SQL query that displays each customer's name along with the total amount they
-- paid in orders.
select customer_name, SUM(total_price) as total_paid from Orders GROUP by id;
_________________________________________________________________________________
-- 1-From `payments` table, return the total purchase amount.
select sum(purchase_amount) from payments;
-- 2-From `customers` table, write a query to retrieve the number of customers in each city,
-- sorted in descending order
SELECT city, COUNT(id) AS customer_count FROM customers GROUP BY city ORDER BY customer_count DESC;
-- 3- Get the highest payment made
select max(purchase_amount) from payments;
-- 4- List the payment dates made in the year 2005
select payment_date year from payments where year(payment_date) = 2005
-- 5- Display all employees whose names start with 'A'.
select name from employees where name like 'A%'
-- 6- Show the number of different job titles in the company.
select count(DISTINCT  job_title) from jobs
_________________________________________________________________________________
-- 1- Assume you have a table named 'sales' with the following columns:
-- (sale_id, product_id, amount, sale_date)
-- Write an SQL query to calculate the total sales for each product.
SELECT product_id, SUM(amount) AS total_sales
FROM sales
GROUP BY product_id;
______________________________________________________________________________________
-- 2- Assume you have two tables:
-- 1. Orders table with the following columns: (order_id, customer_id, order_date)
-- 2. Customer table with the following columns: (customer_id, customer_name)
-- Write an SQL query to display the customer name along with their order dates
select customer_name,order_date from Customer C join Orders O on C.customer_id = O.customer_id
______________________________________________________________________________________
-- 3- Assume you have a table called 'employees' with the following columns:
-- - employee_id, name, salary
-- Write an SQL query to display employee names whose salary is greater than the average
-- salary.
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
_____________________________________________________________________________________
-- 4- Assume you have a table called 'employees' with the following columns:
-- - employee_id, name, department_id, salary
-- Write an SQL query to display department names that have more than 3 employees and
-- an average salary greater than 5000.
SELECT d.department_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 3
   AND AVG(e.salary) > 5000;
_______________________________________________________________________________
-- 5- Assume you have two tables:
-- 1. Orders table with the following columns: (order_id, customer_id)
-- 2. Customer table with the following columns (customer_id, customer_name)
-- Write an SQL query to display customer names with their order IDs, including
-- customers who have no orders.
select C.customer_name, O.order_id from Customer C left join Orders O on C.customer_id = O.customer_id;
_________________________________________________________________________________
-- 6- You have three tables:
-- 1- employees with columns:
-- - employee_id (INT)
-- - name (VARCHAR)
-- - department_id (INT)
-- 2- departments with columns:
-- - department_id (INT)
-- - department_name (VARCHAR)
-- 3- Salaries with columns:
-- - employee_id (INT)
-- - salary (DECIMAL)
-- Write a query to get the name of employees, their department name, and their salary.
SELECT E.name, D.department_name, S.salary
FROM employees E
JOIN departments D
ON E.department_id = D.department_id
JOIN Salaries S
ON E.employee_id = S.employee_id;
__________________________________________________________________________________________
-- 7- Create a Table for "Employees" and Insert Data
-- You need to create a table called employees with the following columns:
-- - employee_id (INT, Primary Key, Auto Increment)
-- - name (VARCHAR(100), Not Null)
-- - email (VARCHAR(100), Unique, Not Null)
-- - salary (DECIMAL(10, 2), Not Null)
-- - hire_date (DATE, Not Null)
-- Then, write a PHP script to insert data into the employees table
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    hire_date DATE NOT NULL
);

INSERT INTO employees (name, email, salary, hire_date)
VALUES ('Maha', 'maha@gmail.com', 1000.00, '2026-12-01');