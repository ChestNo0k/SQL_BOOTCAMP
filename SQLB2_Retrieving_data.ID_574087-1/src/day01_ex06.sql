SELECT action_date, person.name AS person_name
FROM (
    SELECT visit_date AS action_date, person_id FROM person_visits
    INTERSECT
    SELECT order_date AS action_date, person_id FROM person_order
) AS subquery
JOIN person ON subquery.person_id = person.id
ORDER BY action_date ASC, person_name DESC;