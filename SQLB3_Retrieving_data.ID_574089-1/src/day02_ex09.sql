-- ex09

WITH order_with_pepperoni AS (
    SELECT person_id, pizza_name 
    FROM person_order ps JOIN menu ON ps.menu_id = menu.id
    WHERE pizza_name = 'pepperoni pizza'
), order_with_cheese AS (
    SELECT person_id, pizza_name 
    FROM person_order ps JOIN menu ON ps.menu_id = menu.id
    WHERE pizza_name = 'cheese pizza'
)

SELECT ps.name 
FROM person ps
JOIN order_with_pepperoni ord1 ON ps.id = ord1.person_id
JOIN order_with_cheese ord2 ON ps.id = ord2.person_id 
WHERE
ps.gender = 'female'
ORDER BY name;
