CREATE DATABASE Restaurant_Management;
USE Restaurant_Management;

-- ==================================================
-- Employees Table
-- ==================================================
CREATE TABLE Employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,  
    name VARCHAR(50) NOT NULL,              
    phone VARCHAR(15),                      
    role ENUM('chef', 'waiter', 'cashier') 
        NOT NULL DEFAULT 'chef',
    address VARCHAR(100) NOT NULL,         
    Salary DECIMAL(10,2) NOT NULL,
    

    CHECK (Salary > 2000)
);

-- ==================================================
-- Customer Table
-- ==================================================
CREATE TABLE Customer (
    cust_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- ==================================================
-- Menu Table
-- ==================================================
CREATE TABLE Menu (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    price DECIMAL(10,2) NOT NULL,
    name VARCHAR(50) NOT NULL,
    category VARCHAR(30) NOT NULL,    
    is_available BOOLEAN NOT NULL DEFAULT TRUE
);

-- ==================================================
-- Orders Table
-- ==================================================
CREATE TABLE `Orders` (
    ord_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    emp_id INT,
    cust_id INT,

    CONSTRAINT fk_order_employee 
        FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
        ON DELETE SET NULL ON UPDATE CASCADE,

    CONSTRAINT fk_order_customer 
        FOREIGN KEY (cust_id) REFERENCES Customer(cust_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ==================================================
-- Order_Item Table 
-- ==================================================
CREATE TABLE Order_Item (
    id INT AUTO_INCREMENT PRIMARY KEY,  
    
    ord_id INT NOT NULL,
    item_id INT NOT NULL,
    
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,

    UNIQUE (ord_id, item_id),

    CONSTRAINT fk_orderitem_order
        FOREIGN KEY (ord_id) REFERENCES `Orders`(ord_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    CONSTRAINT fk_orderitem_menu
        FOREIGN KEY (item_id) REFERENCES Menu(item_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- ==================================================
-- Inventory Table
-- ==================================================
CREATE TABLE Inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    quantity INT NOT NULL,
    
    status BOOLEAN NOT NULL DEFAULT TRUE,
    
    last_update DATE NOT NULL,
    item_id INT,

    CONSTRAINT fk_inventory_menu
        FOREIGN KEY (item_id) REFERENCES Menu(item_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);




INSERT INTO Employees (name, phone, role, address, Salary) VALUES
('Ahmed Hassan', '01012345671', 'chef', 'Cairo', 4500),
('Omar Ali', '01012345672', 'waiter', 'Giza', 3000),
('Mohamed Adel', '01012345673', 'cashier', 'Alexandria', 3200),
('Khaled Said', '01012345674', 'chef', 'Mansoura', 5000),
('Youssef Nabil', '01012345675', 'waiter', 'Tanta', 2800),
('Hossam Ahmed', '01012345676', 'chef', 'Zagazig', 5200),
('Mostafa Gamal', '01012345677', 'cashier', 'Suez', 3100),
('Ibrahim Tarek', '01012345678', 'waiter', 'Ismailia', 2900),
('Ali Mahmoud', '01012345679', 'chef', 'Cairo', 4800),
('Sherif Samy', '01012345680', 'waiter', 'Giza', 3000),
('Mina Adel', '01012345681', 'cashier', 'Fayoum', 3300),
('Tamer Fathy', '01012345682', 'chef', 'Aswan', 5500),
('Hany Mostafa', '01012345683', 'waiter', 'Luxor', 2700),
('Ayman Khaled', '01012345684', 'chef', 'Cairo', 4700),
('Walid Gamal', '01012345685', 'cashier', 'Port Said', 3400),
('Mahmoud Saad', '01012345686', 'waiter', 'Damietta', 2900),
('Rami Adel', '01012345687', 'chef', 'Cairo', 4900),
('Karim Taha', '01012345688', 'waiter', 'Giza', 3100),
('Islam Hossam', '01012345689', 'cashier', 'Sohag', 3000),
('Nour Ehab', '01012345690', 'chef', 'Cairo', 5100);

INSERT INTO Customer (name, phone, address, email) VALUES
('Sara Mohamed','0111111111','Cairo','sara1@gmail.com'),
('Ali Youssef','0111111112','Giza','ali1@gmail.com'),
('Mona Adel','0111111113','Alex','mona1@gmail.com'),
('Hassan Tarek','0111111114','Suez','hassan1@gmail.com'),
('Nour Ahmed','0111111115','Ismailia','nour1@gmail.com'),
('Yasmin Ali','0111111116','Cairo','yasmin1@gmail.com'),
('Omar Samir','0111111117','Giza','omar1@gmail.com'),
('Laila Mostafa','0111111118','Tanta','laila1@gmail.com'),
('Karim Adel','0111111119','Cairo','karim1@gmail.com'),
('Salma Hany','0111111120','Mansoura','salma1@gmail.com'),
('Ahmed Nasser','0111111121','Giza','ahmed2@gmail.com'),
('Mariam Taha','0111111122','Cairo','mariam1@gmail.com'),
('Hossam Ali','0111111123','Fayoum','hossam1@gmail.com'),
('Reem Khaled','0111111124','Luxor','reem1@gmail.com'),
('Mostafa Hassan','0111111125','Aswan','mostafa1@gmail.com'),
('Nada Youssef','0111111126','Cairo','nada1@gmail.com'),
('Tamer Adel','0111111127','Giza','tamer1@gmail.com'),
('Dina Samy','0111111128','Sohag','dina1@gmail.com'),
('Eslam Mahmoud','0111111129','Alex','eslam1@gmail.com'),
('Heba Saad','0111111130','Port Said','heba1@gmail.com'),
('Kareem Fathy','0111111131','Damietta','kareem1@gmail.com'),
('Amira Tarek','0111111132','Cairo','amira1@gmail.com'),
('Ola Nabil','0111111133','Giza','ola1@gmail.com'),
('Mohamed Ali','0111111134','Suez','mohamed3@gmail.com'),
('Rana Adel','0111111135','Mansoura','rana1@gmail.com'),
('Hani Samir','0111111136','Cairo','hani1@gmail.com'),
('Mina Youssef','0111111137','Giza','mina1@gmail.com'),
('Shrouk Ahmed','0111111138','Tanta','shrouk1@gmail.com'),
('Youssef Hany','0111111139','Cairo','youssef1@gmail.com'),
('Farah Ali','0111111140','Fayoum','farah1@gmail.com'),
('Ziad Adel','0111111141','Luxor','ziad1@gmail.com'),
('Nadine Tarek','0111111142','Aswan','nadine1@gmail.com'),
('Ahmed Samy','0111111143','Cairo','ahmed4@gmail.com'),
('Mona Hassan','0111111144','Giza','mona2@gmail.com'),
('Omar Nabil','0111111145','Sohag','omar2@gmail.com'),
('Lina Taha','0111111146','Alex','lina1@gmail.com'),
('Hussein Adel','0111111147','Cairo','hussein1@gmail.com'),
('Mayar Ahmed','0111111148','Giza','mayar1@gmail.com'),
('Abdelrahman Ali','0111111149','Suez','abdo1@gmail.com'),
('Nour Samy','0111111150','Mansoura','nour2@gmail.com');

INSERT INTO Menu (price, name, category, is_available) VALUES
(80,'Chicken Burger','Fast Food',1),
(70,'Beef Burger','Fast Food',1),
(50,'Fries','Sides',1),
(40,'Cola','Drinks',1),
(120,'Grilled Chicken','Main',1),
(150,'Steak','Main',1),
(90,'Pasta Alfredo','Main',1),
(60,'Caesar Salad','Salad',1),
(30,'Water','Drinks',1),
(110,'Shawarma','Fast Food',1),
(100,'Pizza Margherita','Fast Food',1),
(130,'Pizza Pepperoni','Fast Food',1),
(85,'Rice Chicken','Main',1),
(95,'Fish Fillet','Main',1),
(55,'Soup','Starter',1),
(65,'Garlic Bread','Sides',1),
(75,'Chicken Wrap','Fast Food',1),
(45,'Tea','Drinks',1),
(60,'Coffee','Drinks',1),
(140,'Mixed Grill','Main',1),
(160,'Seafood Platter','Main',1),
(70,'Falafel','Fast Food',1),
(50,'Hummus','Starter',1),
(200,'Family Meal','Combo',1),
(180,'King Burger','Fast Food',1),
(90,'Chicken Pasta','Main',1),
(110,'Beef Shawarma','Fast Food',1),
(120,'Grilled Fish','Main',1),
(100,'Cheese Burger','Fast Food',1),
(150,'Special Platter','Combo',1);

INSERT INTO `Orders` (order_date, emp_id, cust_id) VALUES
('2026-05-01',1,1),
('2026-05-01',2,2),
('2026-05-02',3,3),
('2026-05-02',4,4),
('2026-05-03',5,5),
('2026-05-03',6,6),
('2026-05-04',7,7),
('2026-05-04',8,8),
('2026-05-05',9,9),
('2026-05-05',10,10),
('2026-05-06',11,11),
('2026-05-06',12,12),
('2026-05-07',13,13),
('2026-05-07',14,14),
('2026-05-08',15,15),
('2026-05-08',16,16),
('2026-05-09',17,17),
('2026-05-09',18,18),
('2026-05-10',19,19),
('2026-05-10',20,20),
('2026-05-11',1,21),
('2026-05-11',2,22),
('2026-05-12',3,23),
('2026-05-12',4,24),
('2026-05-13',5,25),
('2026-05-13',6,26),
('2026-05-14',7,27),
('2026-05-14',8,28),
('2026-05-15',9,29),
('2026-05-15',10,30),
('2026-05-16',11,31),
('2026-05-16',12,32),
('2026-05-17',13,33),
('2026-05-17',14,34),
('2026-05-18',15,35),
('2026-05-18',16,36),
('2026-05-19',17,37),
('2026-05-19',18,38),
('2026-05-20',19,39),
('2026-05-20',20,40);

INSERT INTO Order_Item (ord_id, item_id, price, quantity) VALUES
(1,1,80,2),(1,4,40,1),
(2,2,70,1),(2,5,120,1),
(3,3,50,3),(3,6,150,1),
(4,7,90,2),(4,8,60,1),
(5,9,30,4),(5,10,110,1),
(6,11,100,2),(6,12,130,1),
(7,13,85,1),(7,14,95,1),
(8,15,55,2),(8,16,65,1),
(9,17,75,2),(9,18,45,3),
(10,19,60,2),(10,20,140,1),
(11,21,160,1),(11,22,70,2),
(12,23,50,2),(12,24,200,1),
(13,25,180,1),(13,26,90,2),
(14,27,110,1),(14,28,120,1),
(15,29,100,2),(15,30,150,1),
(16,1,80,1),(16,2,70,2),
(17,3,50,3),(17,4,40,2),
(18,5,120,1),(18,6,150,1),
(19,7,90,2),(19,8,60,1),
(20,9,30,5),(20,10,110,1),
(21,11,100,2),(21,12,130,1),
(22,13,85,1),(22,14,95,2),
(23,15,55,3),(23,16,65,1),
(24,17,75,2),(24,18,45,2),
(25,19,60,1),(25,20,140,1);

INSERT INTO Inventory (quantity, status, last_update, item_id) VALUES
(50,1,'2026-05-01',1),
(40,1,'2026-05-01',2),
(60,1,'2026-05-01',3),
(70,1,'2026-05-01',4),
(30,1,'2026-05-02',5),
(25,1,'2026-05-02',6),
(45,1,'2026-05-02',7),
(55,1,'2026-05-02',8),
(80,1,'2026-05-03',9),
(35,1,'2026-05-03',10),
(65,1,'2026-05-03',11),
(75,1,'2026-05-03',12),
(50,1,'2026-05-04',13),
(40,1,'2026-05-04',14),
(30,1,'2026-05-04',15),
(60,1,'2026-05-04',16),
(45,1,'2026-05-05',17),
(55,1,'2026-05-05',18),
(70,1,'2026-05-05',19),
(80,1,'2026-05-05',20);

--queries

SELECT * FROM Employees;

SELECT *
FROM Employees
ORDER BY Salary DESC;

SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 5;

SELECT * FROM Customer 
WHERE address = 'Giza';

SELECT * FROM Customer 
ORDER BY name ASC
LIMIT 10;

SELECT * FROM Menu 
WHERE is_available = 1;

SELECT * FROM Menu 
ORDER BY price DESC
LIMIT 3;

SELECT *
FROM `Orders`
WHERE order_date >= '2026-05-10'
ORDER BY order_date ASC;

SELECT *
FROM Order_Item
WHERE quantity > 2
ORDER BY quantity DESC;

SELECT role,COUNT(*) AS total_employees
FROM Employees
GROUP BY role;

SELECT role,SUM(Salary) AS total_salary
FROM Employees
GROUP BY role;

SELECT category, MIN(price) AS min_price, MAX(price) AS max_price
FROM Menu
GROUP BY category;

SELECT emp_id,COUNT(*) AS total_orders
FROM `Orders`
GROUP BY emp_id
HAVING COUNT(*) > 2;

SELECT ord_id, SUM(price * quantity) AS total_order_value
FROM Order_Item
GROUP BY ord_id
HAVING total_order_value > 200;

-- JOIN QUERIES

SELECT e.name AS employee_name,
COALESCE(COUNT(o.ord_id),0) AS total_orders
FROM Employees e
LEFT JOIN `Orders`o ON e.emp_id = o.emp_id
GROUP BY e.emp_id, e.name
ORDER BY total_orders DESC;

SELECT c.name AS customer_name,
SUM(oi.quantity*oi.price) AS total_price
FROM Customer c
JOIN `Orders`o ON c.cust_id = o.cust_id
JOIN Order_Item oi ON o.ord_id = oi.ord_id
GROUP BY c.cust_id,c.name
ORDER BY total_price ASC;

SELECT 
    o.ord_id,
    o.order_date,
    c.name AS customer_name,
    e.name AS employee_name
    FROM `Orders`o
    JOIN Customer c ON o.cust_id = c.cust_id
    JOIN Employees e ON o.emp_id = e.emp_id
    ORDER BY o.order_date ASC;

    SELECT 
    o.ord_id,
    m.name AS item_name,
    oi.quantity,
    oi.price,
    (oi.price * oi.quantity) AS total_item_price
FROM `Orders` o
JOIN Order_Item oi ON o.ord_id = oi.ord_id
JOIN Menu m ON oi.item_id = m.item_id
ORDER BY o.ord_id;

SELECT 
    m.name AS item_name,
    i.quantity,
    i.status,
    i.last_update
FROM Menu m
LEFT JOIN Inventory i ON m.item_id = i.item_id
ORDER BY i.quantity ASC;

-- SUBQUERIES

SELECT name, price
FROM Menu
WHERE price > (
    SELECT AVG(price)
    FROM Menu
)
ORDER BY price DESC;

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

SELECT name
FROM Employees
WHERE emp_id IN (SELECT emp_id FROM `Orders`);

SELECT ord_id
FROM Order_Item
WHERE item_id IN (
    SELECT item_id
    FROM Menu
    WHERE price > 100
);