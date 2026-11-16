-- ==========================================================
-- DATASET OVERVIEW
-- Purpose: Understand the structure of the transactions data
-- before beginning the business analysis.
-- ==========================================================


-- Q0.1 - Preview the transaction table

SELECT * 
FROM transactions
LIMIT 5;

-- Q0.2 - Which store locations exist in the dataset?

SELECT DISTINCT store_location
FROM transactions
ORDER BY store_locations;

-- Q0.3 Which store ID belongs to each location?

SELECT DISTINCT 
    store_id,
    store_location
FROM transactions
ORDER BY store_id;

-- Q0.4 Which product categories exist?

-- Return each unique value from product_category
-- ORDER BY defaults to ascending order (ASC)

SELECT DISTINCT
    product_category
FROM transactions
ORDER BY product_category;

-- Q0.5 Which product_type values belong to each product_category?
-- SQL sorts by the first column first, then sorts matching rows using the second column.

SELECT DISTINCT
    product_category,
    product_type
FROM transactions
ORDER BY product_category, product_type;