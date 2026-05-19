-- Create Restaurant Database
CREATE DATABASE Restaurant_Management;

-- Select Database
USE Restaurant_Management;

-- ==================================================
-- Employees Table
-- Stores employees information
-- ==================================================
CREATE TABLE Employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,  -- Employee ID
    
    name VARCHAR(50) NOT NULL,              -- Employee name
    
    phone VARCHAR(15),                      -- Phone number
    
    role ENUM('chef', 'waiter', 'cashier') 
        NOT NULL DEFAULT 'chef',            -- Employee role
    
    address VARCHAR(100) NOT NULL,          -- Address
    
    Salary DECIMAL(10,2) NOT NULL,          -- Salary amount

    CHECK (Salary > 2000)                   -- Salary must be greater than 2000
);

-- ==================================================
-- Customer Table
-- Stores customer information
-- ==================================================
CREATE TABLE Customer (
    cust_id INT AUTO_INCREMENT PRIMARY KEY, -- Customer ID
    
    name VARCHAR(50) NOT NULL,              -- Customer name
    
    phone VARCHAR(15),                      -- Phone number
    
    address VARCHAR(100) NOT NULL,          -- Address
    
    email VARCHAR(100) UNIQUE NOT NULL      -- Unique email
);

-- ==================================================
-- Menu Table
-- Stores menu items
-- ==================================================
CREATE TABLE Menu (
    item_id INT AUTO_INCREMENT PRIMARY KEY, -- Item ID
    
    price DECIMAL(10,2) NOT NULL,           -- Item price
    
    name VARCHAR(50) NOT NULL,              -- Item name
    
    category VARCHAR(30) NOT NULL,          -- Item category
    
    is_available BOOLEAN NOT NULL DEFAULT TRUE -- Item availability
);

