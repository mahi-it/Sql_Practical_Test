-- Create and use the database
CREATE DATABASE E_Commerce_Management;
USE E_Commerce_Management;

-- Create Table Categories
CREATE TABLE Categories(category_id INT PRIMARY KEY,
                        category_name varchar(50));

-- Insert values in categories table
INSERT INTO Categories(category_id, category_name)
VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Footwear'),
(4, 'Books'),
(5, 'Furniture'),
(6, 'Groceries'),
(7, 'Sports'),
(8, 'Beauty'),
(9, 'Toys'),
(10, 'Jewellery'),
(11, 'Mobile Accessories'),
(12, 'Home Appliances'),
(13, 'Stationery'),
(14, 'Kitchen Items'),
(15, 'Bags');

-- retrieve the categories table
SELECT * from categories;

-- Create Products Tables
CREATE TABLE Products(product_id INT PRIMARY KEY,
                      name varchar(90),
                      category_id INT NOT NULL,
                      price DECIMAL(10,2),
                      stock_quantity INT,
                      added_Date DATE,
                      Foreign Key (category_id) References Categories(category_id));


-- Insert values in product table
INSERT INTO Products
(product_id, name, category_id, price, stock_quantity, added_date)
VALUES
(1, 'Laptop', 1, 55000.00, 20, '2026-01-01'),
(2, 'Smartphone', 1, 25000.00, 35, '2026-01-02'),
(3, 'T-Shirt', 2, 599.00, 100, '2026-01-03'),
(4, 'Jeans', 2, 1299.00, 50, '2026-01-04'),
(5, 'Running Shoes', 3, 2499.00, 30, '2026-01-05'),
(6, 'Python Book', 4, 499.00, 40, '2026-01-06'),
(7, 'Office Chair', 5, 4500.00, 15, '2026-01-07'),
(8, 'Rice Bag', 6, 800.00, 60, '2026-01-08'),
(9, 'Football', 7, 899.00, 25, '2026-01-09'),
(10, 'Face Cream', 8, 350.00, 45, '2026-01-10'),
(11, 'Toy Car', 9, 299.00, 70, '2026-01-11'),
(12, 'Gold Ring', 10, 15000.00, 10, '2026-01-12'),
(13, 'Mobile Charger', 11, 499.00, 80, '2026-01-13'),
(14, 'Mixer Grinder', 12, 3200.00, 18, '2026-01-14'),
(15, 'School Bag', 15, 999.00, 55, '2026-01-15');

-- retrieve the categories table
SELECT * from Products;

-- Create Customers Table
CREATE Table Customers(customer_id INT PRIMARY KEY,
                       name VARCHAR(90),
                       email varchar(90) UNIQUE,
                       phone_number varchar(20),
                       address varchar(200),
                       registration_date date );

-- making email unique
ALTER TABLE Customers
ADD CONSTRAINT email UNIQUE (email);

-- Insert values in customers table
INSERT INTO Customers
(customer_id, name, email, phone_number, address, registration_date)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Pune', '2026-01-01'),
(2, 'Priya Patil', 'priya@gmail.com', '9876543211', 'Mumbai', '2026-01-02'),
(3, 'Amit Verma', 'amit@gmail.com', '9876543212', 'Delhi', '2026-01-03'),
(4, 'Sneha Joshi', 'sneha@gmail.com', '9876543213', 'Nashik', '2026-01-04'),
(5, 'Rohan Gupta', 'rohan@gmail.com', '9876543214', 'Nagpur', '2026-01-05'),
(6, 'Neha Singh', 'neha@gmail.com', '9876543215', 'Jaipur', '2026-01-06'),
(7, 'Akash Kumar', 'akash@gmail.com', '9876543216', 'Bangalore', '2026-01-07'),
(8, 'Pooja Desai', 'pooja@gmail.com', '9876543217', 'Surat', '2026-01-08'),
(9, 'Vikas Yadav', 'vikas@gmail.com', '9876543218', 'Indore', '2026-01-09'),
(10, 'Anjali Mehta', 'anjali@gmail.com', '9876543219', 'Ahmedabad', '2026-01-10'),
(11, 'Karan Shah', 'karan@gmail.com', '9876543220', 'Pune', '2026-01-11'),
(12, 'Simran Kaur', 'simran@gmail.com', '9876543221', 'Chandigarh', '2026-01-12'),
(13, 'Nikhil Pawar', 'nikhil@gmail.com', '9876543222', 'Kolhapur', '2026-01-13'),
(14, 'Isha Kulkarni', 'isha@gmail.com', '9876543223', 'Thane', '2026-01-14'),
(15, 'Arjun Reddy', 'arjun@gmail.com', '9876543224', 'Hyderabad', '2026-01-15');

