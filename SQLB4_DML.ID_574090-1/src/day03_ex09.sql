-- ex09
WITH vars AS (
    SELECT COALESCE(MAX(id), 0) AS max_id,
           (SELECT id FROM pizzeria WHERE name = 'Dominos') AS pizzeria_id,
           (SELECT id FROM person WHERE name = 'Denis') AS denis_id,
           (SELECT id FROM person WHERE name = 'Irina') AS irina_id
    FROM person_visits
)
INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES ((SELECT max_id + 1 FROM vars), (SELECT denis_id FROM vars), (SELECT pizzeria_id FROM vars), '2022-02-24'),
       ((SELECT max_id + 2 FROM vars), (SELECT irina_id FROM vars), (SELECT pizzeria_id FROM vars), '2022-02-24');
