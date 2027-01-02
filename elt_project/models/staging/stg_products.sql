SELECT 
        TRIM(product_id)::TEXT AS product_id,
        COALESCE(clean_text(product_category_name), 'unknown')::VARCHAR(50) AS product_category_name,
        TRIM(product_name_length)::INT AS product_name_length,
        TRIM(product_description_length)::INT AS product_description_length,
        TRIM(product_photos_qty)::INT AS product_photos_qty,
        TRIM(product_weight_g)::INT AS product_weight_g,
        TRIM(product_length_cm)::INT AS product_length_cm,
        TRIM(product_height_cm)::INT AS product_height_cm,
        TRIM(product_width_cm)::INT AS product_width_cm
    FROM {{ source('bronze', 'products') }}