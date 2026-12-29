SELECT 
        TRIM(customer_id)::VARCHAR(32) AS customer_id,
        TRIM(customer_unique_id)::VARCHAR(32) AS customer_unique_id,
        TRIM(customer_zip_code_prefix)::INT AS customer_zip_code_prefix,
        INITCAP(TRIM(customer_city))::VARCHAR(50) AS customer_city,
        UPPER(TRIM(customer_state))::VARCHAR(2) AS customer_state
    FROM {{ source('bronze', 'customers') }}