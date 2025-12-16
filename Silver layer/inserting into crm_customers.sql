INSERT INTO silver.crm_customers (
    customer_id,
    zip_code_prefix,
    city,
    state,
    loaded_at
)
SELECT DISTINCT
    TRIM(customer_id) AS customer_id,
    NULLIF(TRIM(customer_zip_code_prefix), '') AS zip_code_prefix,
    INITCAP(NULLIF(TRIM(customer_city), '')) AS customer_city,
    CASE TRIM(customer_state)
        WHEN 'AC' THEN 'Acre'
        WHEN 'AL' THEN 'Alagoas'
        WHEN 'AM' THEN 'Amazonas'
        WHEN 'AP' THEN 'Amapá'
        WHEN 'BA' THEN 'Bahia'
        WHEN 'CE' THEN 'Ceará'
        WHEN 'DF' THEN 'Distrito Federal'
        WHEN 'ES' THEN 'Espírito Santo'
        WHEN 'GO' THEN 'Goiás'
        WHEN 'MA' THEN 'Maranhão'
        WHEN 'MG' THEN 'Minas Gerais'
        WHEN 'MS' THEN 'Mato Grosso do Sul'
        WHEN 'MT' THEN 'Mato Grosso'
        WHEN 'PA' THEN 'Pará'
        WHEN 'PB' THEN 'Paraíba'
        WHEN 'PE' THEN 'Pernambuco'
        WHEN 'PI' THEN 'Piauí'
        WHEN 'PR' THEN 'Paraná'
        WHEN 'RJ' THEN 'Rio de Janeiro'
        WHEN 'RN' THEN 'Rio Grande do Norte'
        WHEN 'RO' THEN 'Rondônia'
        WHEN 'RR' THEN 'Roraima'
        WHEN 'RS' THEN 'Rio Grande do Sul'
        WHEN 'SC' THEN 'Santa Catarina'
        WHEN 'SE' THEN 'Sergipe'
        WHEN 'SP' THEN 'São Paulo'
        WHEN 'TO' THEN 'Tocantins'
        ELSE 'Unknown'
    END AS customer_state,
    NOW() AS loaded_at
FROM bronze.crm_customers_raw
WHERE customer_id IS NOT NULL
  AND TRIM(customer_id) <> '';




---------- Inspection------------------

SELECT * FROM bronze.crm_customers_raw  WHERE customer_id LIKE '00012a2ce6f8dcda20d059ce98491703'
SELECT DISTINCT customer_state FROM bronze.crm_customers_raw 

-- Check for NULLs
SELECT COUNT(*) AS null_count
FROM bronze.crm_customers_raw
WHERE customer_id IS NULL;

-- Check for duplicates
SELECT customer_id, COUNT(*) AS cnt
FROM bronze.crm_customers_raw
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- Length consistency
SELECT customer_zip_code_prefix, LENGTH(customer_zip_code_prefix)
FROM bronze.crm_customers_raw
GROUP BY customer_zip_code_prefix, LENGTH(customer_zip_code_prefix)
ORDER BY LENGTH(customer_zip_code_prefix);

-- Non-numeric characters
SELECT *
FROM bronze.crm_customers_raw
WHERE customer_zip_code_prefix !~ '^[0-9]+$';

-- Duplicate check
SELECT
	COUNT(customer_zip_code_prefix)
FROM bronze.crm_customers_raw
GROUP BY customer_zip_code_prefix
HAVING COUNT(customer_zip_code_prefix) > 1


SELECT * FROM  bronze.crm_customers_raw
WHERE customer_zip_code_prefix IS NOT NULL


-- Leading/trailing spaces
SELECT *
FROM bronze.crm_customers_raw
WHERE customer_city <> TRIM(customer_city);

-- Case inconsistency
SELECT customer_city, COUNT(*)
FROM bronze.crm_customers_raw
GROUP BY customer_city
ORDER BY COUNT(*) DESC;


SELECT
customer_state,
CASE customer_state
    WHEN 'AC' THEN 'Acre'
    WHEN 'AL' THEN 'Alagoas'
    WHEN 'AM' THEN 'Amazonas'
    WHEN 'AP' THEN 'Amapá'
    WHEN 'BA' THEN 'Bahia'
    WHEN 'CE' THEN 'Ceará'
    WHEN 'DF' THEN 'Distrito Federal'
    WHEN 'ES' THEN 'Espírito Santo'
    WHEN 'GO' THEN 'Goiás'
    WHEN 'MA' THEN 'Maranhão'
    WHEN 'MG' THEN 'Minas Gerais'
    WHEN 'MS' THEN 'Mato Grosso do Sul'
    WHEN 'MT' THEN 'Mato Grosso'
    WHEN 'PA' THEN 'Pará'
    WHEN 'PB' THEN 'Paraíba'
    WHEN 'PE' THEN 'Pernambuco'
    WHEN 'PI' THEN 'Piauí'
    WHEN 'PR' THEN 'Paraná'
    WHEN 'RJ' THEN 'Rio de Janeiro'
    WHEN 'RN' THEN 'Rio Grande do Norte'
    WHEN 'RO' THEN 'Rondônia'
    WHEN 'RR' THEN 'Roraima'
    WHEN 'RS' THEN 'Rio Grande do Sul'
    WHEN 'SC' THEN 'Santa Catarina'
    WHEN 'SE' THEN 'Sergipe'
    WHEN 'SP' THEN 'São Paulo'
    WHEN 'TO' THEN 'Tocantins'
    ELSE 'Unknown'
END AS customer_state_full_name
FROM bronze.crm_customers_raw


