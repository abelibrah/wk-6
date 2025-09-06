

-- Question 1 🧑‍💼
-- Get firstName, lastName, email, and officeCode of all employees
-- Use INNER JOIN between employees and offices on officeCode
SELECT
  e.firstName,
  e.lastName,
  e.email,
  e.officeCode
FROM employees AS e
INNER JOIN offices AS o
  ON e.officeCode = o.officeCode;

-- =========================================

-- Question 2 🛍️
-- Get productName, productVendor, and productLine from products
-- Use LEFT JOIN with productlines on productLine
SELECT
  p.productName,
  p.productVendor,
  p.productLine
FROM products AS p
LEFT JOIN productlines AS pl
  ON p.productLine = pl.productLine;

-- =========================================

-- Question 3 📦
-- Retrieve orderDate, shippedDate, status, and customerNumber
-- Use RIGHT JOIN between customers and orders on customerNumber
-- Return only the first 10 orders (earliest by orderDate)
SELECT
  o.orderDate,
  o.shippedDate,
  o.status,
  o.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o
  ON c.customerNumber = o.customerNumber
ORDER BY o.orderDate ASC
LIMIT 10;  -- For MySQL/PostgreSQL
-- If you are using SQL Server, replace the last line with:
-- OFFSET 0 ROWS FETCH FIRST 10 ROWS ONLY;
-- or simply use: SELECT TOP 10 ...
