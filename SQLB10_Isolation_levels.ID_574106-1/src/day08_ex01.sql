-- ex01

-- Смотрим уровень изоляции 
SHOW TRANSACTION ISOLATION LEVEL;

-- Session #1 
-- Начинаем
BEGIN;

-- Session #2
-- Тоже начинаем

BEGIN;

-- Session #1

SELECT name, rating FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2

SELECT name, rating FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1

UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';

-- Session #2

UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

-- На этом шаге postgres у Session #2 не выполняет команду и ждёт когда будет COMMIT в Session #1

-- Фиксируем Session #1

COMMIT;

-- Фиксируем Session #2

COMMIT;

-- Проверяем значение

SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- rating = 3.6