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

-- Query #3
-- Cross-check: how many invoices are there where the amount_settled is less than the invoice_amount (i.e. not settled)? 
SELECT COUNT(invoice_no)
FROM sizwe_ar_ledger
WHERE amount_settled < invoice_amount

---------------------------------------------------------------------

-- Query #4
-- Phase 1
-- A) Identifying potential integrity gaps
-- The below query looks for any customers that have placed orders but aren't in the customers list
SELECT COUNT(*)
FROM sizwe_sales_orders so
LEFT JOIN sizwe_customers c 
    ON so.customer_id = c.customer_id
WHERE c.customer_id IS NULL 

-- Query #5
-- Phase 1
-- B) Identifying potential integrity gaps
-- The below query compares the sum of revenue from sales_lines, sum of invoice amount from ar_ledger, and sum of revenue from gl_revenue
SELECT ROUND(SUM(line_revenue), 2) AS sl_revenue,
    (SELECT ROUND(SUM(invoice_amount), 2) FROM sizwe_ar_ledger) AS invoice_revenue,
    (SELECT ROUND(SUM(credit - debit), 2) FROM sizwe_gl_transactions WHERE account_code = 4000 OR account_code = 4010) AS gl_revenue
FROM sizwe_sales_lines

-- Query #6
-- Phase 1
-- C) Identifying potential integrity gaps
-- The below query checks for whether there are any products that are sold which aren't accounted for in the product list
SELECT COUNT(*)
FROM sizwe_sales_lines sl
LEFT JOIN sizwe_products p
    ON sl.sku = p.sku
WHERE p.sku IS NULL

-- Query #7
-- Phase 1
-- D) Identifying potential integrity gaps
-- The below query checks for whether any primary keys are duplicated
SELECT "sales_orders" AS table_name, COUNT(*) - COUNT(DISTINCT order_id) AS count_duplicate_PK FROM sizwe_sales_orders
UNION ALL
SELECT "customers", COUNT(*) - COUNT(DISTINCT customer_id) FROM sizwe_customers
UNION ALL
SELECT "products", COUNT(*) - COUNT(DISTINCT sku) FROM sizwe_products 
UNION ALL
SELECT "rep_visits", COUNT(*) - COUNT(DISTINCT visit_id) FROM sizwe_rep_visits
UNION ALL 
SELECT "ar_ledger", COUNT(*) - COUNT(DISTINCT invoice_no) FROM sizwe_ar_ledger
UNION ALL 
SELECT "promo_id", COUNT(*) - COUNT(DISTINCT promo_id) FROM sizwe_trade_promotions
UNION ALL
SELECT "vendors", COUNT(*) - COUNT(DISTINCT vendor_id) FROM sizwe_vendors 
UNION ALL
SELECT "chart_of_accounts", COUNT(*) - COUNT(DISTINCT account_code) FROM sizwe_chart_of_accounts 
UNION ALL
SELECT "ap_payments", COUNT(*) - COUNT(DISTINCT payment_id) FROM sizwe_ap_payments 
UNION ALL
SELECT "ap_invoices", COUNT(*) - COUNT(DISTINCT invoice_id) FROM sizwe_ap_invoices
UNION ALL
SELECT "cost_centres", COUNT(*) - COUNT(DISTINCT cost_centre) FROM sizwe_cost_centres 
UNION ALL
SELECT "gl_transactions", COUNT(*) - COUNT(DISTINCT transaction_id) FROM sizwe_gl_transactions




