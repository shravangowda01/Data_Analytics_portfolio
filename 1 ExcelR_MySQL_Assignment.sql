USE classicmodels;
SHOW TABLES;
-- Q1(a): Employees working as Sales Rep reporting to employee 1102

SELECT employeeNumber, firstName, lastName
FROM employees
WHERE jobTitle = 'Sales Rep'
AND reportsTo = 1102;

-- Q1(b): Display unique product lines ending with Cars

SELECT DISTINCT productLine
FROM products
WHERE productLine LIKE '%Cars';

SELECT * 
FROM customers;

-- Q2: CASE Statements for Segmentation

SELECT
    customerNumber,
    customerName,
    CASE
        WHEN country IN ('USA', 'Canada') THEN 'North America'
        WHEN country IN ('UK', 'France', 'Germany') THEN 'Europe'
        ELSE 'Other'
    END AS CustomerSegment
FROM customers;

-- Q3(a): Top 10 Products by Total Order Quantity

SELECT *
FROM orderdetails;

-- Q3(a): Calculate Total Ordered Quantity

SELECT
    productCode,
    SUM(quantityOrdered) AS total_ordered
FROM orderdetails
GROUP BY productCode;

-- Q3(a): Top 10 Products by Total Order Quantity

SELECT
    productCode,
    SUM(quantityOrdered) AS total_ordered
FROM orderdetails
GROUP BY productCode
ORDER BY total_ordered DESC
LIMIT 10;

-- Q3(b): Monthly Payment Frequency

SELECT *
FROM payments;

-- Q3(b): Monthly Payment Frequency

SELECT
    MONTHNAME(paymentDate) AS PaymentMonth,
    COUNT(*) AS PaymentCount
FROM payments
GROUP BY MONTH(paymentDate), MONTHNAME(paymentDate)
ORDER BY MONTH(paymentDate);

-- Q3(b): Months Having More Than 20 Payments

SELECT
    MONTHNAME(paymentDate) AS PaymentMonth,
    COUNT(*) AS PaymentCount
FROM payments
GROUP BY MONTH(paymentDate), MONTHNAME(paymentDate)
HAVING COUNT(*) > 20
ORDER BY MONTH(paymentDate);

-- Q4: CONSTRAINTS Primary, key, foreign key, Unique, check, not null, default

-- Step 1: Create a new database

CREATE DATABASE Customers_Orders;

USE Customers_Orders;

-- Q4(a): Create Customers Table

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20)
);
USE Customers_Orders;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20)
);

-- Q4: Verify Customers Database and Table

USE Customers_Orders;

SHOW TABLES;

-- Q4: Verify Database and Tables

USE Customers_Orders;

SELECT DATABASE();

SHOW TABLES;

-- Q4(a): Create Customers Table

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(20)
);

-- Q4(a): Verify Customers Table Structure

DESCRIBE Customers;

-- Q4(b): Verify Orders Table Structure

DESCRIBE Orders;

-- Q4(b): Verify Orders Constraints

SHOW CREATE TABLE Orders;

-- Q4(b): Verify Foreign Key Constraint

SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'customers_orders'
AND TABLE_NAME = 'orders'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- Q4(b): Verify CHECK Constraint

SELECT
    CONSTRAINT_NAME,
    CHECK_CLAUSE
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'customers_orders';

-- Q4(b): Verify Default Constraint

SELECT
    COLUMN_NAME,
    COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'customers_orders'
AND TABLE_NAME = 'orders'
AND COLUMN_NAME = 'order_status';

-- Q5--JOINS Top 5 Countries by Order Count

USE classicmodels;

SELECT DATABASE();

SHOW TABLES;
DESCRIBE customers;
DESCRIBE orders;

-- Q5: Top 5 Countries by Order Count

SELECT
    c.country,
    COUNT(o.orderNumber) AS order_count
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
GROUP BY c.country
ORDER BY order_count DESC
LIMIT 5;

-- Q6: SELF JOIN - Employee and Manager Names
INSERT INTO project (EmployeeID, FullName, Gender, ManagerID)
VALUES
(1, 'Pranaya', 'Male', 3),
(2, 'Priyanka', 'Female', 1),
(3, 'Preety', 'Female', NULL),
(4, 'Anurag', 'Male', 1),
(5, 'Sambit', 'Male', 1),
(6, 'Rajesh', 'Male', 3),
(7, 'Hina', 'Female', 3);

CREATE TABLE project (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(50) NOT NULL,
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female')),
    ManagerID INT
);
SHOW TABLES;
INSERT INTO project (EmployeeID, FullName, Gender, ManagerID)
VALUES
(1, 'Pranaya', 'Male', 3),
(2, 'Priyanka', 'Female', 1),
(3, 'Preety', 'Female', NULL),
(4, 'Anurag', 'Male', 1),
(5, 'Sambit', 'Male', 1),
(6, 'Rajesh', 'Male', 3),
(7, 'Hina', 'Female', 3);
SELECT * FROM project;
SELECT
    M.FullName AS 'Manager Name',
    E.FullName AS 'Emp Name'
FROM project E
INNER JOIN project M
ON E.ManagerID = M.EmployeeID;

-- Q7--DDL Commands: Create, Alter, Rename

CREATE TABLE facility (
    Facility_ID INT,
    Name VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100)
);
ALTER TABLE facility
MODIFY Facility_ID INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (Facility_ID);
ALTER TABLE facility
ADD City VARCHAR(100) NOT NULL;

ALTER TABLE facility
ADD City VARCHAR(100) NOT NULL AFTER Name;

DESC facility;

ALTER TABLE facility
MODIFY City VARCHAR(100) NOT NULL AFTER Name;

DESC facility;

-- Q8--Views in SQL

