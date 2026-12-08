-- ============================================================================
-- Week 4 Database Assignment: Advanced SQL Queries and Aggregations
-- Database: sales
-- ============================================================================

-- Select the sales database
USE sales;

-- ----------------------------------------------------------------------------
-- Question 1: Total Payment Amount by Latest Payment Dates
-- Show the total payment amount for each payment date from the payments table,
-- sorted by payment date in descending order, showing only the top 5 dates.
-- ----------------------------------------------------------------------------
SELECT paymentDate, SUM(amount) AS totalAmount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- ----------------------------------------------------------------------------
-- Question 2: Average Credit Limit by Customer
-- Find the average credit limit of each customer from the customers table,
-- displaying customerName, country, and the average credit limit, grouped by
-- customerName and country.
-- ----------------------------------------------------------------------------
SELECT customerName, country, AVG(creditLimit) AS averageCreditLimit
FROM customers
GROUP BY customerName, country;

-- ----------------------------------------------------------------------------
-- Question 3: Total Price of Ordered Products
-- Find the total price of products ordered from the orderdetails table,
-- displaying productCode, quantityOrdered, and total price, grouped by
-- productCode and quantityOrdered.
-- ----------------------------------------------------------------------------
SELECT productCode, quantityOrdered, SUM(quantityOrdered * priceEach) AS totalPrice
FROM orderdetails
GROUP BY productCode, quantityOrdered;

-- ----------------------------------------------------------------------------
-- Question 4: Highest Payment Amount per Check Number
-- Find the highest payment amount for each check number from the payments
-- table, displaying checkNumber and the highest amount paid, grouped by
-- checkNumber.
-- ----------------------------------------------------------------------------
SELECT checkNumber, MAX(amount) AS highestAmount
FROM payments
GROUP BY checkNumber;
