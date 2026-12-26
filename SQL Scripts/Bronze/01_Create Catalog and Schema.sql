
------------------------------------------------------------------
--- Creating a Catalog and Schema Table
------------------------------------------------------------------



--- Creating coffee shop catalog
CREATE CATALOG IF NOT EXISTS coffee_shops

--- Creating Bronze Layer
CREATE SCHEMA IF NOT EXISTS coffee_shops.bronze;

---  Creating Silver Layer
CREATE SCHEMA IF NOT EXISTS coffee_shops.silver;