-- ex02
SELECT pizza_name, price, pizzeria.name AS pizzeria_name FROM menu
LEFT JOIN person_order ON person_order.menu_id = menu.id
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
WHERE order_date IS NULL
ORDER BY pizza_name, price;
