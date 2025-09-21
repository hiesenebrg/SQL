-- Table: Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Country VARCHAR(50)
);

-- Table: Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE,
    CustomerID INT,  -- foreign key referencing Customers
    Amount DECIMAL(10,2)
);

-- Insert sample data into Customers
INSERT INTO Customers (CustomerID, CustomerName, Country) VALUES
(1, 'Alice', 'USA'),
(2, 'Bob', 'UK'),
(3, 'Charlie', 'Canada'),
(4, 'Diana', 'Australia');

-- Insert sample data into Orders
INSERT INTO Orders (OrderID, OrderDate, CustomerID, Amount) VALUES
(100, '2025-09-01', 1, 250.00),
(101, '2025-09-03', 2, 125.00),
(102, '2025-09-05', 5, 300.00),  -- note: CustomerID=5 does not exist in Customers
(103, '2025-09-07', 3, 75.00);

-- Get all orders along with the customer name, but only for those orders
-- where the customer exists in the Customers table.
SELECT
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Amount,
    Customers.CustomerID,
    Customers.CustomerName
FROM Orders
INNER JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID;

/*
-- Expected result:
OrderID | OrderDate  | Amount  | CustomerID | CustomerName
100     | 2025-09-01 | 250.00  | 1          | Alice
101     | 2025-09-03 | 125.00  | 2          | Bob
103     | 2025-09-07 | 75.00   | 3          | Charlie

-- Note: OrderID 102 is excluded because CustomerID=5 is not in Customers
*/

SELECT
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Amount,
    Customers.CustomerID,
    Customers.CustomerName
FROM Orders
LEFT JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID;

/*
-- Expected result:
OrderID | OrderDate  | Amount  | CustomerID | CustomerName
100     | 2025-09-01 | 250.00  | 1          | Alice
101     | 2025-09-03 | 125.00  | 2          | Bob
102     | 2025-09-05 | 300.00  | NULL       | NULL      -- no matching customer
103     | 2025-09-07 | 75.00   | 3          | Charlie
*/


SELECT
    Orders.OrderID,
    Orders.OrderDate,
    Orders.Amount,
    Customers.CustomerID,
    Customers.CustomerName
FROM Orders
RIGHT JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID;

/*
-- Expected result:
OrderID | OrderDate  | Amount  | CustomerID | CustomerName
100     | 2025-09-01 | 250.00  | 1          | Alice
101     | 2025-09-03 | 125.00  | 2          | Bob
NULL    | NULL       | NULL    | 4          | Diana     -- customer with no orders
103     | 2025-09-07 | 75.00   | 3          | Charlie
*/

SELECT o.OrderID, o.OrderDate, o.Amount, c.CustomerName
FROM Orders AS o
LEFT JOIN Customers AS c
  ON o.CustomerID = c.CustomerID;


-- FULL OUTER JOIN returns all rows from both tables.
-- Where there is no match, the missing side is filled with NULLs.

SELECT
    c.CustomerID,
    c.CustomerName,
    o.OrderID,
    o.Amount
FROM Customers c
FULL OUTER JOIN Orders o
    ON c.CustomerID = o.CustomerID;

/*
Example outcome:
- Customers with orders → show both details.
- Customers without orders → OrderID and Amount = NULL.
- Orders without valid customer → CustomerName = NULL.
*/

-- A SELF JOIN is when a table is joined with itself.
-- Useful for hierarchical or relational data (e.g., employees and managers).

-- Example: Employees table with ManagerID pointing back to EmployeeID
SELECT
    e.EmployeeID,
    e.EmployeeName,
    m.EmployeeName AS ManagerName
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerID = m.EmployeeID;

/*
This query shows each employee along with their manager.
If an employee has no manager (ManagerID NULL), ManagerName will be NULL.
*/

-- CROSS JOIN creates a Cartesian product (every row of table A with every row of table B).
-- No ON condition is used.

SELECT
    c.CustomerName,
    p.ProductName
FROM Customers c
CROSS JOIN Products p;

/*
If Customers has 5 rows and Products has 4 rows,
the result will be 5 × 4 = 20 rows.
Often used for generating combinations.
*/

-- FULL OUTER JOIN with filtering using WHERE
SELECT
    c.CustomerName,
    o.OrderID,
    o.Amount
FROM Customers c
FULL OUTER JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.Amount > 200 OR c.Country = 'USA';

/*
This gives all customers (even without orders)
and all orders (even without valid customers),
but then filters to only show:
- Orders with Amount > 200
- OR Customers from USA
*/