-- Query #1
-- Phase 1 row counts & date ranges
-- The below query shows the row counts and the date ranges (i.e. start & end) for each of the table that was used
SELECT "sales_orders" AS Table_Name, 
        COUNT(*) AS Row_Counts,
        MIN(order_date) AS Starting_Date,
        MAX(order_date) AS Ending_Date
FROM sizwe_sales_orders
UNION
SELECT "sales_lines",
        COUNT(*),
        NULL,
        NULL
FROM sizwe_sales_lines
UNION
SELECT "ar_ledger",
        COUNT(*),
        MIN(invoice_date),
        MAX(invoice_date)
FROM sizwe_ar_ledger
UNION
SELECT "customers",
        COUNT(*),
        NULL,
        NULL
FROM sizwe_customers
UNION
SELECT "products", 
        COUNT(*),
        NULL,
        NULL
FROM sizwe_products
UNION
SELECT "rep_visits", 
        COUNT(*),
        MIN(visit_date),
        MAX(visit_date)
FROM sizwe_rep_visits
UNION
SELECT "listing_fees", 
        COUNT(*),
        MIN(period),
        MAX(period)
FROM sizwe_listing_fees
UNION
SELECT "trade_promotions", 
        COUNT(*),
        MIN(start_date),
        MAX(start_date)
FROM sizwe_trade_promotions
UNION
SELECT "stock_on_hand", 
        COUNT(*),
        MIN(snapshot_date),
        MAX(snapshot_date)
FROM sizwe_stock_on_hand
UNION
SELECT "gl_transactions", 
        COUNT(*),
        MIN(transaction_date),
        MAX(transaction_date)
FROM sizwe_gl_transactions
UNION
SELECT "cost_centres", 
        COUNT(*),
        NULL,
        NULL
FROM sizwe_cost_centres
UNION
SELECT "chart_of_accounts", 
        COUNT(*),
        NULL,
        NULL
FROM sizwe_chart_of_accounts
UNION
SELECT "ap_invoices", 
        COUNT(*),
        MIN(invoice_date),
        MAX(invoice_date)
FROM sizwe_ap_invoices
UNION
SELECT "ap_payments", 
        COUNT(*),
        MIN(payment_date),
        MAX(payment_date)
FROM sizwe_ap_payments
UNION
SELECT "vendors", 
        COUNT(*),
        NULL,
        NULL
FROM sizwe_vendors

---------------------------------------------------------------------

-- Query #2
-- Phase 1: ar_ledger.settlement_date null values
-- The below query counts how many missing values there are in the settlement_date column, then calculates what % of its column is missing.
SELECT "Missing_values" AS Calculations, COUNT(*) AS Counts FROM sizwe_ar_ledger WHERE settlement_date IS NULL
UNION
SELECT "Total_rows", COUNT(*) FROM sizwe_ar_ledger
UNION
SELECT "%_missing", ROUND((3498 / 48144 * 100), 2)

---------------------------------------------------------------------

-- Querty #3
-- Cross-check: how many invoices are there where the amount_settled is less than the invoice_amount (i.e. not settled)? 
SELECT COUNT(invoice_no)
FROM sizwe_ar_ledger
WHERE amount_settled < invoice_amount

---------------------------------------------------------------------


---------------------------------------------------------------------


---------------------------------------------------------------------



