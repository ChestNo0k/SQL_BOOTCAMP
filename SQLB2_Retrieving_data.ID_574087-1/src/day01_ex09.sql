SELECT DISTINCT pizzeria_id
FROM menu
WHERE pizzeria_id NOT IN (SELECT pizzeria_id FROM person_visits);


SELECT DISTINCT pizzeria_id
FROM menu
WHERE NOT EXISTS (
    SELECT 1 FROM person_visits WHERE person_visits.pizzeria_id = menu.pizzeria_id
);