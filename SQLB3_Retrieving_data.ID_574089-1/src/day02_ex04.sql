-- ex04

SELECT pizza_name, pz.name as pizzeria_name, price 
FROM pizzeria pz JOIN menu mn ON pz.id = mn.pizzeria_id
WHERE pizza_name = 'mushroom pizza' OR pizza_name = 'pepperoni pizza'
ORDER BY pizza_name, pizzeria_name; 
