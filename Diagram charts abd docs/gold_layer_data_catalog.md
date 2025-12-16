## Gold Layer – Data Catalog

This catalog provides a **business-facing definition** of each Gold layer table and column. It is designed to support governance, analytics alignment, and stakeholder clarity.

---

### Dim_Customer

**Business Description:**
Represents the master customer profile enriched with geographic attributes. One record per unique customer.

| Column Name | Description |
|------------|------------|
| customer_key | Surrogate key generated in the warehouse |
| customer_id | Business identifier from source systems |
| zip_code | Customer postal code |
| customer_city | Standardized customer city name |
| customer_state | Customer state (full name) |
| customer_latitude | Latitude derived from geolocation data |
| customer_longitude | Longitude derived from geolocation data |
| created_at | Record creation timestamp in Gold layer |

---

### Dim_Product

**Business Description:**
Defines product attributes and physical characteristics used for category analysis, logistics insights, and sales performance evaluation.

| Column Name | Description |
|------------|------------|
| product_key | Surrogate product identifier |
| product_id | Product business key |
| product_category | Product category name (English) |
| product_name_length | Length of product name |
| product_photos_qty | Number of product photos |
| product_weight_g | Product weight in grams |
| product_length_cm | Product length in centimeters |
| product_height_cm | Product height in centimeters |
| product_width_cm | Product width in centimeters |
| created_at | Record creation timestamp |

---

### Fact_Order

**Business Description:**
Captures transactional order data at order-item granularity. Integrates customer, product, seller, payment, pricing, and review metrics.

| Column Name | Description |
|------------|------------|
| order_key | Surrogate fact table identifier |
| customer_key | Foreign key to Dim_Customer |
| product_key | Foreign key to Dim_Product |
| order_id | Source system order identifier |
| order_item_id | Line item identifier within an order |
| order_status | Current status of the order |
| review_score | Customer review score |
| payment_type | Method of payment |
| payment_installments | Number of installments |
| payment_sequence | Payment sequence number |
| payment_value | Monetary value of payment |
| price | Item selling price |
| order_approved_at | Timestamp order was approved |
| order_estimated_delivery | Estimated delivery timestamp |
| seller_city | Seller city |
| seller_state | Seller state (full name) |
| created_at | Record creation timestamp |

---

### Governance Notes

- Gold layer tables are read-optimized and analytics-ready
- All dimensions use surrogate keys
- Business definitions aligned to reporting KPIs
- Source-to-target lineage maintained in Silver layer

---

### Recommended Next Step

Proceed with **dim_customer population logic** followed by dim_product, then fact_order loading.

