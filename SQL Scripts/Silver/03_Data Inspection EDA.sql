


-------------------------------------------------------------------------
--DATA INSPECTION - EDA
-------------------------------------------------------------------------


-------------------------------------------------------------------------
-- 1. Inspecting the data types
--------------------------------------------------------------------------

DESCRIBE TABLE coffee_shops.bronze.sales;

-- Observation: 
-- Unit Price is String, need to convert to Decimal


---------------------------------------------------------------------------
-- 2. Counting the number of Records
---------------------------------------------------------------------------

SELECT COUNT(*)
FROM coffee_shops.bronze.sales;

-- Observation: 
-- Count is : 149116


-----------------------------------------------------------------------------
--- 3. Inspecting for Duplicate Check
------------------------------------------------------------------------------


SELECT *,
        COUNT(*)
FROM coffee_shops.bronze.sales
GROUP BY ALL
HAVING COUNT(*)>1;

--- No Duplicate Found


------------------------------------------------------------------------------
--- 4. Checking for NULL/Missing Values
-------------------------------------------------------------------------------


SELECT *,
        CASE
        WHEN transaction_id IS NULL THEN 'Missing transaction_id'
        WHEN transaction_date IS NULL THEN 'Missing transaction_dare'
        WHEN transaction_time IS NULL THEN "Missing transaction_time"
        WHEN transaction_qty IS NULL THEN "Missing transaction_qty"
        WHEN store_id IS NULL THEN "Missing_store_id"
        WHEN store_location IS NULL THEN "Missing_store_locaation"
        WHEN product_id IS NULL THEN "Missing_product_id"
        WHEN unit_price IS NULL THEN "Missing_unit_price"
        WHEN product_category IS NULL THEN "Missing_product_category"
        WHEN product_type IS NULL THEN "Missing_product_type"
        WHEN product_detail IS NULL THEN "Missing_product_detail"
        END AS rejection_reason 
FROM coffee_shops.bronze.sales
WHERE 
        transaction_id IS NULL
        OR transaction_date IS NULL 
        OR transaction_time IS NULL 
        OR transaction_qty IS NULL 
        OR store_id IS NULL 
        OR store_location IS NULL 
        OR product_id IS NULL 
        OR unit_price IS NULL 
        OR product_category IS NULL 
        OR product_type IS NULL 
        OR product_detail IS NULL ;

--- Observation:
--- No NULL Values identified


-----------------------------------------------------------------------------
----- 5. Checking Opening and closing times
-----------------------------------------------------------------------------


SELECT 
        MIN(DATE_FORMAT(transaction_time,"HH:mm:ss")) AS Min_Time,
        MAX(DATE_FORMAT(transaction_time,"HH:mm:ss")) AS Max_Time
FROM coffee_shops.bronze.sales;

---- 6am - 8:59pm Time Interval


----------------------------------------------------------------------------------
------6. Checking Opening and Closing Times
----------------------------------------------------------------------------------


SELECT 
        MIN(transaction_date) AS Min_Date,
        MAX(transaction_date) AS Max_Date
FROM coffee_shops.bronze.sales;

---Opening Time - 01/01/2023
---Closing Time - 30/06/2023

---------------------------------------------------------------------------
--- 7. Inspecting Store Dimension Values
---------------------------------------------------------------------------

--- Store Inspection
SELECT DISTINCT
    store_id,
    store_location
FROM coffee_shops.bronze.sales;

--- There are 3 distinct location number their unique respective store id


---------------------------------------------------------------------------------
--- 8. Inspecting Product Category's
---------------------------------------------------------------------------------


--- Product Inspection
SELECT DISTINCT
    product_id,
    product_type,
    product_category,
    product_detail
FROM coffee_shops.bronze.sales
ORDER BY 2,3,4 ASC;

--- Observation:
--- There is a Relationship between the 3 Product dimension
--- Level 1: 9 Product Category's
--- Level 2: 29 Product Types
--- Level 3: 80 Product being sold


--- Product Category Inspection

SELECT DISTINCT
    product_category
FROM coffee_shops.bronze.sales
ORDER BY product_category ASC;

--- Observation:
--- There is 9 unique product categorys



SELECT DISTINCT
    product_type
FROM coffee_shops.bronze.sales
ORDER BY product_type ASC;

--- Observation:
--- There is 29 unique product categorys



--- Product Type Inspection

SELECT DISTINCT
     product_type
FROM coffee_shops.bronze.sales
ORDER BY  product_type ASC;

--- Observation:
--- The data is consistent and contains 29 Products Types 





------------------------------------------------------------------------------
--- 9. Inspecting for unwanted spaces
------------------------------------------------------------------------------

SELECT
    product_type
FROM coffee_shops.bronze.sales
WHERE product_type != TRIM(product_type);

--- No Results

SELECT
    product_category
FROM coffee_shops.bronze.sales
WHERE product_category != TRIM(product_category);

--- No Results

SELECT
    product_detail,
    COUNT(*)
FROM coffee_shops.bronze.sales
WHERE product_detail != TRIM(product_detail)
GROUP BY product_detail
HAVING COUNT(*) > 1;

---- 1952 Records have spaces


SELECT
    store_location,
    COUNT(*)
FROM coffee_shops.bronze.sales
WHERE store_location != TRIM(store_location)
GROUP BY store_location
HAVING COUNT(*) > 1;


--- No Result

SELECT 
        transaction_id,
        COUNT(*) AS duplicate_count
FROM coffee_shops.bronze.sales
GROUP BY transaction_id
HAVING COUNT(*) > 1 OR transaction_id IS NULL;


---

-----------------------------------------------------------------------------------------
---- 10. Check for Invalid Date
-----------------------------------------------------------------------------------------


SELECT transaction_date
FROM coffee_shops.bronze.sales
WHERE transaction_date IS NULL;

--- No records presented 



-----------------------------------------------------------------------------------------
---- 11. Inspecting for Negative Values / NULLS on Unit Price
-----------------------------------------------------------------------------------------


SELECT unit_price
FROM coffee_shops.bronze.sales
WHERE  unit_price IS NULL OR unit_price <=0;

--- No Results

-----------------------------------------------------------------------------------------
---- 12. Inspecting for Negative quantity's
-----------------------------------------------------------------------------------------


SELECT transaction_qty
FROM coffee_shops.bronze.sales
WHERE  transaction_qty IS NULL OR transaction_qty <=0;

-- No Results