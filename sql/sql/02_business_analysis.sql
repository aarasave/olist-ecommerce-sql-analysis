/*
PROJECT: Brazilian E-Commerce SQL Analysis
DATASET: Olist Brazilian E-Commerce Dataset
DATABASE: PostgreSQL

FILE: Business Analysis

PURPOSE:
Analyze sales performance, customer behavior,product categories, payment methods, delivery performance and customer reviews.
*/
--Q1. How many total orders, customers, products are present?
SELECT
    (SELECT COUNT(*) FROM olist_orders) AS total_orders,
    (SELECT COUNT(*) FROM olist_customers) AS total_customers,
    (SELECT COUNT(*) FROM olist_products) AS total_products;

--Q2. What is the distribution of orders by order status?
SELECT order_status,COUNT(*) AS total_count
FROM olist_orders
GROUP BY order_status
ORDER BY total_count DESC;

--Q3. What percentage of orders were successfully delivered?
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN order_status = 'delivered' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS delivery_success_rate
FROM olist_orders;
--Q4. What is the total revenue, average order value and highest order value?
SELECT
    ROUND(SUM(order_value), 2) AS total_revenue,
    ROUND(AVG(order_value), 2) AS average_order_value,
    ROUND(MAX(order_value), 2) AS highest_order_value
FROM (
    SELECT
        order_id,
        SUM(price) AS order_value
    FROM olist_order_items
    GROUP BY order_id
) AS order_totals;

--Q5. What are the top 10 product categories by total revenue?

