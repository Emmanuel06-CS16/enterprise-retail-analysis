CREATE SCHEMA IF NOT EXISTS raw;
CREATE TABLE IF NOT EXISTS raw.transactions (
    source_sheet text NOT NULL,
    source_row integer NOT NULL,
    invoice_no text,
    stock_code text,
    description text,
    quantity integer,
    invoice_date timestamp,
    unit_price numeric,
    customer_id text,
    country text,
    PRIMARY KEY (source_sheet, source_row)
);
