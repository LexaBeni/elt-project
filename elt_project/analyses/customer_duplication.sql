SELECT
COUNT(*) AS total_customer_rows,
COUNT(DISTINCT customer_id) AS unique_customer_ids,
COUNT(DISTINCT customer_unique_id) AS unique_customers,
COUNT(*) - COUNT(DISTINCT customer_unique_id) AS repeat_customer_ids
FROM bronze.customers;
