




----------------------------------------------------------
-----Creating Time category dimensional view
----------------------------------------------------------
--DROP VIEW coffee_shops.gold.dim_time_category;

CREATE OR REPLACE VIEW coffee_shops.gold.dim_time_category AS

SELECT
    ROW_NUMBER() OVER (ORDER BY time_category_sort_order) AS time_category_key,   ---- adding surrogate key
    time_category,
    time_category_sort_order
FROM (
         SELECT DISTINCT
         time_category,
         time_category_sort_order
         FROM coffee_shops.silver.sales) t;

----------------------------------------------------
-----Create store view: gold.dim_store
-----------------------------------------------------

CREATE OR REPLACE VIEW coffee_shops.gold.dim_store AS

SELECT
    ROW_NUMBER() OVER (ORDER BY store_id) AS store_key,   ----- Adding surrogate key
    store_id,
    store_location
FROM coffee_shops.silver.store
ORDER BY store_id;


---------------------------------------------------------
----- Create Product view:  gold.dim_product
---------------------------------------------------------

CREATE OR REPLACE VIEW coffee_shops.gold.dim_product AS

SELECT
    ROW_NUMBER() OVER (ORDER BY product_id) AS product_key,   ---- Adding surrogate key
    product_id,
    product_category,
    product_type,
    product_detail
FROM coffee_shops.silver.product
WHERE product_id IS NOT NULL
ORDER BY 1;





----------------------------------------------------------
----  Create Sales view: gold.fact_sales
----------------------------------------------------------

CREATE OR REPLACE VIEW coffee_shops.gold.fact_sales AS

SELECT 
    s.transaction_id,
    s.transaction_date,
    s.transaction_time,
    tc.time_category_key,
    sl.store_key,
    p.product_key,
    s.unit_price,
    s.transaction_qty AS quantity,
    s.total_sales
FROM coffee_shops.silver.sales s
LEFT JOIN coffee_shops.gold.dim_time_category tc
ON tc.time_category = s.time_category
LEFT JOIN coffee_shops.gold.dim_store sl
ON sl.store_id = s.store_id
LEFT JOIN  coffee_shops.gold.dim_product p
ON p.product_id = s.product_id;