SELECT
    COALESCE(
        pct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_order_items oi
JOIN olist_products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;

--Q6. What are the top 10 product categories by number of items sold?
SELECT
    COALESCE(
        pct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS category,
    COUNT(*) AS items_sold
FROM olist_order_items oi
JOIN olist_products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
GROUP BY category
ORDER BY items_sold DESC
LIMIT 10;
--Q7. What is the monthly revenue trend?
SELECT
    TO_CHAR(o.order_purchase_timestamp, 'YYYY-MM') AS month,
    ROUND(SUM(oi.price), 2) AS revenue
FROM olist_orders o
JOIN olist_order_items oi
    ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;
--Q8. Which months had the highest number of orders?

SELECT
    TO_CHAR(order_purchase_timestamp, 'YYYY-MM') AS month,
    COUNT(*) AS total_orders
FROM olist_orders
GROUP BY month
ORDER BY total_orders DESC
LIMIT 5;

--Q9. Which product categories have an average product/order-item price above the overall average?

SELECT
    COALESCE(
        pct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS category,
    ROUND(AVG(oi.price), 2) AS average_price
FROM olist_order_items oi
JOIN olist_products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
GROUP BY category
HAVING AVG(oi.price) > (
    SELECT AVG(price)
    FROM olist_order_items
)
ORDER BY average_price DESC;
--Q10. How many orders does each customer place?
SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM olist_customers c
JOIN olist_orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;
--Q11. Who are the top 10 customers by total spending?
SELECT
    c.customer_unique_id,
    ROUND(SUM(oi.price), 2) AS total_spent
FROM olist_customers c
JOIN olist_orders o
    ON c.customer_id = o.customer_id
JOIN olist_order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;
--Q12. What is the average amount spent per customer?
SELECT
    ROUND(AVG(total_spent), 2) AS average_customer_spending
FROM (
    SELECT
        c.customer_unique_id,
        SUM(oi.price) AS total_spent
    FROM olist_customers c
    JOIN olist_orders o
        ON c.customer_id = o.customer_id
    JOIN olist_order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id
) AS customer_spending;
--Q13. Divide customers into spending categories:
SELECT
    customer_unique_id,
    total_spent,
    CASE
        WHEN total_spent < 100 THEN 'Low Value'
        WHEN total_spent <= 500 THEN 'Medium Value'
        ELSE 'High Value'
    END AS customer_segment
FROM (
    SELECT
        c.customer_unique_id,
        SUM(oi.price) AS total_spent
    FROM olist_customers c
    JOIN olist_orders o
        ON c.customer_id = o.customer_id
    JOIN olist_order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id
) AS customer_spending
ORDER BY total_spent DESC;
--Q14. Which Brazilian states generate the most revenue?
SELECT
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM olist_customers c
JOIN olist_orders o
    ON c.customer_id = o.customer_id
JOIN olist_order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;
--Q15. Which states have the highest average order value?
SELECT
    customer_state,
    ROUND(AVG(order_value), 2) AS average_order_value
FROM (
    SELECT
        c.customer_state,
        o.order_id,
        SUM(oi.price) AS order_value
    FROM olist_customers c
    JOIN olist_orders o
        ON c.customer_id = o.customer_id
    JOIN olist_order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_state, o.order_id
) AS state_orders
GROUP BY customer_state
ORDER BY average_order_value DESC;
--Q16. Which states have the highest number of customers?
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM olist_customers
GROUP BY customer_state
ORDER BY total_customers DESC;
--Q17. What is the most popular payment method?
SELECT
    payment_type,
    COUNT(*) AS total_payments
FROM olist_order_payments
GROUP BY payment_type
ORDER BY total_payments DESC;
--Q18. What percentage of total payment value comes from each payment type?
SELECT
    payment_type,
    ROUND(SUM(payment_value), 2) AS payment_value,
    ROUND(
        100.0 * SUM(payment_value)
        / (SELECT SUM(payment_value)
           FROM olist_order_payments),
        2
    ) AS percentage_of_total
FROM olist_order_payments
GROUP BY payment_type
ORDER BY payment_value DESC;
--Q19. What is the average number of installments for each payment type?
SELECT
    payment_type,
    ROUND(AVG(payment_installments), 2) AS average_installments
FROM olist_order_payments
GROUP BY payment_type
ORDER BY average_installments DESC;
--Q20. What is the average delivery time?
SELECT
    ROUND(
        AVG(
                order_delivered_customer_date::date - 
                order_purchase_timestamp::date
            ),
        
        2
    ) AS average_delivery_days
FROM olist_orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
--Q21. Which product categories have the longest average delivery time?

WITH category_delivery AS (
    SELECT DISTINCT
        o.order_id,
        COALESCE(
            pct.product_category_name_english,
            p.product_category_name,
            'Unknown'
        ) AS category,
        o.order_delivered_customer_date::date -
        o.order_purchase_timestamp::date AS delivery_days
    FROM olist_orders o
    JOIN olist_order_items oi
        ON o.order_id = oi.order_id
    JOIN olist_products p
        ON oi.product_id = p.product_id
    LEFT JOIN product_category_translation pct
        ON p.product_category_name = pct.product_category_name
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
)

SELECT
    category,
    ROUND(AVG(delivery_days), 2) AS average_delivery_days
FROM category_delivery
GROUP BY category
ORDER BY average_delivery_days DESC;
--Q22. Classify orders as: On Time, Late, Not Delivered

SELECT
    order_id,
    order_status,
    order_estimated_delivery_date,
    order_delivered_customer_date,
    CASE
        WHEN order_status = 'delivered'
             AND order_delivered_customer_date IS NOT NULL
             AND order_estimated_delivery_date IS NOT NULL
             AND order_delivered_customer_date
                 <= order_estimated_delivery_date
            THEN 'On Time'

        WHEN order_status = 'delivered'
             AND order_delivered_customer_date IS NOT NULL
             AND order_estimated_delivery_date IS NOT NULL
            THEN 'Late'

        ELSE 'Not Delivered'
    END AS delivery_status
FROM olist_orders;
--Q23. What percentage of delivered orders were late?
SELECT
    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN order_delivered_customer_date
                     > order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        )
        / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM olist_orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;
--Q24. What is the average review score for each order status?
SELECT
    o.order_status,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM olist_orders o
JOIN olist_order_reviews r
    ON o.order_id = r.order_id
GROUP BY o.order_status
ORDER BY average_review_score DESC;
--Q25. Do late deliveries receive lower review scores than on-time deliveries?
WITH delivery_status AS (
    SELECT
        order_id,
        CASE
            WHEN order_delivered_customer_date IS NULL
                THEN 'Not Delivered'

            WHEN order_delivered_customer_date
                 <= order_estimated_delivery_date
                THEN 'On Time'

            ELSE 'Late'
        END AS delivery_category
    FROM olist_orders
)

SELECT
    ds.delivery_category,
    ROUND(AVG(r.review_score), 2) AS average_review_score,
    COUNT(r.review_id) AS total_reviews
FROM delivery_status ds
JOIN olist_order_reviews r
    ON ds.order_id = r.order_id
WHERE ds.delivery_category IN ('On Time', 'Late')
GROUP BY ds.delivery_category
ORDER BY average_review_score DESC;
--Q26. Find customers whose spending is higher than the average customer spending.
WITH customer_spending AS (
    SELECT
        c.customer_unique_id,
        SUM(oi.price) AS total_spent
    FROM olist_customers c
    JOIN olist_orders o
        ON c.customer_id = o.customer_id
    JOIN olist_order_items oi
        ON o.order_id = oi.order_id
    GROUP BY c.customer_unique_id
)

SELECT
    customer_unique_id,
    ROUND(total_spent, 2) AS total_spent
FROM customer_spending
WHERE total_spent > (
    SELECT AVG(total_spent)
    FROM customer_spending
)
ORDER BY total_spent DESC;
