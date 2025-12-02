-- ex00
SELECT name, rating
FROM pizzeria 
LEFT JOIN person_visits on pizzeria.id = person_visits.pizzeria_id
WHERE person_visits.pizzeria_id IS NULL;
