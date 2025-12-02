-- ex12
WITH vars AS (
    SELECT COALESCE(MAX(id), 0) AS max_id,
           (SELECT id FROM menu WHERE pizza_name = 'greek pizza') AS pizza_id
    FROM person_order
)
INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT vars.max_id + person.id,
       person.id,
       vars.pizza_id,
       '2022-02-25'
FROM vars, person;
