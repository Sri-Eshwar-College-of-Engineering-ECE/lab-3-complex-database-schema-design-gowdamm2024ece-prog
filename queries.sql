-- E-COMMERCE DATABASE SAMPLE QUERIES


-- 1. View all users
SELECT * FROM users;



-- 2. View all products
SELECT * FROM products;



-- 3. View product attributes (JSONB)
SELECT
    name,
    attributes
FROM products;



-- 4. Search product by JSON attribute
-- Example: Find all Samsung products
SELECT *
FROM products
WHERE attributes ->> 'brand' = 'Samsung';



-- 5. Find products by storage size
-- Example: 128GB phones
SELECT name, price
FROM products
WHERE attributes ->> 'storage' = '128GB';



-- 6. Check inventory levels
SELECT
    p.name,
    i.stock_quantity,
    i.warehouse_location
FROM products p
JOIN inventory i
ON p.product_id = i.product_id;



-- 7. Find products with low stock (<10)
SELECT
    p.name,
    i.stock_quantity
FROM products p
JOIN inventory i
ON p.product_id = i.product_id
WHERE i.stock_quantity < 10;



-- 8. View all orders
SELECT * FROM orders;



-- 9. View orders placed by users
SELECT
    u.name AS user_name,
    o.order_id,
    o.order_status,
    o.total_amount,
    o.created_at
FROM users u
JOIN orders o
ON u.user_id = o.user_id;



-- 10. View order details (products in an order)
SELECT
    o.order_id,
    p.name AS product_name,
    oi.quantity,
    oi.price
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
JOIN products p
ON oi.product_id = p.product_id;



-- 11. View payment information
SELECT
    p.payment_id,
    p.payment_method,
    p.payment_status,
    p.transaction_reference,
    o.order_id
FROM payments p
JOIN orders o
ON p.order_id = o.order_id;



-- 12. Total revenue from successful payments
SELECT
    SUM(o.total_amount) AS total_revenue
FROM payments p
JOIN orders o
ON p.order_id = o.order_id
WHERE p.payment_status = 'SUCCESS';



-- 13. Count total orders per user
SELECT
    u.name,
    COUNT(o.order_id) AS total_orders
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.name;



-- 14. Find products of a specific brand using JSONB
SELECT
    name,
    attributes ->> 'brand' AS brand
FROM products
WHERE attributes ? 'brand';



-- 15. Show full order summary
SELECT
    u.name AS customer,
    o.order_id,
    p.name AS product,
    oi.quantity,
    oi.price,
    o.total_amount
FROM orders o
JOIN users u
ON o.user_id = u.user_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;