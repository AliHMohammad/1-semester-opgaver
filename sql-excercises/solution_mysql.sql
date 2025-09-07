-- Active: 1732877341934@@localhost@3306@sql_store


-- 1. 

SELECT * FROM customers 
WHERE (address LIKE '%trail%' OR address LIKE '%avenue%')
AND first_name LIKE 'D%'
ORDER BY first_name ASC;


-- 2.

SELECT * FROM customers
WHERE phone IS NULL 
ORDER BY phone ASC 
LIMIT 50 OFFSET 100;


-- 3.

UPDATE customers SET points = points + 100 
WHERE (birth_date BETWEEN '1970-01-01' AND '1990-01-01')
AND city LIKE 'C%'
AND phone IS NOT NULL;

-- 4.

SELECT c.customer_id AS customer_id, c.last_name AS customer_last_name,
o.order_id AS order_id, o.status AS order_status,
s.name AS shipper_name
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN shippers s ON o.shipper_id = s.shipper_id;


-- 5.

SELECT e.employee_id, e.last_name, e.job_title, m.last_name AS Manager
FROM employees e
JOIN employees m ON e.reports_to = m.employee_id;


-- 11.

SELECT * FROM products p
LEFT JOIN order_items o ON p.product_id = o.product_id
WHERE o.order_id is NULL;

-- 12.

SELECT order_id, customer_id, order_date, status, comments, shipped_date, shipper_id,  
CASE 
    WHEN DATE_ADD(order_date, INTERVAL 1 YEAR) <= CURRENT_DATE THEN "archived" 
    ELSE  "active"
END
AS "status"
FROM orders;  
