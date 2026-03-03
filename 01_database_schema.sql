-- =========================================
-- 1. DATABASE CREATION
-- =========================================
CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

-- =========================================
-- 2. TABLE CREATION
-- =========================================
CREATE TABLE customers(
customer_id int PRIMARY KEY,
name varchar(100),
city varchar(50),
signup_date DATE );

CREATE TABLE products(
product_id INT PRIMARY KEY, 
category VARCHAR(50),
cost_price DECIMAL(10,2),
selling_price DECIMAL(10,2) );

 CREATE TABLE orders(
order_id int primary key,
customer_id int,
order_date DATE,
total_amount decimal(10,2),
foreign key (customer_id) REFERENCES customers(customer_id));

 CREATE TABLE order_items(
 order_id int,
 product_id int,
 quantity int,
 price DECIMAL(10,2),
 foreign key (order_id) references orders(order_id),
 foreign key (product_id) references products(product_id));