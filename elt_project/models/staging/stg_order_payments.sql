SELECT
        TRIM(order_id)::VARCHAR(32) AS order_id,
        TRIM(payment_sequential)::INT AS payment_sequential,
        TRIM(payment_type)::VARCHAR(45) AS payment_type,
        TRIM(payment_installments)::INT AS payment_installments,
        TRIM(payment_value)::NUMERIC(10, 2) AS payment_value
    FROM {{ source('bronze', 'order_payments') }}