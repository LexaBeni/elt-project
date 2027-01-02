SELECT
    TRIM(p.product_id) AS product_id,
    COALESCE({{ clean_text('p.product_category_name') }}, 'unknown') AS product_category_name_pt,
    COALESCE(
    {{ clean_text('t.product_category_name_english') }},
    CASE
    WHEN TRIM(p.product_category_name) = 'pc_gamer' THEN 'pc_gamer'
    WHEN TRIM(p.product_category_name) = 'portateis_cozinha_e_preparadores_de_alimentos' THEN 'portable_kitchen_food_preparers'
    ELSE COALESCE(NULLIF(TRIM(p.product_category_name), ''), 'unknown')
    END
    ) AS product_category_name_en,
    {{ clean_text('p.product_name_lenght') }}::INT AS product_name_length,
    {{ clean_text('p.product_description_lenght') }}::INT AS product_description_length,
    {{ clean_text('p.product_photos_qty') }}::INT AS product_photos_qty,
    {{ clean_text('p.product_weight_g') }}::INT AS product_weight_g,
    {{ clean_text('p.product_length_cm') }}::INT AS product_length_cm,
    {{ clean_text('p.product_height_cm') }}::INT AS product_height_cm,
    {{ clean_text('p.product_width_cm') }}::INT AS product_width_cm
FROM {{ source('bronze', 'products') }} AS p
LEFT JOIN {{ ref('stg_product_category_name_translation') }} AS t
ON TRIM(p.product_category_name) = TRIM(t.product_category_name)