CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- users table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- products table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    total_amount DECIMAL(10,2),
    payment_method VARCHAR(50) DEFAULT 'Cash on Delivery',
    order_status VARCHAR(50) DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- order_details table
CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Register
INSERT INTO users (username, email, password, phone)
VALUES
('Ranjith', 'ranjith@gmail.com', '12345', '9876543210'),
('Arun', 'arun@gmail.com', '12345', '9123456780');

INSERT INTO products (product_name, description, price, stock)
VALUES
('Laptop', 'Gaming Laptop', 75000, 10),
('Mobile', 'Android Mobile', 25000, 20),
('Headphones', 'Wireless Headphones', 3000, 50);

INSERT INTO orders (user_id, total_amount)
VALUES (1, 78000);

INSERT INTO order_details (order_id, product_id, quantity, subtotal)
VALUES
(1, 1, 1, 75000),
(1, 3, 1, 3000);

-- log in 
SELECT * FROM users
WHERE email = 'ranjith@gmail.com'
AND password = '12345';
-- { IF EMAIL AND PASSWORD MATCHED LOGIN SUCCESSFULL }

-- Search for products 
SELECT * FROM products
WHERE product_name LIKE '%Mobile%';

SELECT * FROM orders
WHERE user_id = 1;

-- order with Cash on Delivery
INSERT INTO orders (user_id, total_amount, payment_method, order_status)
VALUES (1, 78000, 'Cash on Delivery', 'Pending');

SELECT * FROM orders;

SELECT
    orders.order_id,
    users.username,
    products.product_name,
    order_details.quantity,
    order_details.subtotal
FROM order_details
JOIN orders ON order_details.order_id = orders.order_id
JOIN users ON orders.user_id = users.user_id
JOIN products ON order_details.product_id = products.product_id;

CREATE INDEX idx_orders_order_id
ON orders(order_id);

CREATE INDEX idx_orders_user_id
ON orders(user_id);

CREATE INDEX idx_order_details_order_id
ON order_details(order_id);

CREATE INDEX idx_order_details_product_id
ON order_details(product_id);