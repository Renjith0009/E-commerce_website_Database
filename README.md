HEAD
# E-Commerce Database Project (MySQL)

## Project Overview

This project is a simple E-Commerce Database System built using MySQL. It is designed to simulate a basic backend structure of an online shopping platform where users can register, log in, search for products, and place orders with Cash on Delivery. The system is built using relational database design with proper relationships between tables.

---

## Features

- User registration and login system
- Product search functionality
- Order placement with Cash on Delivery
- Order details tracking
- Relational database design using foreign keys
- Optimized queries using indexing

---

## Database Name

ecommerce_db

---

## Database Structure

The database contains four main tables:

### Users Table
Stores user information such as username, email, password, and phone number. Each user has a unique user_id.

### Products Table
Stores product details such as product name, description, price, and stock availability.

### Orders Table
Stores order information including user_id, total amount, payment method (default Cash on Delivery), order status, and order date.

### Order Details Table
Stores detailed information about each order such as product_id, quantity, and subtotal. This connects orders and products.

---

## Relationships

- One user can place multiple orders
- One order can contain multiple products
- Products are linked through the order_details table
- Foreign keys are used to maintain data integrity

---

## Sample Data

The database includes sample users like Ranjith and Arun, sample products like Laptop, Mobile, and Headphones, and a sample order placed by a user with multiple products.

---

## Key SQL Operations

### Create Database
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

### User Registration
INSERT INTO users (username, email, password, phone)
VALUES ('Ranjith', 'ranjith@gmail.com', '12345', '9876543210');

### User Login
SELECT * FROM users
WHERE email = 'ranjith@gmail.com'
AND password = '12345';

### Product Search
SELECT * FROM products
WHERE product_name LIKE '%Mobile%';

### Place Order
INSERT INTO orders (user_id, total_amount, payment_method, order_status)
VALUES (1, 78000, 'Cash on Delivery', 'Pending');

### View Orders
SELECT * FROM orders WHERE user_id = 1;

### Join Query (Order Details View)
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

---

## Indexing

Indexes are created to improve query performance:

CREATE INDEX idx_orders_order_id ON orders(order_id);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_details_order_id ON order_details(order_id);
CREATE INDEX idx_order_details_product_id ON order_details(product_id);

---

## How to Run the Project

First, create the database using MySQL. Then run all the table creation queries. After that, insert sample data and execute queries for login, search, and orders. Finally, test join queries to view complete order details.

---

## Technologies Used

MySQL, SQL (DDL & DML), Relational Database Design

---

## Purpose

This project is created for learning purposes to understand database design, relationships between tables, and real-world e-commerce backend structure.

---

## Author

Author: Ranjith R
Role: Aspiring Full Stack Developer (MERN Stack)
Location: Chennai, India


# E-commerce_website_Database
An E-commerce Website Database is a structured system used to store, manage, and retrieve all the essential data required for an online shopping platform. It acts as the backbone of the application, ensuring smooth operation of features like user registration, product browsing, ordering, and payment processing.

 d04229665e4d7db0770d7895f5f0b986beab8877
