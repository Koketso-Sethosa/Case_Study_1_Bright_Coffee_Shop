



-----------------------------------------------------------------------------------
---- Loading Silver Table
-----------------------------------------------------------------------------------


-----------------------------------------------------------------------------------
--- LOADING SALES TABLE
-----------------------------------------------------------------------------------



INSERT INTO coffee_shops.silver.sales
SELECT    
    transaction_id,
    transaction_date ,
    DATE_FORMAT(transaction_time,"HH:mm:ss") AS transaction_time, 			-- Changing Time Format
		CASE
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '06:00:00' AND '08:59:99' THEN "Early Morning"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '09:00:00' AND '11:59:99' THEN "Late Morning"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '12:00:00' AND '14:59:99' THEN "Early Afternoon"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '15:00:00' AND '17:59:99' THEN "Late Afternoon"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '18:00:00' AND '20:59:99' THEN "Evening"
                ELSE "Other"
                END AS time_category,             							---- Creating a time bucket
        CASE
                WHEN time_category = "Early Morning"  	THEN 1
                WHEN time_category = "Late Morning" 	THEN 2
                WHEN time_category = "Early Afternoon" 	THEN 3
                WHEN time_category = "Late Afternoon" 	THEN 4
                WHEN time_category = "Evening" 			THEN 5
                ELSE 6
                END AS time_category_sort_order,
    store_id,
    product_id,
	CAST(REPLACE(unit_price,",",".") AS DECIMAL(10,2)) AS unit_price,  ---Change Data Type from String to Decimal and correcting "," with ".",
	transaction_qty,
	transaction_qty * CAST(REPLACE(unit_price,",",".") AS DECIMAL(10,2)) AS total_sales  ---- Creating A Sales Amount per line (Unit Price * Qty)
FROM coffee_shops.bronze.sales
WHERE transaction_id IS NOT NULL;


-----------------------------------------------------------------------------------
---LOADING PRODUCT TABLE
-----------------------------------------------------------------------------------



INSERT INTO coffee_shops.silver.product
SELECT DISTINCT  
    product_id,
    TRIM(product_category) AS product_category,
    TRIM(product_type) AS product_type,
    TRIM(product_detail) AS roduct_detail
FROM coffee_shops.bronze.sales
WHERE product_id IS NOT NULL;


-----------------------------------------------------------------------------------
---LOADING STORE TABLE
-----------------------------------------------------------------------------------



INSERT INTO coffee_shops.silver.store
SELECT DISTINCT   
    store_id,
    TRIM(store_location)
FROM coffee_shops.bronze.sales
WHERE store_location IS NOT NULL;


-----------------------------------------------------------------------------------
---LOADING TIME INTERVAL TABLE
-----------------------------------------------------------------------------------

INSERT INTO coffee_shops.silver.time_interval

SELECT    
   -- DATE_FORMAT(transaction_time,"HH:mm:ss") AS transaction_time, 			-- Changing Time Format
		CASE
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '06:00:00' AND '08:59:99' THEN "Early Morning"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '09:00:00' AND '11:59:99' THEN "Late Morning"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '12:00:00' AND '14:59:99' THEN "Early Afternoon"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '15:00:00' AND '17:59:99' THEN "Late Afternoon"
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss") BETWEEN '18:00:00' AND '20:59:99' THEN "Evening"
                ELSE "Other"
            END AS time_category, 			---- Creating a time bucket
		CASE
                WHEN time_category = "Early Morning"  	THEN 1
                WHEN time_category = "Late Morning" 	THEN 2
                WHEN time_category = "Early Afternoon" 	THEN 3
                WHEN time_category = "Late Afternoon" 	THEN 4
                WHEN time_category = "Evening" 			THEN 5
                ELSE 6
            END AS time_interval_key,
        CASE
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss")  BETWEEN '06:00:00' AND '08:59:99' THEN 1
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss")  BETWEEN '09:00:00' AND '11:59:99' THEN 2
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss")  BETWEEN '12:00:00' AND '14:59:99' THEN 3
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss")  BETWEEN '15:00:00' AND '17:59:99' THEN 4
                WHEN DATE_FORMAT(transaction_time,"HH:mm:ss")  BETWEEN '18:00:00' AND '20:59:99' THEN 5
                ELSE 6
            END AS time_interval_sort_order  							---- Creating a sort order for time interval
FROM coffee_shops.bronze.sales;