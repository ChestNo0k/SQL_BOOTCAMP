-- ex08

SELECT DISTINCT ps.name 
FROM person ps
JOIN person_order po ON po.person_id = ps.id
JOIN menu ON menu.id = po.menu_id
WHERE
ps.gender = 'male' 
AND 
(menu.pizza_name = 'mushroom pizza' OR menu.pizza_name = 'pepperoni pizza')
AND 
(ps.address = 'Moscow' OR ps.address = 'Samara')
ORDER BY name DESC;
