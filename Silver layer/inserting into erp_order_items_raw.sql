INSERT INTO silver.erp_order_items (
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_at,
    price,
    freight_value,
    loaded_at
)
SELECT
    TRIM(order_id) AS order_id,
    order_item_id::INTEGER AS order_item_id,
    TRIM(product_id) AS product_id,
    TRIM(seller_id) AS seller_id,
    shipping_limit_date::TIMESTAMPTZ AS shipping_limit_at,
    price::NUMERIC(12,2) AS price,
    freight_value::NUMERIC(12,2) AS freight_value,
    NOW() AS loaded_at
FROM bronze.erp_order_items_raw



-------- Column by column insecption -----------------


SELECT * FROM bronze.erp_order_items_raw	WHERE  seller_id IS NULL
SELECT * FROM bronze.erp_order_items_raw 
WHERE CAST(price AS DECIMAL)  <1

SELECT * FROM bronze.erp_order_items_raw 
WHERE TRY_CAST(freight_value AS DECIMAL(10,2)) < 0

SELECT 	
	* 
	FROM bronze.erp_order_items_raw	
	WHERE order_id ILIKE '%8272b63d03f5f79c56e9e4120aec44ef%' OR 
	order_id ILIKE '%37ee401157a3a0b28c9c6d0ed8c3b24b%'

SELECT 
	order_id,
	COUNT(*)
	FROM bronze.erp_order_items_raw
	GROUP BY order_id
	HAVING COUNT(*) >19

SELECT 
	COUNT(*),
	order_id
FROM bronze.erp_order_items_raw
GROUP BY order_id
HAVING COUNT(*)>1