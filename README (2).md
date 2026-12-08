# Week 4 Database Assignment: Advanced SQL Queries and Aggregations

## Overview
This repository contains the SQL solutions for the **Week 4 Database Assignment: Advanced SQL Queries and Aggregations** using the `sales` relational database. The queries demonstrate aggregate functions (`SUM()`, `AVG()`, `MAX()`), grouping with `GROUP BY`, sorting with `ORDER BY`, and row restriction with `LIMIT`.

## Repository Structure
```text
week-4-sql-assignment/
├── answers.sql   # Complete SQL queries for Questions 1–4
└── README.md     # Project documentation and setup instructions
```

## Database Setup & Prerequisites
- **Database Management System:** MySQL (tested with MySQL Workbench)
- **Target Database:** `sales`

Ensure the `sales` database is selected before running the queries:
```sql
SHOW DATABASES;
USE sales;
```

## Assignment Questions Covered (`answers.sql`)
1. **Total Payment Amount by Latest Payment Dates:** Calculates `SUM(amount)` for each `paymentDate` from `payments`, sorted by `paymentDate` in descending order and limited to the top 5 latest dates (`LIMIT 5`).
2. **Average Credit Limit by Customer:** Computes `AVG(creditLimit)` for each customer from `customers`, grouped by `customerName` and `country`.
3. **Total Price of Ordered Products:** Calculates total ordered value (`SUM(quantityOrdered * priceEach)`) from `orderdetails`, grouped by `productCode` and `quantityOrdered`.
4. **Highest Payment Amount per Check Number:** Finds `MAX(amount)` for each `checkNumber` from `payments`, grouped by `checkNumber`.

## How to Run
1. Open **MySQL Workbench** and connect to your local MySQL server.
2. Open `answers.sql` (**File → Open SQL Script...**).
3. Execute the script using the **Execute** button (lightning bolt icon) or press `Ctrl + Enter` (`Cmd + Enter` on macOS) to run individual queries.
