-- ex06
CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS 
SELECT DISTINCT pizzeria.name AS pizzeria_name FROM person_visits pv
JOIN person ON person.id = pv.person_id
JOIN pizzeria ON pizzeria.id = pv.pizzeria_id
JOIN menu ON pizzeria.id = menu.pizzeria_id
WHERE menu.price < 800 AND pv.visit_date = '2022-01-08' AND person.name = 'Dmitriy';
