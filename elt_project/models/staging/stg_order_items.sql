SELECT 
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(order_item_id)::INT AS order_item_id,
        TRIM(product_id)::VARCHAR(32) AS product_id,
        TRIM(seller_id)::VARCHAR(32) AS seller_id,
        TRIM(shipping_limit_date)::TIMESTAMP AS shipping_limit_date,
        TRIM(price)::NUMERIC(10, 2) AS price,
        TRIM(freight_value)::NUMERIC(10, 2) AS freight_value
    FROM {{ source('bronze', 'order_items') }}