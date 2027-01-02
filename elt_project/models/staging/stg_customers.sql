SELECT
TRIM(customer_id) AS customer_id,
TRIM(customer_unique_id) AS customer_unique_id,
LPAD(TRIM(customer_zip_code_prefix), 5, '0') AS zip_code_prefix,
{{ clean_city('customer_city') }} AS city,
UPPER(TRIM(customer_state)) AS state
FROM {{ source('bronze', 'customers') }}