-- After attempting #3 and #4, compare the sum of ALL country totals
-- with this independent calculation aggregated by country and invoice first.
WITH orders AS (
    SELECT country, invoice_no, SUM(quantity * unit_price) AS amount
    FROM raw.transactions
    WHERE quantity > 0 AND unit_price > 0 AND invoice_no NOT ILIKE 'C%'
    GROUP BY country, invoice_no
)
SELECT COUNT(*) AS country_invoice_pairs, SUM(amount) AS gross_gbp,
       ROUND(AVG(amount), 2) AS average_order_gbp
FROM orders;
-- The overall average is weighted by order count. Don't average country averages.
