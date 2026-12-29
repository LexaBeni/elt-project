SELECT
        TRIM(product_category_name)::VARCHAR(50) AS product_category_name,
        TRIM(product_category_name_english)::VARCHAR(50) AS product_category_name_english
    FROM {{ source('bronze', 'product_category_name_translation') }}