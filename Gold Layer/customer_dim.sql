CREATE  VIEW gold.dim_customer AS

SELECT DISTINCT
    ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
	c.customer_id AS customer_id,
	c.zip_code_prefix AS zip_code,
	c.city AS customer_city,
	c.state AS customer_state,
	g.latitude AS customer_latitude,
	g.longitude AS customer_longitude
FROM  silver.crm_geolocation AS g
	 JOIN silver.crm_customers AS c
	ON c.zip_code_prefix = g.zip_code_prefix;