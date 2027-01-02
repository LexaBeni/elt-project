SELECT COUNT(*) AS multi_payment_orders
FROM (SELECT order_id FROM bronze.order_payments
GROUP BY order_id HAVING COUNT(*) > 1) t;