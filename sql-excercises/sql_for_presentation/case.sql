use sql_store;
SELECT
order_id,
order_date,
CASE
WHEN YEAR(order_date) = YEAR (now()) THEN 'this year'
WHEN YEAR (order_date) = YEAR (now())-1 THEN 'last year'
WHEN YEAR (order_date) < YEAR (now())-1 THEN 'archived'
ELSE 'future'
END AS comment
FROM orders
