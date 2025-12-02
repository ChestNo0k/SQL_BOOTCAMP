-- ex10
WITH vars AS (
    SELECT COALESCE(MAX(id), 0) AS max_id,
           (SELECT id FROM menu WHERE pizza_name = 'sicilian pizza') AS pizza_id,
           (SELECT id FROM person WHERE name = 'Denis') AS denis_id,
           (SELECT id FROM person WHERE name = 'Irina') AS irina_id
    FROM person_order
)
INSERT INTO person_order (id, person_id, menu_id, order_date)
VALUES ((SELECT max_id + 1 FROM vars), (SELECT denis_id FROM vars), (SELECT pizza_id FROM vars), '2022-02-24'),
       ((SELECT max_id + 2 FROM vars), (SELECT irina_id FROM vars), (SELECT pizza_id FROM vars), '2022-02-24');
