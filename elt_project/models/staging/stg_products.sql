SELECT 
        TRIM(product_id)::VARCHAR(32) AS product_id,
        TRIM(product_category_name)::VARCHAR(50) AS product_category_name,
        TRIM(product_name_lenght)::INT AS product_name_length,
        TRIM(product_description_lenght)::INT AS product_description_lenght,
        TRIM(product_photos_qty)::INT AS product_photos_qty,
        TRIM(product_weight_g)::INT AS product_weight_g,
        TRIM(product_length_cm)::INT AS product_length_cm,
        TRIM(product_height_cm)::INT AS product_height_cm,
        TRIM(product_width_cm)::INT AS product_width_cm
    FROM {{ source('bronze', 'products') }}