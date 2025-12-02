SELECT object_name FROM (
    SELECT 1 as source, name as object_name FROM person
    UNION ALL
    SELECT 2 as source, pizza_name as object_name FROM menu
) AS subquery
ORDER BY source, object_name;