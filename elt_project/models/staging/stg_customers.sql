WITH ranked_customers AS (
    SELECT
    TRIM(c.customer_id) AS customer_id,
    TRIM(c.customer_unique_id) AS customer_unique_id,
    LPAD(TRIM(c.customer_zip_code_prefix), 5, '0') AS zip_code_prefix,
    {{ clean_city('c.customer_city') }} AS city,
    UPPER(TRIM(c.customer_state)) AS state,
    ROW_NUMBER() OVER (PARTITION BY TRIM(c.customer_unique_id) ORDER BY o.order_purchase_timestamp DESC NULLS LAST, TRIM(c.customer_id)) AS rn
    FROM {{ source('bronze', 'customers') }} AS c
    LEFT JOIN {{ source('bronze', 'orders') }} AS o ON TRIM(c.customer_id) = TRIM(o.customer_id)
)
SELECT
customer_id,
customer_unique_id,
zip_code_prefix,
city,
state
FROM ranked_customers WHERE rn = 1