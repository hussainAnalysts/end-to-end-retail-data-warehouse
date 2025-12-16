INSERT INTO silver.crm_geolocation (
    zip_code_prefix,
    latitude,
    longitude,
    city,
    state,
    loaded_at
)
SELECT 
    NULLIF(TRIM(geolocation_zip_code_prefix), '') AS zip_code_prefix,
    geolocation_lat::NUMERIC(12,8) AS latitude,
    geolocation_lng::NUMERIC(12,8) AS longitude,
    INITCAP(NULLIF(TRIM(geolocation_city), '')) AS city,
    CASE TRIM(geolocation_state)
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
    END AS state,
    NOW() AS loaded_at
FROM bronze.crm_geolocation_raw;

-------🔷: Column-by-Column Inspection -------------- 163
SELECT DISTINCT geolocation_city FROM bronze.crm_geolocation_raw
SELECT DISTINCT geolocation_state FROM bronze.crm_geolocation_raw where geolocation_state ILIKE '%Ms%'

-- Check for nulls
SELECT COUNT(*) AS null_count
FROM bronze.crm_geolocation_raw
WHERE geolocation_zip_code_prefix IS NULL;

-- Check for duplicates
SELECT 
	geolocation_zip_code_prefix, 
	geolocation_city,
	COUNT(*)
FROM bronze.crm_geolocation_raw
GROUP BY 
	geolocation_zip_code_prefix,
	geolocation_city
HAVING COUNT(*) > 1;

-- Non-numeric characters
SELECT *
FROM bronze.crm_geolocation_raw
WHERE geolocation_zip_code_prefix !~ '^[0-9]+$';

SELECT MIN(geolocation_lat) AS min_lat, MAX(geolocation_lat) AS max_lat
FROM bronze.crm_geolocation_raw;

-- Optional: check for non-numeric values
SELECT *
FROM bronze.crm_geolocation_raw
WHERE geolocation_lat IS NULL;

SELECT MIN(geolocation_lng) AS min_lng, MAX(geolocation_lng) AS max_lng
FROM bronze.crm_geolocation_raw;

SELECT *
FROM bronze.crm_geolocation_raw  
WHERE geolocation_zip_code_prefix ILIKE '%1037%';

SELECT DISTINCT geolocation_city
FROM bronze.crm_geolocation_raw
WHERE geolocation_city IS NULL OR TRIM(geolocation_city) = '';