CREATE VIEW product_category_sales AS
SELECT
    pl.productLine,
    SUM(od.quantityOrdered * od.priceEach) AS total_sales,
    COUNT(DISTINCT o.orderNumber) AS number_of_orders
FROM productlines pl
JOIN products p
    ON pl.productLine = p.productLine
JOIN orderdetails od
    ON p.productCode = od.productCode
JOIN orders o
    ON od.orderNumber = o.orderNumber
GROUP BY pl.productLine;

SELECT * FROM product_category_sales;

-- Q9--Stored Procedures in SQL with parameters Get_country_payments

USE classicmodels;

DESCRIBE customers;

DESCRIBE payments;

DESCRIBE customers;

SELECT
    YEAR(p.paymentDate) AS Year,
    c.country AS Country,
    SUM(p.amount) AS TotalAmount
FROM customers c
JOIN payments p
    ON c.customerNumber = p.customerNumber
WHERE YEAR(p.paymentDate) = 2003
AND c.country = 'France'
GROUP BY YEAR(p.paymentDate), c.country;

DELIMITER $$

CREATE PROCEDURE Get_country_payments(
    IN p_year INT,
    IN p_country VARCHAR(50)
)
BEGIN

    SELECT
        YEAR(p.paymentDate) AS Year,
        c.country AS Country,
        CONCAT(ROUND(SUM(p.amount) / 1000), 'K') AS `Total Amount`

    FROM customers c

    JOIN payments p
        ON c.customerNumber = p.customerNumber

    WHERE YEAR(p.paymentDate) = p_year
    AND c.country = p_country

    GROUP BY YEAR(p.paymentDate), c.country;

END $$

DELIMITER ;

CALL Get_country_payments(2003, 'France');

-- Q10--Window functions - Rank, dense_rank, lead and lag
USE classicmodels;

DESCRIBE customers;

DESCRIBE orders;

-- Q10 (A): Rank customers based on order frequency

WITH customer_order_counts AS
(
    SELECT
        c.customerName,
        COUNT(o.orderNumber) AS Order_count
    FROM customers c
    JOIN orders o
        ON c.customerNumber = o.customerNumber
    GROUP BY
        c.customerNumber,
        c.customerName
)

SELECT
    customerName,
    Order_count,
    RANK() OVER (
        ORDER BY Order_count DESC
    ) AS order_frequency_rnk
FROM customer_order_counts
ORDER BY Order_count DESC;

-- Q10 (B): Monthly order count

SELECT
    YEAR(orderDate) AS Year,
    MONTH(orderDate) AS Month_Number,
    MONTHNAME(orderDate) AS Month,
    COUNT(orderNumber) AS Total_Orders
FROM orders

-- Q10 (B): Monthly Orders and Percentage Change

SELECT
    Year,
    Month,
    Total_Orders,
    CASE
        WHEN Previous_Orders IS NULL THEN NULL
        ELSE CONCAT(
            ROUND((Total_Orders - Previous_Orders)
            / Previous_Orders * 100), '%')
    END AS `YoY Change`
FROM (
    SELECT
        YEAR(orderDate) AS Year,
        MONTH(orderDate) AS Month_Number,
        MONTHNAME(orderDate) AS Month,
        COUNT(*) AS Total_Orders,
        LAG(COUNT(*)) OVER (
            ORDER BY YEAR(orderDate), MONTH(orderDate)
        ) AS Previous_Orders
    FROM orders
    GROUP BY YEAR(orderDate), MONTH(orderDate)
) AS monthly
ORDER BY Year, Month_Number;

-- Q11 -- SUBQUERIES AND THEIR APPLICATIONS
USE classicmodels;
DESCRIBE products;

-- Q11: Subqueries and their applications

SELECT
    productLine,
    COUNT(*) AS Total
FROM products
WHERE buyPrice > (
    SELECT AVG(buyPrice)
    FROM products
)
GROUP BY productLine
ORDER BY Total DESC;

-- Q12-- ERROR HANDLING IN SQL

USE classicmodels;

CREATE TABLE IF NOT EXISTS Emp_EH (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    EmailAddress VARCHAR(100)
);

DELIMITER $$

CREATE PROCEDURE Insert_Emp_EH(
    IN p_EmpID INT,
    IN p_EmpName VARCHAR(100),
    IN p_EmailAddress VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error occurred' AS Message;
    END;

    INSERT INTO Emp_EH
    VALUES (p_EmpID, p_EmpName, p_EmailAddress);

END $$

DELIMITER ;
CALL Insert_Emp_EH(101, 'Rahul', 'rahul@gmail.com');
SELECT * FROM Emp_EH;
CALL Insert_Emp_EH(101, 'Rahul', 'rahul@gmail.com');

-- Q13--TRIGGERS
USE classicmodels;

CREATE TABLE Emp_BIT (
    Name VARCHAR(50),
    Occupation VARCHAR(50),
    Working_date DATE,
    Working_hours INT
);
INSERT INTO Emp_BIT VALUES
('Robin', 'Scientist', '2020-10-04', 12),
('Warner', 'Engineer', '2020-10-04', 10),
('Peter', 'Actor', '2020-10-04', 13),
('Marco', 'Doctor', '2020-10-04', 14),
('Brayden', 'Teacher', '2020-10-04', 12),
('Antonio', 'Business', '2020-10-04', 11);

DELIMITER $$

CREATE TRIGGER Before_Insert_Emp_BIT
BEFORE INSERT ON Emp_BIT
FOR EACH ROW
BEGIN
    IF NEW.Working_hours < 0 THEN
        SET NEW.Working_hours = ABS(NEW.Working_hours);
    END IF;
END $$

DELIMITER ;
INSERT INTO Emp_BIT VALUES
('John', 'Developer', '2020-10-05', -8);

SELECT * FROM Emp_BIT;

