-- ex07

WITH pizzeria_less_800 AS (
    SELECT pizzeria.name as pizzeria_name, pizzeria.id 
    FROM pizzeria 
    JOIN menu ON menu.pizzeria_id = pizzeria.id
    WHERE menu.price < 800
)

SELECT pl.pizzeria_name
FROM person_visits pv
JOIN person ps ON pv.person_id = ps.id
JOIN pizzeria_less_800 pl ON pl.id = pv.pizzeria_id  
WHERE ps.name = 'Dmitriy' AND pv.visit_date = '2022-01-08';
