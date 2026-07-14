Total Sales

SELECT
SUM(p.price * od.quantity) AS total_sales
FROM order_details od
JOIN products p
ON od.product_id = p.product_id;

Top Selling Products

SELECT
p.product_name,
SUM(od.quantity) AS total_qty
FROM order_details od
JOIN products p
ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_qty DESC;

Monthly Sales

SELECT
DATE_FORMAT(o.order_date,'%Y-%m') AS month,
SUM(p.price * od.quantity) AS sales
FROM orders o
JOIN order_details od
ON o.order_id = od.order_id
JOIN products p
ON od.product_id = p.product_id
GROUP BY month
ORDER BY month;

Top Customers

SELECT
c.customer_name,
SUM(p.price * od.quantity) AS sales
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_details od
ON o.order_id = od.order_id
JOIN products p
ON od.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY sales DESC;

Category Wise Sales

SELECT
p.category,
SUM(p.price * od.quantity) AS sales
FROM order_details od
JOIN products p
ON od.product_id = p.product_id
GROUP BY p.category;

Total Revenue

SELECT SUM(amount) AS revenue
FROM payments;

Top 10 Customers

SELECT
c.customer_name,
SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 10;

