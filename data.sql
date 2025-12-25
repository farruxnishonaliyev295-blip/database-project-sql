-- Active: 1766377622472@@127.0.0.1@5432@users_db
CREATE DATABASE users_db;

CREATE TABLE IF NOT EXISTS customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price NUMERIC(12,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(id),
    order_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE IF NOT EXISTS order_items (
    id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT NOT NULL
);


INSERT INTO customers (full_name, city) VALUES
('Ali Karimov', 'Toshkent'),
('Vali Qodirov', 'Samarqand'),
('Hasan Aliyev', 'Buxoro'),
('Husan Mahmudov', 'Toshkent'),
('Dilshod Rahmonov', 'Andijon'),
('Aziza Islomova', 'Namangan'),
('Malika Tursunova', 'Fargona'),
('Jasur Beknazarov', 'Toshkent'),
('Shahnoza Abdullayeva', 'Sa    marqand'),
('Umidjon Xolmatov', 'Qoqon');


INSERT INTO products (name, price) VALUES
('Telefon', 3500000),
('Noutbuk', 8500000),
('Quloqchin', 150000),
('Sichqoncha', 120000),
('Klaviatura', 250000),
('Monitor', 2800000),
('Printer', 3200000),
('Flashka', 80000),
('Powerbank', 400000),
('Router', 600000);


INSERT INTO orders (customer_id, order_date) VALUES
(1, CURRENT_DATE - 5),
(2, CURRENT_DATE - 10),
(3, CURRENT_DATE - 15),
(4, CURRENT_DATE - 3),
(5, CURRENT_DATE - 20),
(6, CURRENT_DATE - 8),
(7, CURRENT_DATE - 1),
(8, CURRENT_DATE - 12),
(9, CURRENT_DATE - 7),
(10, CURRENT_DATE - 2);


INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(3, 4, 3),
(4, 5, 1),
(5, 6, 2),
(6, 7, 1),
(7, 8, 5),
(8, 9, 2),
(9, 10, 1);


SELECT * FROM customers;

SELECT * FROM customers
WHERE city = 'Toshkent';

SELECT * 
FROM products
WHERE price > 100000;


SELECT * 
FROM products
ORDER BY price DESC;


SELECT DISTINCT city 
FROM customers;


SELECT * 
FROM orders
WHERE order_date >= CURRENT_DATE - INTERVAL '30 days';



SELECT COUNT(*) AS total_orders
FROM orders;

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city;

SELECT product_id, COUNT(*) AS order_count
FROM order_items
GROUP BY product_id;

SELECT 
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM products;

SELECT order_id, SUM(quantity) AS total_quantity
FROM order_items
GROUP BY order_id;


SELECT product_id, SUM(quantity) AS total_sold
FROM order_items
GROUP BY product_id
HAVING SUM(quantity) > 1;


SELECT o.id AS order_id, c.full_name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id;


SELECT o.id AS order_id, p.name, oi.quantity
FROM order_items oi
INNER JOIN orders o ON oi.order_id = o.id
INNER JOIN products p ON oi.product_id = p.id;


SELECT 
    o.id AS order_id,
    p.name,
    (p.price * oi.quantity) AS total_price
FROM order_items oi
JOIN orders o ON oi.order_id = o.id
JOIN products p ON oi.product_id = p.id;


SELECT c.full_name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;


SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id;


SELECT o.id AS order_id,
       SUM(p.price * oi.quantity) AS total_sum
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY o.id
HAVING SUM(p.price * oi.quantity) > 1000000;



SELECT c.full_name, p.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;


SELECT c.full_name,
       SUM(p.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY c.full_name;


SELECT c.full_name, COUNT(o.id) AS order_count
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.full_name
ORDER BY order_count DESC
LIMIT 1;
