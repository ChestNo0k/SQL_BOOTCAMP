-- ex00

-- Session #1
-- Начинаем
BEGIN;

-- Обновляем данные
UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut';

-- Проверяем изменения в Session #1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2
-- Проверяем Pizza Hut в Session #2 (должны быть не видны до COMMIT)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
-- Фиксируем изменения для всех сессий
COMMIT;

-- Session #2 (продолжение)
-- Проверяем снова (теперь ВИДНЫ)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
