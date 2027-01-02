WITH cleaned AS (
    SELECT
    TRIM(order_id)::TEXT AS order_id,
    {{ clean_text('payment_sequential') }}::INT AS payment_sequential,
    LOWER(TRIM(payment_type))::VARCHAR(45) AS payment_type,
    {{ clean_text('payment_installments') }}::INT AS payment_installments,
    {{ clean_text('payment_value') }}::NUMERIC(10, 2) AS payment_value
    FROM {{ source('bronze', 'order_payments') }}
)
SELECT
order_id,
SUM(payment_value)::NUMERIC(10, 2) AS total_payment_value,
MAX(payment_installments)::INT AS total_installments,
COUNT(*)::INT AS total_sequential,
(ARRAY_AGG(payment_type ORDER BY payment_value DESC, payment_sequential ASC))[1] AS primary_payment_type
FROM cleaned
GROUP BY order_id
