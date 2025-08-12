-- Create the online_sales database
CREATE DATABASE online_sales;

-- Use the online_sales database
USE online_sales;

-- Create the products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10, 2) NOT NULL
);

-- Create the orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT,
    amount DECIMAL(10, 2) NOT NULL,
    product_id INT,
    quantity INT NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert data into products table
INSERT INTO products (product_id, product_name, category, unit_price) VALUES
(1, 'Laptop', 'Electronics', 1200.00),
(2, 'Smartphone', 'Electronics', 800.00),
(3, 'Headphones', 'Electronics', 150.00),
(4, 'Tablet', 'Electronics', 350.00),
(5, 'Smart Watch', 'Electronics', 250.00),
(6, 'T-shirt', 'Clothing', 25.00),
(7, 'Jeans', 'Clothing', 45.00),
(8, 'Sneakers', 'Footwear', 80.00),
(9, 'Backpack', 'Accessories', 60.00),
(10, 'Coffee Maker', 'Home Appliances', 120.00),
(11, 'Blender', 'Home Appliances', 70.00),
(12, 'Desk Chair', 'Furniture', 150.00),
(13, 'Desk Lamp', 'Home Decor', 35.00),
(14, 'Bluetooth Speaker', 'Electronics', 90.00),
(15, 'External Hard Drive', 'Electronics', 110.00),
(16, 'Gaming Mouse', 'Electronics', 65.00),
(17, 'Keyboard', 'Electronics', 55.00),
(18, 'Monitor', 'Electronics', 220.00),
(19, 'Printer', 'Electronics', 180.00),
(20, 'Webcam', 'Electronics', 70.00);

-- Insert data into orders table (with varied dates across multiple months and years)
INSERT INTO orders (order_id, order_date, customer_id, amount, product_id, quantity) VALUES
(1, '2023-01-15', 101, 1200.00, 1, 1),
(2, '2023-01-20', 102, 800.00, 2, 1),
(3, '2023-01-25', 103, 300.00, 3, 2),
(4, '2023-02-05', 104, 350.00, 4, 1),
(5, '2023-02-10', 105, 250.00, 5, 1),
(6, '2023-02-15', 106, 75.00, 6, 3),
(7, '2023-02-20', 107, 90.00, 7, 2),
(8, '2023-03-01', 108, 160.00, 8, 2),
(9, '2023-03-05', 109, 60.00, 9, 1),
(10, '2023-03-10', 110, 120.00, 10, 1),
(11, '2023-03-15', 111, 70.00, 11, 1),
(12, '2023-04-01', 112, 150.00, 12, 1),
(13, '2023-04-05', 113, 35.00, 13, 1),
(14, '2023-04-10', 114, 180.00, 14, 2),
(15, '2023-04-15', 115, 110.00, 15, 1),
(16, '2023-05-01', 116, 130.00, 16, 2),
(17, '2023-05-05', 117, 55.00, 17, 1),
(18, '2023-05-10', 118, 440.00, 18, 2),
(19, '2023-05-15', 119, 180.00, 19, 1),
(20, '2023-05-20', 120, 70.00, 20, 1),
(21, '2023-06-01', 121, 2400.00, 1, 2),
(22, '2023-06-05', 122, 1600.00, 2, 2),
(23, '2023-06-10', 123, 150.00, 3, 1),
(24, '2023-06-15', 124, 700.00, 4, 2),
(25, '2023-07-01', 125, 500.00, 5, 2),
(26, '2023-07-05', 126, 50.00, 6, 2),
(27, '2023-07-10', 127, 45.00, 7, 1),
(28, '2023-07-15', 128, 80.00, 8, 1),
(29, '2023-08-01', 129, 120.00, 9, 2),
(30, '2023-08-05', 130, 240.00, 10, 2),
(31, '2023-08-10', 131, 140.00, 11, 2),
(32, '2023-08-15', 132, 300.00, 12, 2),
(33, '2023-09-01', 133, 70.00, 13, 2),
(34, '2023-09-05', 134, 90.00, 14, 1),
(35, '2023-09-10', 135, 220.00, 15, 2),
(36, '2023-09-15', 136, 65.00, 16, 1),
(37, '2023-10-01', 137, 110.00, 17, 2),
(38, '2023-10-05', 138, 220.00, 18, 1),
(39, '2023-10-10', 139, 360.00, 19, 2),
(40, '2023-10-15', 140, 140.00, 20, 2);

-- query: Analyze monthly revenue and order volume
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM 
    orders
GROUP BY 
    EXTRACT(YEAR FROM order_date), 
    EXTRACT(MONTH FROM order_date)
ORDER BY 
    year, month;

-- query: Analyze monthly revenue and order volume for a specific time period
SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS order_volume
FROM 
    orders
WHERE 
    order_date BETWEEN '2023-01-01' AND '2023-06-30'
GROUP BY 
    EXTRACT(YEAR FROM order_date), 
    EXTRACT(MONTH FROM order_date)
ORDER BY 
    year, month;

-- query: Find top-selling products by revenue
SELECT 
    p.product_id,
    p.product_name,
    SUM(o.amount) AS total_revenue,
    SUM(o.quantity) AS total_quantity
FROM 
    orders o
JOIN 
    products p ON o.product_id = p.product_id
GROUP BY 
    p.product_id, p.product_name
ORDER BY 
    total_revenue DESC
LIMIT 5;

-- query: Monthly revenue by product category
SELECT 
    EXTRACT(YEAR FROM o.order_date) AS year,
    EXTRACT(MONTH FROM o.order_date) AS month,
    p.category,
    SUM(o.amount) AS total_revenue
FROM 
    orders o
JOIN 
    products p ON o.product_id = p.product_id
GROUP BY 
    EXTRACT(YEAR FROM o.order_date), 
    EXTRACT(MONTH FROM o.order_date),
    p.category
ORDER BY 
    year, month, total_revenue DESC;