

----Quality Checks

---------------------------------------------------------
--- DQ Check: Sales Table 
---------------------------------------------------------

SELECT *
FROM coffee_shops.silver.sales;


SELECT 
    transaction_id,
    transaction_date,
    transaction_time,
    time_category,
    time_category_sort_order,
    store_id,
    product_id,
    unit_price,
    transaction_qty,
    total_sales
FROM coffee_shops.silver.sales;



--- Row Count Check
--- Expection: 149 116

SELECT COUNT(*) AS record_count
FROM coffee_shops.silver.sales;

---- Obersevation:
---- Record Count: 149116



--- Check primary key: Duplicates and NULL 
--- Expection: No Results

SELECT transaction_id,
    COUNT(*)
FROM coffee_shops.silver.sales
GROUP BY transaction_id
HAVING COUNT(*) > 1;


--- Check Time Intervals
---Expectation: 5 Time Interval and respective Sort Order in sequence
SELECT DISTINCT
        time_category,
        time_category_sort_order
FROM  coffee_shops.silver.sales
ORDER BY 2;



---------------------------------------------------------
--- DQ Check: Product Table
---------------------------------------------------------

SELECT *
FROM coffee_shops.silver.product
ORDER BY 1;



--- CHeck Unwanted Spaces
--- Expectation: No result
SELECT 
    product_category,
    product_type,
    product_detail
FROM coffee_shops.silver.product
WHERE 
    product_category != TRIM(product_category)
    OR product_type  != TRIM(product_type )
    OR product_detail  != TRIM(product_detail);

--- Observation:
--- No Result

SELECT 
    product_type
FROM coffee_shops.silver.product
WHERE  product_type  != TRIM(product_type );

SELECT 
    product_detail
FROM coffee_shops.silver.product
WHERE  product_detail  != TRIM(product_detail);



---------------------------------------------------------
--- DQ Check: Store Table
---------------------------------------------------------


SELECT *
FROM coffee_shops.silver.store;

--- Checking Unwated Spaces
--- Expectation: No Result

SELECT 
 store_location
FROM coffee_shops.silver.store
WHERE store_location != TRIM(store_location) ;

--- Observation:
--- No result






