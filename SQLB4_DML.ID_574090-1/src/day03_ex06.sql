-- ex06
WITH pizzeria_menu AS (
    SELECT menu.pizza_name, pz.name AS pizzeria_name, menu.price 
    FROM menu
    JOIN pizzeria pz ON menu.pizzeria_id = pz.id 
)


SELECT pm1.pizza_name AS pizza_name, pm1.pizzeria_name AS pizzeria_name_1, 
pm2.pizzeria_name AS pizzeria_name_2, pm1.price
FROM pizzeria_menu pm1 
JOIN pizzeria_menu pm2 ON pm1.pizza_name = pm2.pizza_name 
AND pm1.pizzeria_name < pm2.pizzeria_name 
AND pm1.price = pm2.price
ORDER BY pizza_name;
