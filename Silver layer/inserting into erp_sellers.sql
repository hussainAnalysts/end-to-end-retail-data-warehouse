INSERT INTO silver.erp_sellers
(
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state,
    loaded_at
)
SELECT
    TRIM(seller_id) AS seller_id,
    seller_zip_code_prefix,
    INITCAP(TRIM(seller_city)) AS seller_city,

    CASE TRIM(seller_state)
        WHEN 'AC' THEN 'Acre'
        WHEN 'AL' THEN 'Alagoas'
        WHEN 'AM' THEN 'Amazonas'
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
        WHEN 'RS' THEN 'Rio Grande do Sul'
        WHEN 'SC' THEN 'Santa Catarina'
        WHEN 'SE' THEN 'Sergipe'
        WHEN 'SP' THEN 'São Paulo'
        ELSE 'Unknown'
   	 END AS seller_state,
    CURRENT_TIMESTAMP AS loaded_at
FROM bronze.erp_sellers_raw;



-------------Workings----------------------------------


SELECT 
	*
FROM bronze.erp_sellers_raw 
WHERE seller_state IS NULL 


SELECT 
	COUNT(*),
	seller_zip_code_prefix
FROM bronze.erp_sellers_raw 
GROUP BY seller_zip_code_prefix
HAVING 	COUNT(*)>1
