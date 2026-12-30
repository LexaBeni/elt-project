SELECT
order_status, COUNT(*) AS total_orders,
COUNT(*) FILTER (WHERE order_approved_at IS NULL) AS missing_approved,
COUNT(*) FILTER (WHERE order_delivered_customer_date IS NULL) AS missing_delivered
FROM bronze.orders
GROUP BY order_status ORDER BY total_orders DESC;
