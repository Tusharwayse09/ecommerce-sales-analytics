CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

CREATE TABLE orders (
    row_id INT PRIMARY KEY,
    order_priority VARCHAR(30),
    discount DECIMAL(8,4),
    unit_price DECIMAL(12,2),
    shipping_cost DECIMAL(12,2),
    customer_id INT,
    customer_name VARCHAR(150),
    ship_mode VARCHAR(50),
    customer_segment VARCHAR(50),
    product_category VARCHAR(80),
    product_sub_category VARCHAR(100),
    product_container VARCHAR(80),
    product_name VARCHAR(255),
    product_base_margin DECIMAL(8,4) NULL,
    region VARCHAR(40),
    state_or_province VARCHAR(100),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    order_date DATE,
    ship_date DATE,
    profit DECIMAL(14,2),
    quantity_ordered_new INT,
    sales DECIMAL(14,2),
    order_id BIGINT
);

CREATE TABLE returns (
    order_id BIGINT,
    status VARCHAR(40)
);

CREATE TABLE regional_managers (
    region VARCHAR(40) PRIMARY KEY,
    manager VARCHAR(100)
);
