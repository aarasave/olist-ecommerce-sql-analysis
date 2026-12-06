/*
PROJECT: Brazilian E-Commerce SQL Analysis
DATASET: Olist Brazilian E-Commerce Dataset
DATABASE: PostgreSQL

FILE: Data Quality Checks

PURPOSE:
Inspect the dataset for missing values, duplicates, invalid values and relationship issues before analysis.
*/
CREATE TABLE olist_customers (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);

CREATE TABLE olist_orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP
);

CREATE TABLE olist_order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date TIMESTAMP,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2)
);

CREATE TABLE olist_order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value DECIMAL(10,2)
);

CREATE TABLE olist_order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP
);

CREATE TABLE olist_products (
    product_id VARCHAR(50),
    product_category_name VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

CREATE TABLE product_category_translation (
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100)
);

--inspecting data
SELECT
(SELECT COUNT(*) FROM olist_customers),
(SELECT COUNT(*) FROM olist_orders),
(SELECT COUNT(*) FROM olist_order_items),
(SELECT COUNT(*) FROM olist_order_payments),
(SELECT COUNT(*) FROM olist_order_reviews),
(SELECT COUNT(*) FROM olist_products),
(SELECT COUNT(*) FROM product_category_translation);

-- Null values

SELECT
    COUNT(*) - COUNT(customer_id) AS customer_id_nulls,
    COUNT(*) - COUNT(customer_unique_id) AS unique_id_nulls,
    COUNT(*) - COUNT(customer_city) AS city_nulls,
    COUNT(*) - COUNT(customer_state) AS state_nulls
FROM olist_customers;
SELECT
    COUNT(*) - COUNT(order_id) AS order_id_nulls,
    COUNT(*) - COUNT(customer_id) AS customer_id_nulls,
    COUNT(*) - COUNT(order_status) AS status_nulls,
    COUNT(*) - COUNT(order_purchase_timestamp) AS purchase_date_nulls,
    COUNT(*) - COUNT(order_delivered_customer_date) AS delivery_date_nulls
FROM olist_orders;
--A NULL delivery date isn't necessarily bad data.For example, an order that was cancelled may legitimately have no delivery date.

--Finding Blank Strings
SELECT *
FROM olist_customers
WHERE TRIM(customer_city) = '';
SELECT *
FROM olist_products
WHERE TRIM(product_category_name) = '';

--finding duplicate values
SELECT
    customer_id,
    COUNT(*)
FROM olist_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;
SELECT
    order_id,
    COUNT(*)
FROM olist_orders
GROUP BY order_id
HAVING COUNT(*) > 1;
SELECT
    product_id,
    COUNT(*)
FROM olist_products
GROUP BY product_id
HAVING COUNT(*) > 1;

--finding suspicious values

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM olist_orders
GROUP BY order_status
ORDER BY total_orders DESC;
SELECT
    payment_type,
    COUNT(*) AS total
FROM olist_order_payments
GROUP BY payment_type
ORDER BY total DESC;
SELECT
    review_score,
    COUNT(*) AS total
FROM olist_order_reviews
GROUP BY review_score
ORDER BY review_score;
SELECT
    customer_state,
    COUNT(*) AS total
FROM olist_customers
GROUP BY customer_state
ORDER BY total ASC;
SELECT *
FROM olist_order_items
WHERE price < 0;
SELECT *
FROM olist_order_items
WHERE freight_value < 0;
SELECT *
FROM olist_order_payments
WHERE payment_value < 0;
SELECT *
FROM olist_products
WHERE product_weight_g < 0
   OR product_length_cm < 0
   OR product_height_cm < 0
   OR product_width_cm < 0;
SELECT *
FROM olist_orders
WHERE order_delivered_customer_date < order_purchase_timestamp;
SELECT *
FROM olist_orders
WHERE order_estimated_delivery_date < order_purchase_timestamp;

--Checking relationships between tables

SELECT COUNT(*) AS orders_without_customer
FROM olist_orders o
LEFT JOIN olist_customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS items_without_product
FROM olist_order_items oi
LEFT JOIN olist_products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
