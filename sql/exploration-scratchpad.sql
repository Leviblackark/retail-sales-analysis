-- Show me transactions only from the Coffee product category.
SELECT * -- return all columns
FROM transactions -- from the transactions table
WHERE product_category = 'Coffee' -- only keep Coffee rows
LIMIT 10; -- show only the first 10 matching rows


-- Filter by two conditions
-- Show Coffee transactions from the Astoria store only.
SELECT * 
FROM transactions
WHERE product_category = 'Coffee'
    AND store_id = 3 -- Astoria store
LIMIT 10;

-- What are the highest-priced Coffee transactions in Astoria?
SELECT *
FROM transactions
WHERE product_category = 'Coffee'
    AND store_id = 3
ORDER BY unit_price DESC -- DESC sorts from highest to lowest, so it's reverse of ASC
LIMIT 10;


-- Business question:
-- How many Coffee transactions happened at the Astoria store?
SELECT COUNT(*) AS coffee_transactions_at_astoria
FROM transactions
WHERE product_category = 'Coffee'
    AND store_id = 3;

-- If one transaction has transaction_qty = 2, COUNT(*) still counts that as one transaction.
-- How many Coffee units were sold at the Astoria store?
SELECT SUM(transaction_qty) AS coffee_units_sold_at_astoria
FROM transactions
WHERE product_category = 'Coffee'
    AND store_id = 3;

-- Calculate sales revenue
-- How much sales revenue did Coffee generate at the Astoria store?

-- transaction_qty * unit_price
-- SUM() adds up all the values in a column
SELECT SUM(transaction_qty * unit_price) AS coffee_sales_revenue_at_astoria
FROM transactions
WHERE product_category = 'Coffee'
    AND store_id = 3;

-- How much Coffee revenue did each store generate?
-- Organised by store_id
SELECT
    store_id,
    SUM(transaction_qty * unit_price) AS coffee_sales_revenue
FROM transactions
WHERE product_category = 'Coffee'
GROUP BY store_id;

-- orgganised by store_location
SELECT 
    store_location,
    SUM(transaction_qty * unit_price) AS coffee_sales_revenue
FROM transactions
WHERE product_category =  'Coffee'
GROUP BY store_location
ORDER BY coffee_sales_revenue DESC;
