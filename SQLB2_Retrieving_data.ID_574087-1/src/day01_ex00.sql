-- Напиши SQL-запрос, который объединит в один общий список идентификаторы меню и 
--названия пицц из таблицы menu, а также идентификаторы и имена людей из таблицы person.
-- В итоговом результате столбцы должны называться так, как показано в примере ниже - сначала выборка по object_id, а затем по object_name.

SELECT id as object_id, name as object_name FROM person
UNION
SELECT id as object_id, pizza_name as object_name FROM menu
ORDER BY object_id, object_name;