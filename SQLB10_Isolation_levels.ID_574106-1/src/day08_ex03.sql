-- ex03

-- Session #1
-- Проверяем уровень изоляции (должен быть read committed)
SHOW TRANSACTION ISOLATION LEVEL;

-- Начинаем
BEGIN;

-- Проверяем рейтинг Pizza Hut
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Результат: rating = 4

-- Session #2 (параллельно)
-- Начинаем транзакцию
BEGIN;

-- Обновляем рейтинг Pizza Hut на 3.6
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

-- Фиксируем изменения (делаем их видимыми для других транзакций)
COMMIT;

-- Session #1 (продолжение)
-- Второе чтение: снова проверяем рейтинг Pizza Hut в той же транзакции
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Результат: rating = 3.6

-- Завершаем транзакцию
COMMIT;

-- Финальная проверка
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Результат: rating = 3.6
