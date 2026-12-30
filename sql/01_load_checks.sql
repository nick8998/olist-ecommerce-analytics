-- Проверка полноты загрузки всех 9 таблиц (ожидаемое vs фактическое число строк)
WITH actual_counts AS (
    SELECT 'customers'                         AS table_name, COUNT(*) AS actual_rows, 99441   AS expected_rows FROM customers
    UNION ALL
    SELECT 'geolocations',                                    COUNT(*),                1000163                  FROM geolocations
    UNION ALL
    SELECT 'orders',                                          COUNT(*),                99441                    FROM orders
    UNION ALL
    SELECT 'order_items',                                     COUNT(*),                112650                   FROM order_items
    UNION ALL
    SELECT 'order_payments',                                  COUNT(*),                103886                   FROM order_payments
    UNION ALL
    SELECT 'order_reviews',                                   COUNT(*),                99224                    FROM order_reviews
    UNION ALL
    SELECT 'products',                                        COUNT(*),                32951                    FROM products
    UNION ALL
    SELECT 'sellers',                                         COUNT(*),                3095                     FROM sellers
    UNION ALL
    SELECT 'product_category_name_translation',               COUNT(*),                71                       FROM product_category_name_translation
)
SELECT
    table_name,
    expected_rows,
    actual_rows,
    actual_rows - expected_rows AS diff,
    CASE WHEN actual_rows = expected_rows THEN 'OK' ELSE 'MISMATCH' END AS status
FROM actual_counts
ORDER BY table_name;

-- Проверка ссылочной целостности (отсутствие «сиротских» order_id в дочерних таблицах)
SELECT 'order_items -> orders' AS fk_check, COUNT(*) AS orphan_rows
FROM order_items oi
LEFT JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'order_payments -> orders', COUNT(*)
FROM order_payments op
LEFT JOIN orders o ON o.order_id = op.order_id
WHERE o.order_id IS NULL
UNION ALL
SELECT 'order_reviews -> orders', COUNT(*)
FROM order_reviews r
LEFT JOIN orders o ON o.order_id = r.order_id
WHERE o.order_id IS NULL;
