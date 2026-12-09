-- A06 example queries for the online shop schema

-- 1. List products above a chosen price
SELECT product_name, price
FROM Products
WHERE price >= 50
ORDER BY price DESC;

-- 2. Show orders with the customer's name
SELECT o.order_id, c.full_name, o.order_date
FROM Orders AS o
JOIN Customers AS c ON c.customer_id = o.customer_id
ORDER BY o.order_date DESC;

-- 3. Calculate the total value of each order
SELECT
    oi.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM OrderItems AS oi
GROUP BY oi.order_id
ORDER BY oi.order_id;

-- 4. Count orders per customer, including customers with no orders
SELECT
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS order_count
FROM Customers AS c
LEFT JOIN Orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY order_count DESC;
