-- ex05
CREATE VIEW v_price_with_discount AS
SELECT person_name, pizza_name, real_price, discount_price
FROM (
    SELECT person.name AS person_name, 
           menu.pizza_name, 
           menu.price AS real_price, 
           CAST(menu.price * 0.9 AS INTEGER) AS discount_price
    FROM person_order po
    JOIN person ON person.id = po.person_id
    JOIN menu ON po.menu_id = menu.id
) AS subquery
ORDER BY person_name, pizza_name;
