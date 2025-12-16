CREATE VIEW gold.dim_product AS
SELECT
    ROW_NUMBER() OVER (ORDER BY product_id) AS customer_key, --- This create a unique key for each customer
	product_id,
	product_category_name,
	product_name_length,
	product_photos_qty,
	product_weight_g,
	product_length_cm,
	product_height_cm,
	product_width_cm
	FROM silver.erp_products