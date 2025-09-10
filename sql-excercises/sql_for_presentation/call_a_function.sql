USE sql_store;

SELECT
    last_name,
    CustomerLevel(customers.points) AS level
FROM customers;