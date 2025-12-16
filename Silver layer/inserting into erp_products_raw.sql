INSERT INTO silver.erp_products (
	product_id,
    product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm,
    loaded_at
)
SELECT
    TRIM(product_id) AS product_id,
	CASE TRIM(product_category_name)
    WHEN 'beleza_saude' THEN 'health_beauty'
    WHEN 'informatica_acessorios' THEN 'computers_accessories'
    WHEN 'automotivo' THEN 'auto'
    WHEN 'cama_mesa_banho' THEN 'bed_bath_table'
    WHEN 'moveis_decoracao' THEN 'furniture_decor'
    WHEN 'esporte_lazer' THEN 'sports_leisure'
    WHEN 'perfumaria' THEN 'perfumery'
    WHEN 'utilidades_domesticas' THEN 'housewares'
    WHEN 'telefonia' THEN 'telephony'
    WHEN 'relogios_presentes' THEN 'watches_gifts'
    WHEN 'alimentos_bebidas' THEN 'food_drink'
    WHEN 'bebes' THEN 'baby'
    WHEN 'papelaria' THEN 'stationery'
    WHEN 'tablets_impressao_imagem' THEN 'tablets_printing_image'
    WHEN 'brinquedos' THEN 'toys'
    WHEN 'telefonia_fixa' THEN 'fixed_telephony'
    WHEN 'ferramentas_jardim' THEN 'garden_tools'
    WHEN 'fashion_bolsas_e_acessorios' THEN 'fashion_bags_accessories'
    WHEN 'eletroportateis' THEN 'small_appliances'
    WHEN 'consoles_games' THEN 'consoles_games'
    WHEN 'audio' THEN 'audio'
    WHEN 'fashion_calcados' THEN 'fashion_shoes'
    WHEN 'cool_stuff' THEN 'cool_stuff'
    WHEN 'malas_acessorios' THEN 'luggage_accessories'
    WHEN 'climatizacao' THEN 'air_conditioning'
    WHEN 'construcao_ferramentas_construcao' THEN 'construction_tools_construction'
    WHEN 'moveis_cozinha_area_de_servico_jantar_e_jardim'
        THEN 'kitchen_dining_laundry_garden_furniture'
    WHEN 'construcao_ferramentas_jardim' THEN 'costruction_tools_garden'
    WHEN 'fashion_roupa_masculina' THEN 'fashion_male_clothing'
    WHEN 'pet_shop' THEN 'pet_shop'
    WHEN 'moveis_escritorio' THEN 'office_furniture'
    WHEN 'market_place' THEN 'market_place'
    WHEN 'eletronicos' THEN 'electronics'
    WHEN 'eletrodomesticos' THEN 'home_appliances'
    WHEN 'artigos_de_festas' THEN 'party_supplies'
    WHEN 'casa_conforto' THEN 'home_confort'
    WHEN 'construcao_ferramentas_ferramentas' THEN 'costruction_tools_tools'
    WHEN 'agro_industria_e_comercio' THEN 'agro_industry_and_commerce'
    WHEN 'moveis_colchao_e_estofado'
        THEN 'furniture_mattress_and_upholstery'
    WHEN 'livros_tecnicos' THEN 'books_technical'
    WHEN 'casa_construcao' THEN 'home_construction'
    WHEN 'instrumentos_musicais' THEN 'musical_instruments'
    WHEN 'moveis_sala' THEN 'furniture_living_room'
    WHEN 'construcao_ferramentas_iluminacao' THEN 'construction_tools_lights'
    WHEN 'industria_comercio_e_negocios'
        THEN 'industry_commerce_and_business'
    WHEN 'alimentos' THEN 'food'
    WHEN 'artes' THEN 'art'
    WHEN 'moveis_quarto' THEN 'furniture_bedroom'
    WHEN 'livros_interesse_geral' THEN 'books_general_interest'
    WHEN 'construcao_ferramentas_seguranca'
        THEN 'construction_tools_safety'
    WHEN 'fashion_underwear_e_moda_praia'
        THEN 'fashion_underwear_beach'
    WHEN 'fashion_esporte' THEN 'fashion_sport'
    WHEN 'sinalizacao_e_seguranca' THEN 'signaling_and_security'
    WHEN 'pcs' THEN 'computers'
    WHEN 'artigos_de_natal' THEN 'christmas_supplies'
    WHEN 'fashion_roupa_feminina' THEN 'fashio_female_clothing'
    WHEN 'eletrodomesticos_2' THEN 'home_appliances_2'
    WHEN 'livros_importados' THEN 'books_imported'
    WHEN 'bebidas' THEN 'drinks'
    WHEN 'cine_foto' THEN 'cine_photo'
    WHEN 'la_cuisine' THEN 'la_cuisine'
    WHEN 'musica' THEN 'music'
    WHEN 'casa_conforto_2' THEN 'home_comfort_2'
    WHEN 'portateis_casa_forno_e_cafe'
        THEN 'small_appliances_home_oven_and_coffee'
    WHEN 'cds_dvds_musicais' THEN 'cds_dvds_musicals'
    WHEN 'dvds_blu_ray' THEN 'dvds_blu_ray'
    WHEN 'flores' THEN 'flowers'
    WHEN 'artes_e_artesanato' THEN 'arts_and_craftmanship'
    WHEN 'fraldas_higiene' THEN 'diapers_and_hygiene'
    WHEN 'fashion_roupa_infanto_juvenil'
        THEN 'fashion_childrens_clothes'
    WHEN 'seguros_e_servicos' THEN 'security_and_services'
    ELSE 'unknown'
	END AS product_category_name,
    CAST(product_name_lenght AS INTEGER) AS product_name_length,
    CAST(product_description_lenght AS INTEGER) AS product_description_length,
    CAST(product_photos_qty AS INTEGER) AS product_photos_qty,
    CAST(product_weight_g AS INTEGER) AS product_weight_g,
    CAST(product_length_cm AS INTEGER) AS product_length_cm,
    CAST(product_height_cm AS INTEGER) AS product_height_cm,
    CAST(product_width_cm AS INTEGER) AS product_width_cm,
    CURRENT_TIMESTAMP AS loaded_at
FROM bronze.erp_products_raw












SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS distinct_products,
    COUNT(*) - COUNT(DISTINCT product_id) AS duplicate_products
FROM bronze.erp_products_raw;




SELECT * 
	FROM bronze.erp_products_raw 
	WHERE product_length_cm IS NULL

SELECT * 
	FROM bronze.erp_products_raw
	where product_category_name 
		ILIKE '%automotivo%' 
		OR product_category_name 
		ILIKE '%beleza_saude%'
