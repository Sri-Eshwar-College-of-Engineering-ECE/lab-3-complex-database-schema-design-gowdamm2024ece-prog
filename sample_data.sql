-- Insert Users
INSERT INTO users (name, email, password_hash)
VALUES
('Alice', 'alice@example.com', 'hashed_password'),
('Bob', 'bob@example.com', 'hashed_password');

-- Insert Products with JSON attributes
INSERT INTO products (name, description, price, attributes)
VALUES
(
'Smartphone',
'Android Smartphone',
699.99,
'{
  "brand": "Samsung",
  "storage": "128GB",
  "color": "Black",
  "battery": "4500mAh"
}'
),
(
'Running Shoes',
'Sports Shoes',
120.00,
'{
  "brand": "Nike",
  "size": 10,
  "color": "Blue",
  "material": "Mesh"
}'
);

-- Inventory
INSERT INTO inventory (product_id, stock_quantity, warehouse_location)
SELECT product_id, 50, 'Warehouse-A'
FROM products;

-- Orders
INSERT INTO orders (user_id, order_status, total_amount)
SELECT user_id, 'CONFIRMED', 699.99
FROM users
LIMIT 1;

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, price)
SELECT o.order_id, p.product_id, 1, p.price
FROM orders o, products p
LIMIT 1;

-- Payments
INSERT INTO payments (order_id, payment_method, payment_status, transaction_reference, paid_at)
SELECT order_id, 'Credit Card', 'SUCCESS', 'TXN123456', CURRENT_TIMESTAMP
FROM orders;