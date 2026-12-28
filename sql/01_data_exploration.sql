SELECT *
FROM raw.transactions
ORDER BY source_row
LIMIT 25;

SELECT invoice_no, description, quantity, unit_price
FROM raw.transactions
LIMIT 25;

SELECT DISTINCT country
FROM raw.transactions
LIMIT 25;

SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM raw.transactions;

SELECT *
FROM raw.transactions
WHERE quantity > 100;

SELECT *
FROM raw.transactions
where quantity < 0;

