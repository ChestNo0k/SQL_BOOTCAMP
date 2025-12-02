-- ex02
SELECT 
    p.name AS name,
    m.pizza_name AS pizza_name,
    m.price AS price,
    ROUND(m.price * (100 - pd.discount) / 100) AS discount_price,
    pz.name AS pizzeria_name
FROM person_order po
JOIN menu m ON po.menu_id = m.id
JOIN person p ON po.person_id = p.id
JOIN pizzeria pz ON pz.id = m.pizzeria_id
JOIN person_discounts pd ON pd.person_id = p.id AND pd.pizzeria_id = pz.id
ORDER BY name, pizza_name;