-- ==================================================
-- Orders Table
-- Stores customer orders
-- ==================================================
CREATE TABLE `Orders` (
    ord_id INT AUTO_INCREMENT PRIMARY KEY,  -- Order ID
    
    order_date DATE NOT NULL,               -- Order date
    
    emp_id INT,                             -- Employee handling order
    
    cust_id INT,                            -- Customer ID

    -- Foreign key for employee
    CONSTRAINT fk_order_employee 
        FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
        ON DELETE SET NULL ON UPDATE CASCADE,

    -- Foreign key for customer
    CONSTRAINT fk_order_customer 
        FOREIGN KEY (cust_id) REFERENCES Customer(cust_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ==================================================
-- Order_Item Table
-- Stores order details
-- ==================================================
CREATE TABLE Order_Item (
    id INT AUTO_INCREMENT PRIMARY KEY,      -- Record ID
    
    ord_id INT NOT NULL,                    -- Order ID
    
    item_id INT NOT NULL,                   -- Menu item ID
    
    price DECIMAL(10,2) NOT NULL,           -- Item price at order time
    
    quantity INT NOT NULL,                  -- Ordered quantity

    UNIQUE (ord_id, item_id),               -- Prevent duplicate items in same order

    -- Foreign key for orders
    CONSTRAINT fk_orderitem_order
        FOREIGN KEY (ord_id) REFERENCES `Orders`(ord_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    -- Foreign key for menu items
    CONSTRAINT fk_orderitem_menu
        FOREIGN KEY (item_id) REFERENCES Menu(item_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ==================================================
-- Inventory Table
-- Stores inventory information
-- ==================================================
CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY, -- Inventory ID
    
    quantity INT NOT NULL,                       -- Available quantity
    
    status BOOLEAN NOT NULL DEFAULT TRUE,        -- Item status
    
    last_update DATE NOT NULL,                   -- Last update date
    
    item_id INT,                                 -- Menu item ID

    -- Foreign key for menu
    CONSTRAINT fk_inventory_menu
        FOREIGN KEY (item_id) REFERENCES Menu(item_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ==================================================
-- QUERIES
-- ==================================================

-- Display all employees
SELECT * FROM Employees;

-- Display employees sorted by salary descending
SELECT *
FROM Employees
ORDER BY Salary DESC;

-- Display top 5 highest salaries
SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 5;

-- Display customers from Giza
SELECT * FROM Customer 
WHERE address = 'Giza';

-- Display first 10 customers alphabetically
SELECT * FROM Customer 
ORDER BY name ASC
LIMIT 10;

-- Display available menu items
SELECT * FROM Menu 
WHERE is_available = 1;

-- Display top 3 most expensive menu items
SELECT * FROM Menu 
ORDER BY price DESC
LIMIT 3;

-- Display orders after specific date
SELECT *
FROM `Orders`
WHERE order_date >= '2026-05-10'
ORDER BY order_date ASC;

-- Display items with quantity greater than 2
SELECT *
FROM Order_Item
WHERE quantity > 2
ORDER BY quantity DESC;

-- Count employees by role
SELECT role,COUNT(*) AS total_employees
FROM Employees
GROUP BY role;

-- Calculate total salaries by role
SELECT role,SUM(Salary) AS total_salary
FROM Employees
GROUP BY role;

-- Get minimum and maximum price for each category
SELECT category, MIN(price) AS min_price, MAX(price) AS max_price
FROM Menu
GROUP BY category;

-- Employees with more than 2 orders
SELECT emp_id,COUNT(*) AS total_orders
FROM `Orders`
GROUP BY emp_id
HAVING COUNT(*) > 2;

-- Orders with total value greater than 200
SELECT ord_id, SUM(price * quantity) AS total_order_value
FROM Order_Item
GROUP BY ord_id
HAVING total_order_value > 200;

-- ==================================================
-- JOIN QUERIES
-- ==================================================

-- Count total orders for each employee
SELECT e.name AS employee_name,
COALESCE(COUNT(o.ord_id),0) AS total_orders
FROM Employees e

LEFT JOIN `Orders`o 
ON e.emp_id = o.emp_id

GROUP BY e.emp_id, e.name

ORDER BY total_orders DESC;

-- Calculate total amount paid by each customer
SELECT c.name AS customer_name,
SUM(oi.quantity*oi.price) AS total_price
FROM Customer c

JOIN `Orders`o 
ON c.cust_id = o.cust_id

JOIN Order_Item oi 
ON o.ord_id = oi.ord_id

GROUP BY c.cust_id,c.name

ORDER BY total_price ASC;

-- Display orders with customer and employee names
SELECT 
    o.ord_id,
    o.order_date,
    c.name AS customer_name,
    e.name AS employee_name

FROM `Orders`o

JOIN Customer c 
ON o.cust_id = c.cust_id

JOIN Employees e 
ON o.emp_id = e.emp_id

ORDER BY o.order_date ASC;

-- Display order item details
SELECT 
    o.ord_id,
    m.name AS item_name,
    oi.quantity,
    oi.price,
    
    -- Calculate item total price
    (oi.price * oi.quantity) AS total_item_price

FROM `Orders` o

JOIN Order_Item oi 
ON o.ord_id = oi.ord_id

JOIN Menu m 
ON oi.item_id = m.item_id

ORDER BY o.ord_id;

-- Display inventory with menu items
SELECT 
    m.name AS item_name,
    i.quantity,
    i.status,
    i.last_update

FROM Menu m

LEFT JOIN Inventory i 
ON m.item_id = i.item_id

ORDER BY i.quantity ASC;

-- ==================================================
-- SUBQUERIES
-- ==================================================

-- Display menu items above average price
SELECT name, price
FROM Menu
WHERE price > (
    SELECT AVG(price)
    FROM Menu
)
ORDER BY price DESC;

-- Employees with above average number of orders
SELECT e.name
FROM Employees e
WHERE e.emp_id IN (
    SELECT o.emp_id
    FROM `Orders` o
    
    GROUP BY o.emp_id
    
    HAVING COUNT(*) > (
        SELECT AVG(order_count)
        FROM (
            SELECT COUNT(*) AS order_count
            FROM `Orders`
            GROUP BY emp_id
        ) AS avg_orders
    )
);

-- Employees who handled orders
SELECT name
FROM Employees
WHERE emp_id IN (
    SELECT emp_id 
    FROM `Orders`
);

-- Orders containing expensive items
SELECT ord_id
FROM Order_Item
WHERE item_id IN (
    SELECT item_id
    FROM Menu
    WHERE price > 100
);