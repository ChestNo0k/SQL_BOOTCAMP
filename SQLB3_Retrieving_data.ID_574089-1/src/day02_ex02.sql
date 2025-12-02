-- ex02

SELECT COALESCE(person.name, '-') AS person_name, 
       pv.visit_date, 
       COALESCE(pizzeria.name, '-') AS pizzeria_name
FROM person
FULL OUTER JOIN (
    SELECT person_id, visit_date, pizzeria_id 
    FROM person_visits 
    WHERE visit_date BETWEEN '2022-01-01' AND '2022-01-03'
) AS pv ON person.id = pv.person_id
FULL OUTER JOIN pizzeria ON pizzeria.id = pv.pizzeria_id
ORDER BY person_name, visit_date, pizzeria_name;
