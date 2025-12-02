-- ex00
SELECT pizza_name, price, pizzeria.name AS pizzeria_name, visit_date 
FROM person_visits pv
JOIN pizzeria ON pv.pizzeria_id = pizzeria.id 
JOIN menu ON pizzeria.id = menu.pizzeria_id
WHERE pv.person_id = (SELECT id FROM person WHERE name = 'Kate') AND price BETWEEN 800 AND 1000
ORDER BY pizza_name, price, pizzeria_name;
