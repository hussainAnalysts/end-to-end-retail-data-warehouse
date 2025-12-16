INSERT INTO silver.erp_orders (
    order_id,
    customer_id,
    order_status,
    order_purchase_at,
    order_approved_at,
    order_delivered_carrier_at,
    order_delivered_customer_at,
    order_estimated_delivery_at,
    loaded_at
)
SELECT
    TRIM(order_id) AS order_id,
    customer_id,
    order_status,
    CAST(order_purchase_timestamp AS TIMESTAMP) AS order_purchase_timestamp,
    CAST(order_approved_at AS TIMESTAMP) AS order_approved_at,
    CAST(order_delivered_carrier_date AS TIMESTAMP) AS order_delivered_customer_date,
    CAST(order_delivered_customer_date AS TIMESTAMP) AS order_estimated_delivered_date,
	CAST(order_estimated_delivery_date AS TIMESTAMP) AS order_estimated_delivery_date,
    CURRENT_TIMESTAMP AS loaded_at
FROM bronze.erp_orders_raw;



------Inseption--------------------

SELECT *  FROM bronze.erp_orders_raw

	order_approved_at,
	order_delivered_carrier_date,
	order_delivered_customer_date
FROM bronze.erp_orders_raw 
WHERE LOWER(order_status) IN ('canceled', 'unavailable', 'processing')


SELECT DISTINCT order_status FROM bronze.erp_orders_raw

	order_id,
	COUNT(*)
FROM bronze.erp_orders_raw
GROUP BY order_id
HAVING COUNT(*)>1

