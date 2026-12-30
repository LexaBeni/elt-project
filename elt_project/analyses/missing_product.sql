SELECT
p.product_category_name, t.product_category_name_english,
COUNT(*) AS product_count
FROM bronze.products p
LEFT JOIN bronze.product_category_name_translation t
ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NULL
OR t.product_category_name_english IS NULL
GROUP BY p.product_category_name, t.product_category_name_english ORDER BY product_count DESC;
