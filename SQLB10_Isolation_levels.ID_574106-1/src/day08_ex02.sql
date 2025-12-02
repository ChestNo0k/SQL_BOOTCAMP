-- Session #1

-- Устанавливаем изоляцию REPEATABLE READ
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Читаем rating
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2 (параллельно)
-- Устанавливаем изоляцию REPEATABLE READ
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Читаем rating
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1 (продолжение)
-- Обновляем rating на 4
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';

-- Session #2 (продолжение)
-- Пытаемся обновить rating на 3.6 (команда будет ждать)
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

-- Session #1 (продолжение)
-- Фиксируем изменения
COMMIT;

-- Session #2 (продолжение)
-- После COMMIT из Session #1 получаем ошибку:
-- ERROR: could not serialize access due to concurrent update
-- Транзакция автоматически откачена

COMMIT;
-- Результат: ROLLBACK (или предупреждение, что транзакция уже откачена)

-- Проверяем финальный результат
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Результат: rating = 4
