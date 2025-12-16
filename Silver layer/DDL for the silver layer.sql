/* =========================================================
   SILVER LAYER DDL
   Database  : PostgreSQL
   Layer     : Silver
   Purpose   : Cleaned, typed, analytics-ready structures
   ========================================================= */

-- 1. Create Silver schema
CREATE SCHEMA IF NOT EXISTS silver;

-- =========================================================
-- 2. CRM TABLES
-- =========================================================

-- 2.1 Customers
CREATE TABLE IF NOT EXISTS silver.crm_customers (
    customer_id            TEXT PRIMARY KEY,
    customer_unique_id     TEXT,
    zip_code_prefix        TEXT,
    city                   TEXT,
    state                  TEXT,
    loaded_at              TIMESTAMPTZ DEFAULT NOW()
);

-- 2.2 Geolocation
CREATE TABLE IF NOT EXISTS silver.crm_geolocation (
    zip_code_prefix   TEXT,
    latitude          NUMERIC(12,8),
    longitude         NUMERIC(12,8),
    city              TEXT,
    state             TEXT,
    loaded_at         TIMESTAMPTZ DEFAULT NOW()
);

-- 2.3 Order Reviews
CREATE TABLE IF NOT EXISTS silver.crm_order_reviews (
    review_id            TEXT,
    order_id             TEXT,
    review_score         INTEGER,
    review_created_at    TIMESTAMPTZ,
    review_answered_at   TIMESTAMPTZ,
    loaded_at            TIMESTAMPTZ DEFAULT NOW()
);

-- =========================================================
-- 3. ERP TABLES
-- =========================================================

-- 3.1 Orders
CREATE TABLE IF NOT EXISTS silver.erp_orders (
    order_id                     TEXT PRIMARY KEY,
    customer_id                  TEXT,
    order_status                 TEXT,
    order_purchase_ts            TIMESTAMPTZ,
    order_approved_ts            TIMESTAMPTZ,
    delivered_carrier_ts         TIMESTAMPTZ,
    delivered_customer_ts        TIMESTAMPTZ,
    estimated_delivery_ts        TIMESTAMPTZ,
    loaded_at                    TIMESTAMPTZ DEFAULT NOW()
);

-- 3.2 Order Items
CREATE TABLE IF NOT EXISTS silver.erp_order_items (
    order_id          TEXT,
    order_item_id     INTEGER,
    product_id        TEXT,
    seller_id         TEXT,
    shipping_deadline TIMESTAMPTZ,
    price             NUMERIC(12,2),
    freight_value     NUMERIC(12,2),
    loaded_at         TIMESTAMPTZ DEFAULT NOW(),
    PRIMARY KEY (order_id, order_item_id)
);

-- 3.3 Order Payments
CREATE TABLE IF NOT EXISTS silver.erp_order_payments (
    order_id            TEXT,
    payment_sequence    INTEGER,
    payment_type        TEXT,
    installments        INTEGER,
    payment_value       NUMERIC(12,2),
    loaded_at           TIMESTAMPTZ DEFAULT NOW(),
    PRIMARY KEY (order_id, payment_sequence)
);

-- 3.4 Products
CREATE TABLE IF NOT EXISTS silver.erp_products (
    product_id                TEXT PRIMARY KEY,
    category_name_pt          TEXT,
    name_length               INTEGER,
    description_length        INTEGER,
    photos_qty                INTEGER,
    weight_g                  NUMERIC(12,2),
    length_cm                 NUMERIC(12,2),
    height_cm                 NUMERIC(12,2),
    width_cm                  NUMERIC(12,2),
    loaded_at                 TIMESTAMPTZ DEFAULT NOW()
);

-- 3.5 Sellers
CREATE TABLE IF NOT EXISTS silver.erp_sellers (
    seller_id        TEXT PRIMARY KEY,
    zip_code_prefix  TEXT,
    city             TEXT,
    state            TEXT,
    loaded_at        TIMESTAMPTZ DEFAULT NOW()
);

-- 3.6 Product Category Translation
CREATE TABLE IF NOT EXISTS silver.erp_product_category_translation (
    category_name_pt   TEXT PRIMARY KEY,
    category_name_en   TEXT,
    loaded_at          TIMESTAMPTZ DEFAULT NOW()
);
