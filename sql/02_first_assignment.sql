-- Business request: Which countries recorded the most positive sales activity?
-- First run this sample. Then write your own queries below.
SELECT invoice_no, stock_code, quantity, unit_price, customer_id, country
FROM raw.transactions
ORDER BY source_sheet, source_row
LIMIT 20;

-- 1. Count all rows, non-null customer IDs and unique customers by country.
-- 2. Find the ten countries with the most distinct invoices. Compare to
--    ranking by line count. Why can the rankings differ?
-- 3. For an initial gross sales estimate, keep positive quantity and price,
--    exclude invoice numbers starting with C or c and group by country.
--    Show invoice count and SUM(quantity * unit_price). Sort by sales.
-- 4. Compute average order value for the same population. Why would
--    AVG(quantity * unit_price) give a different metric?
-- 5. Repeat #3 excluding missing customer IDs. How much value goes missing?
-- Bonus: check whether the two source sheets overlap in time. What would
-- you investigate before presenting totals as final?
