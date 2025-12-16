INSERT INTO silver.erp_order_payments (
    order_id,
    payment_sequence,
    payment_type,
    payment_installments,
    payment_value,
    loaded_at
)
SELECT
    TRIM(order_id) AS order_id,
    payment_sequential::INTEGER AS payment_sequence,
    LOWER(TRIM(payment_type)) AS payment_type,
    payment_installments::INTEGER AS payment_installments,
    payment_value::NUMERIC(12,2) AS payment_value,
    NOW() AS loaded_at
FROM bronze.erp_order_payments_raw

WHERE order_id IS NOT NULL
  AND TRIM(order_id) <> ''
  AND payment_sequential::INTEGER >= 1
  AND payment_installments::INTEGER >= 0
  AND payment_value >= 0;