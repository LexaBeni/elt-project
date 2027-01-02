SELECT COUNT(*) AS multi_review_orders
FROM (SELECT order_id FROM bronze.order_reviews
GROUP BY order_id HAVING COUNT(*) > 1) t;