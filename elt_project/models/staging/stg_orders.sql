SELECT
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(customer_id)::VARCHAR(32) AS customer_id,
        TRIM(order_status)::VARCHAR(20) AS order_status,
        TRIM(order_purchase_timestamp)::TIMESTAMP AS order_purchase_timestamp,
        TRIM(order_approved_at)::TIMESTAMP AS order_approved_at,
        TRIM(order_delivered_carrier_date)::TIMESTAMP AS order_delivered_carrier_date,
        TRIM(order_delivered_customer_date)::TIMESTAMP AS order_delivered_customer_date,
        TRIM(order_estimated_delivery_date)::TIMESTAMP AS order_estimated_delivery_date
    FROM {{ source('bronze', 'orders') }}