-- ex03
SELECT name, COUNT(*) AS total_count
FROM (
    SELECT pz.name, 1
    FROM person_order po
    JOIN menu m ON m.id = po.menu_id
    JOIN pizzeria pz ON m.pizzeria_id = pz.id
    UNION ALL
    SELECT pz.name, 1
    FROM person_visits pv
    JOIN pizzeria pz ON pv.pizzeria_id = pz.id
)
GROUP BY name
ORDER BY total_count DESC, name ASC;