-- retrieve the customers table 
Select * from customers;

-- create table Orders
CREATE TABLE Orders(order_id INT PRIMARY KEY,
                    customer_id INT,
                    order_date date,
                    total_amount decimal(10,2),
                    status varchar(25),
                    FOREIGN KEY (customer_id) references Customers(customer_id));

-- Insert values into orders table
INSERT INTO Orders
(order_id, customer_id, order_date, total_amount, status)
VALUES
(1, 1, '2026-02-01', 55000.00, 'Delivered'),
(2, 2, '2026-02-02', 25000.00, 'Shipped'),
(3, 3, '2026-02-03', 599.00, 'Pending'),
(4, 4, '2026-02-04', 1299.00, 'Delivered'),
(5, 5, '2026-02-05', 2499.00, 'Shipped'),
(6, 6, '2026-02-06', 499.00, 'Delivered'),
(7, 7, '2026-02-07', 4500.00, 'Pending'),
(8, 8, '2026-02-08', 800.00, 'Delivered'),
(9, 9, '2026-02-09', 899.00, 'Cancelled'),
(10, 10, '2026-02-10', 350.00, 'Shipped'),
(11, 11, '2026-02-11', 299.00, 'Delivered'),
(12, 12, '2026-02-12', 15000.00, 'Pending'),
(13, 13, '2026-02-13', 499.00, 'Delivered'),
(14, 14, '2026-02-14', 3200.00, 'Shipped'),
(15, 15, '2026-02-15', 999.00, 'Delivered');

-- retrieve the orders table 
SELECT * from Orders;

