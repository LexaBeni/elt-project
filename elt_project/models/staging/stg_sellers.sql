SELECT 
        TRIM(seller_id)::VARCHAR(32) AS seller_id,
        TRIM(seller_zip_code_prefix)::INT AS seller_zip_code_prefix,
        INITCAP(TRIM(seller_city))::VARCHAR(50) AS seller_city,
        UPPER(TRIM(seller_state))::VARCHAR(2) AS seller_state
    FROM {{ source('bronze', 'sellers') }}