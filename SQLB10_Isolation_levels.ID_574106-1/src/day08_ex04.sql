-- ex04

-- Session #1
-- Устанавливаем уровень изоляции SERIALIZABLE
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;

-- Первое чтение: проверяем рейтинг Pizza Hut
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Результат: rating = 3.6

-- Session #2 (параллельно)
-- Устанавливаем уровень изоляции SERIALIZABLE
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;

-- Обновляем рейтинг Pizza Hut на 3.0
UPDATE pizzeria SET rating = 3.0 WHERE name = 'Pizza Hut';

-- Фиксируем изменения
COMMIT;

-- Session #1 (продолжение)
-- Второе чтение: снова читаем рейтинг Pizza Hut
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Результат: rating = 3.6

-- Фиксируем транзакцию (успешно)
COMMIT;

-- Проверяем финальный результат (вне транзакции)
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
-- Результат: rating = 3.0 (теперь видим изменения из Session #2)
