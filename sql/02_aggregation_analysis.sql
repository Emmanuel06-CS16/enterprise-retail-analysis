-- SELECT 
--     country,
--     COUNT(*) AS total_transactions,
--     COUNT(DISTINCT customer_id) AS unique_customers,
--     COUNT(DISTINCT invoice_no) AS unique_invoices,
--     SUM(quantity) AS total_quantity
-- FROM raw.transactions
-- GROUP BY country
-- ORDER BY unique_customers DESC;

SELECT
    stock_code,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(unit_price), 2) AS average_unit_price,
FROM raw.transactions
WHERE quantity > 0
    AND invoice_no NOT LIKE 'C%'
GROUP BY stock_code
ORDER BY total_quantity DESC, stock_code ASC
LIMIT 10;