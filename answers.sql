-- Using salesDB 

USE salesDB;

-----------------------------------------------------
-- Question 1 
-- Get firstName, lastName, email, and officeCode of all employees
-- INNER JOIN employees with offices on officeCode
-----------------------------------------------------

SELECT e.firstName,
       e.lastName,
       e.email,
       e.officeCode
FROM employees e
INNER JOIN offices o
    ON e.officeCode = o.officeCode;


-----------------------------------------------------
-- Question 2 
-- Get productName, productVendor, and productLine
-- LEFT JOIN products with productlines on productLine
-----------------------------------------------------

SELECT p.productName,
       p.productVendor,
       pl.productLine
FROM products p
LEFT JOIN productlines pl
    ON p.productLine = pl.productLine;


-----------------------------------------------------
-- Question 3 
-- Retrieve orderDate, shippedDate, status, and customerNumber
-- RIGHT JOIN customers with orders on customerNumber
-- Limit results to first 10 orders
-----------------------------------------------------

SELECT o.orderDate,
       o.shippedDate,
       o.status,
       o.customerNumber
FROM customers c
RIGHT JOIN orders o
    ON c.customerNumber = o.customerNumber
LIMIT 10;
