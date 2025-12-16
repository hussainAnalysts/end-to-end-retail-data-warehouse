INSERT INTO silver.crm_order_reviews (
    review_id,
    order_id,
    review_score,
    review_created_at,
    review_answered_at,
    loaded_at
)
SELECT DISTINCT
    TRIM(review_id) AS review_id,
    TRIM(order_id) AS order_id,
    review_score::INTEGER AS review_score,
    review_creation_date::TIMESTAMPTZ AS review_created_at,
    review_answer_timestamp::TIMESTAMPTZ AS review_answered_at,
    NOW() AS loaded_at
FROM bronze.crm_order_reviews_raw
WHERE review_id IS NOT NULL
  AND TRIM(review_id) <> ''
  AND order_id IS NOT NULL
  AND TRIM(order_id) <> ''
  AND review_creation_date IS NOT NULL;




SELECT * FROM bronze.crm_order_reviews_raw   
SELECT COUNT(*) 
FROM bronze.crm_order_reviews_raw
WHERE review_id IS NULL OR TRIM(review_id) = '';


SELECT DISTINCT review_score
FROM bronze.crm_order_reviews_raw
ORDER BY review_score;


SELECT *
FROM bronze.crm_order_reviews_raw
WHERE review_score NOT BETWEEN '1' AND '5'
OR review_score IS NULL;
