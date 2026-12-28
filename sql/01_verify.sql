-- Run on retail_analytics. A row represents an invoice line.
SELECT source_sheet, COUNT(*) AS line_count,
       MIN(invoice_date) AS first_timestamp, MAX(invoice_date) AS last_timestamp
FROM raw.transactions
GROUP BY source_sheet
ORDER BY source_sheet;

SELECT COUNT(*) AS line_count,
       COUNT(DISTINCT invoice_no) AS invoice_numbers,
       COUNT(*) - COUNT(customer_id) AS missing_customer_ids
FROM raw.transactions;
