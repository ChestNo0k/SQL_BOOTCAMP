-- ex07

INSERT INTO menu (id, pizzeria_id, pizza_name, price)
VALUES (19, (SELECT id FROM pizzeria WHERE name = 'Dominos'), 'greek pizza', 800);
