

---- Creating Silver Table


CREATE TABLE IF NOT EXISTS coffee_shops.silver.sales (
		transaction_id				BIGINT,
		transaction_date			DATE,
		transaction_time			TIME,
		time_interval				STRING,
		time_interval_key			BIGINT,
		store_id					BIGINT,
		product_id					BIGINT,
		unit_price 					DECIMAL,
		transaction_qty				BIGINT,
		total_sales 				DECIMAL
)


CREATE TABLE IF NOT EXISTS coffee_shops.silver.product (
		product_id					BIGINT,
		product_category			STRING,
		product_type				STRING,
		product_detail   			STRING
)

CREATE TABLE IF NOT EXISTS coffee_shops.silver.time_interval (
		time_interval_key			BIGINT,
		time_interval				STRING,
		time_interval_sort_order	BIGINT
)

CREATE TABLE IF NOT EXISTS coffee_shops.silver.time (
		store_id					BIGINT,
		store_location				STRING
)