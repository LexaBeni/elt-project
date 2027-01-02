SELECT
    TRIM(seller_id)::TEXT AS seller_id,
    LPAD(TRIM(seller_zip_code_prefix), 5, '0') AS seller_zip_code_prefix,
    {{ clean_city('seller_city') }}::VARCHAR(50) AS seller_city,
    UPPER(TRIM(seller_state))::VARCHAR(2) AS seller_state
FROM {{ source('bronze', 'sellers') }}