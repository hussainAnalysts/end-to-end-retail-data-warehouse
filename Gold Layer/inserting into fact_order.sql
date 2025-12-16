CREATE VIEW gold.fact_order AS
SELECT
    ROW_NUMBER() OVER (ORDER BY o.order_id) AS order_key,
  	c.customer_key,
   	pr.customer_key AS product_key,
	o.order_id,
	o.order_item_id,
	r.review_score,
	s.order_status,
	p.payment_installments,
	p.payment_sequence,
	p.payment_type,
	p.payment_value,
	o.price,
	o.freight_value,
	s.order_approved_at,
	s.order_estimated_delivery_at,
	ss.seller_city,
	ss.seller_state
	FROM  silver.erp_order_items AS o
	LEFT JOIN silver.crm_order_reviews as r
	ON o.order_id = r.order_id
	LEFT JOIN silver.erp_order_payments AS p
	ON o.order_id = p.order_id
	LEFT JOIN  silver.erp_orders AS s
	ON o.order_id = s.order_id
	LEFT JOIN silver.erp_sellers AS ss
	ON ss.seller_id = o.seller_id
	LEFT JOIN gold.dim_product AS pr
	ON o.product_id = pr.product_id
	LEFT JOIN gold.dim_customer AS c
	ON s.customer_id = c.customer_id