-- Create table order_items
CREATE TABLE Order_Items(order_item_id INT PRIMARY KEY,
                          order_id INT ,
                          product_id INT,
                         quantity INT,
                         subtotal DECIMAL(10,2),
                         Foreign key (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
                         FOREIGN KEY (product_id) REFERENCES products(product_id) );

-- insert values in order_items table
INSERT INTO Order_Items
(order_item_id, order_id, product_id, quantity, subtotal)
VALUES
(1, 1, 1, 1, 55000.00),
(2, 2, 2, 1, 25000.00),
(3, 3, 3, 1, 599.00),
(4, 4, 4, 1, 1299.00),
(5, 5, 5, 1, 2499.00),
(6, 6, 6, 1, 499.00),
(7, 7, 7, 1, 4500.00),
(8, 8, 8, 1, 800.00),
(9, 9, 9, 1, 899.00),
(10, 10, 10, 1, 350.00),
(11, 11, 11, 1, 299.00),
(12, 12, 12, 1, 15000.00),
(13, 13, 13, 1, 499.00),
(14, 14, 14, 1, 3200.00),
(15, 15, 15, 1, 999.00);

-- retrieve the order_items table 
SELECT * from Order_Items;

-- create payments table 
CREATE table Payments(
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date date,
    payment_method varchar(25),
    payment_status VARCHAR(25),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
);

-- Insert values in payments table
INSERT INTO Payments
(payment_id, order_id, payment_date, payment_method, payment_status)
VALUES
(1, 1, '2026-02-01', 'Credit Card', 'Paid'),
(2, 2, '2026-02-02', 'UPI', 'Paid'),
(3, 3, '2026-02-03', 'PayPal', 'Pending'),
(4, 4, '2026-02-04', 'UPI', 'Paid'),
(5, 5, '2026-02-05', 'Credit Card', 'Paid'),
(6, 6, '2026-02-06', 'PayPal', 'Paid'),
(7, 7, '2026-02-07', 'UPI', 'Pending'),
(8, 8, '2026-02-08', 'Credit Card', 'Paid'),
(9, 9, '2026-02-09', 'PayPal', 'Failed'),
(10, 10, '2026-02-10', 'UPI', 'Paid'),
(11, 11, '2026-02-11', 'Credit Card', 'Paid'),
(12, 12, '2026-02-12', 'UPI', 'Pending'),
(13, 13, '2026-02-13', 'PayPal', 'Paid'),
(14, 14, '2026-02-14', 'Credit Card', 'Paid'),
(15, 15, '2026-02-15', 'UPI', 'Paid');

-- retrieve payments table
SELECT * from Payments;

-- create shipping table 
Create TABLE Shipping (shipping_id INT PRIMARY KEY,
                       order_id INT ,
                       shipping_date DATE,
                       delivery_date date,
                       Shipping_status varchar(25),
                       FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
                       );

-- insert values in shipping table 
INSERT INTO Shipping
(shipping_id, order_id, shipping_date, delivery_date, shipping_status)
VALUES
(1, 1, '2026-02-02', '2026-02-05', 'Delivered'),
(2, 2, '2026-02-03', NULL, 'In Transit'),
(3, 3, NULL, NULL, 'Dispatched'),
(4, 4, '2026-02-05', '2026-02-08', 'Delivered'),
(5, 5, '2026-02-06', NULL, 'In Transit'),
(6, 6, '2026-02-07', '2026-02-10', 'Delivered'),
(7, 7, NULL, NULL, 'Dispatched'),
(8, 8, '2026-02-09', '2026-02-12', 'Delivered'),
(9, 9, NULL, NULL, 'Dispatched'),
(10, 10, '2026-02-11', NULL, 'In Transit'),
(11, 11, '2026-02-12', '2026-02-15', 'Delivered'),
(12, 12, NULL, NULL, 'Dispatched'),
(13, 13, '2026-02-14', '2026-02-17', 'Delivered'),
(14, 14, '2026-02-15', NULL, 'In Transit'),
(15, 15, '2026-02-16', '2026-02-19', 'Delivered');

-- retrieve shipping table
SELECT * from Shipping;

-- Insert a new product
INSERT INTO Products
(product_id, name, category_id, price, stock_quantity, added_date)
VALUES
(16, 'Wireless Mouse', 1, 799.00, 50, '2026-12-22');

-- View products
SELECT * from products;

-- Insert a new customer
INSERT INTO Customers
(customer_id, name, email, phone_number, address, registration_date)
VALUES
(16, 'Aarav Sharma', 'aarav@gmail.com',
'9876501234', 'Pune', '2026-12-22');

-- View customers
Select * from customers;

-- Insert a new order
INSERT INTO Orders
(order_id, customer_id, order_date, total_amount, status)
VALUES
(16, 16, '2026-12-22', 799.00, 'Pending');

-- View orders
Select * from orders;

-- Reduce stock after placing an order
Update Products 
SET stock_quantity = stock_quantity - 1
where product_id = 16;

-- Delete cancelled orders older than 30 days
DELETE FROM Orders
WHERE status = 'Cancelled'
AND order_date < DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- View orders after deletion
select * from orders;

-- Find orders from the last 6 months
SELECT *
FROM Orders
WHERE order_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- Show the 5 most expensive products
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 5;

-- Add more orders for a customer
INSERT INTO Orders
(order_id, customer_id, order_date, total_amount, status)
VALUES
(17, 1, '2026-12-18', 1500.00, 'Delivered'),
(18, 1, '2026-12-19', 2500.00, 'Delivered'),
(19, 1, '2026-12-20', 3500.00, 'Shipped'),
(20, 1, '2026-12-21', 4500.00, 'Pending');

-- Find customers with more than 3 orders
SELECT c.customer_id, c.name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
HAVING COUNT(o.order_id) > 3;

-- Find pending orders with paid payments 
SELECT
     o.order_id,
    o.customer_id,
    o.status,
    p.payment_status
FROM Orders o
INNER JOIN Payments p
ON o.order_id = p.order_id
WHERE o.status = 'Pending'
AND p.payment_status = 'Paid';

-- Show products that are in stock
SELECT *
FROM Products
WHERE NOT stock_quantity = 0;

-- Find customers registered after 2022 or with purchases above 10000
SELECT DISTINCT
    C.customer_id,
    C.name,
    C.email,
    C.registration_date
FROM Customers C
LEFT JOIN Orders O
ON C.customer_id = O.customer_id
WHERE YEAR(C.registration_date) > 2022
OR O.total_amount > 10000;

-- Sort products by price from highest to lowest
SELECT *
FROM Products
ORDER BY price DESC;

-- Count orders for each customer
SELECT
    C.customer_id,
    C.name,
    COUNT(O.order_id) AS total_orders
FROM Customers C
LEFT JOIN Orders O
ON C.customer_id = O.customer_id
GROUP BY C.customer_id, C.name;

-- Calculate revenue for each category
SELECT
    C.category_id,
    C.category_name,
    SUM(Order_Items.subtotal) AS total_revenue
FROM Categories C
INNER JOIN Products P
ON C.category_id = P.category_id
INNER JOIN Order_Items
ON P.product_id = Order_Items.product_id
INNER JOIN Orders O
ON Order_Items.order_id = O.order_id
WHERE O.status != 'Cancelled'
GROUP BY C.category_id, C.category_name;

-- Calculate total revenue
SELECT
    SUM(total_amount) AS total_revenue
FROM Orders
WHERE status != 'Cancelled';

-- Find the most purchased product
SELECT p.product_id, p.name,
SUM(oi.quantity) AS total_sold
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
JOIN Orders o ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.name
ORDER BY total_sold DESC
LIMIT 1;

-- Calculate average order value
SELECT
    AVG(total_amount) AS average_order_value
FROM Orders
WHERE status != 'Cancelled';

-- Add customer foreign key to Orders
ALTER TABLE Orders
ADD FOREIGN KEY (customer_id)
REFERENCES Customers(customer_id);

-- Add order foreign key to Payments
ALTER TABLE Payments
ADD FOREIGN KEY (order_id)
REFERENCES Orders(order_id);

-- Show products with their category names
select p.product_id, p.name as product_name,c.category_name
from products p
INNER JOIN categories c
ON p.category_id = c.category_id; 

-- Show customers and their orders
select o.order_id,o.order_date,o.total_amount,o.status,c.name,c.email,c.phone_number
from Customers c
LEFT JOIN orders o
On o.customer_id = c.customer_id;

-- Find orders that haven't been shipped
-- Find orders that are not delivered
SELECT o.order_id, o.status, s.shipping_status
FROM Orders o
LEFT JOIN Shipping s
ON o.order_id = s.order_id
WHERE s.shipping_status IS NULL
OR s.shipping_status <> 'Delivered';

-- Combine customers and orders using UNION
SELECT
    Customers.customer_id,
    Customers.name,
    Orders.order_id,
    Orders.total_amount
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id

UNION

SELECT
    Customers.customer_id,
    Customers.name,
    Orders.order_id,
    Orders.total_amount
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- Find orders placed by customers registered after 2022
SELECT *
FROM Orders
WHERE customer_id IN (
    SELECT customer_id
    FROM Customers
    WHERE YEAR(registration_date) > 2022
);

-- Find the customer who spent the most
SELECT c.customer_id, c.name,
SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 1;

-- Find products that were never ordered
SELECT *
FROM Products
WHERE product_id NOT IN (
    SELECT product_id
    FROM Order_Items
);

-- Count orders month by month
SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    MONTHNAME(order_date) AS month_name,
    COUNT(order_id) AS total_orders
FROM Orders
GROUP BY YEAR(order_date),MONTH(order_date), MONTHNAME(order_date)
ORDER BY order_year,MONTH(order_date);

-- Calculate delivery time in days
SELECT
    shipping_id,
    order_id,
    shipping_date,
    delivery_date,
    DATEDIFF(delivery_date, shipping_date) AS delivery_days
FROM Shipping
WHERE shipping_date IS NOT NULL
AND delivery_date IS NOT NULL;

-- Display order dates in DD-MM-YYYY format
SELECT
    order_id,
    DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_order_date
FROM Orders;

-- Show product names in uppercase
SELECT
    product_id,
    UPPER(name) AS product_name
FROM Products;

-- Remove extra spaces from customer names
SELECT
    customer_id,
    TRIM(name) AS customer_name
FROM Customers;

-- Show a default value when email is missing
SELECT
    customer_id,
    name,
    COALESCE(NULLIF(TRIM(email), ''), 'Not Provided') AS email
FROM Customers;

-- Rank customers by total spending
SELECT c.customer_id, c.name,
SUM(o.total_amount) AS total_spending,
RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS customer_rank
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.name;

-- Calculate monthly revenue
SELECT
DATE_FORMAT(order_date, '%Y-%m') AS month,
SUM(total_amount) AS monthly_revenue
FROM Orders
WHERE status != 'Cancelled'
GROUP BY month
ORDER BY month;

-- Calculate running total of orders
SELECT
    order_id,
    order_date,
    total_amount,
    COUNT(*) OVER (
        ORDER BY order_date, order_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_total_orders
FROM Orders;

-- Assign loyalty status to customers
SELECT c.customer_id, c.name,
SUM(o.total_amount) AS total_spent,
CASE
WHEN SUM(o.total_amount) > 50000 THEN 'Gold'
WHEN SUM(o.total_amount) >= 20000 THEN 'Silver'
ELSE 'Bronze'
END AS Loyalty_Status
FROM Customers c
LEFT JOIN Orders o 
ON c.customer_id = o.customer_id
AND o.status != 'Cancelled'
GROUP BY c.customer_id, c.name;

-- Set product 1 quantity to 600 for testing
UPDATE Order_Items
SET quantity = 600
WHERE product_id = 1;

-- Set product 2 quantity to 250 for testing
UPDATE Order_Items
SET quantity = 250
WHERE product_id = 2;

-- Categorize products based on units sold
SELECT p.product_id, p.name,
IFNULL(SUM(oi.quantity), 0) AS units_sold,
CASE
WHEN IFNULL(SUM(oi.quantity), 0) > 500 THEN 'Best Seller'
WHEN IFNULL(SUM(oi.quantity), 0) >= 200 THEN 'Popular'
ELSE 'Regular'
END AS Product_Category
FROM Products p
LEFT JOIN Order_Items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name;
