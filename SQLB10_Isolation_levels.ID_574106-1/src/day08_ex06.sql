-- ex06

-- Session #1
-- Устанавливаем уровень изоляции REPEATABLE READ
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Первая агрегация: суммируем рейтинги всех пиццерий
SELECT SUM(rating) FROM pizzeria;
-- Результат: 26.9 

-- Session #2 (параллельно)
-- Начинаем транзакцию
BEGIN;

-- Вставляем новую пиццерию
INSERT INTO pizzeria VALUES (11, 'Kazan Pizza 2', 4);

-- Фиксируем изменения
COMMIT;

-- Session #1 (продолжение)
-- Вторая агрегация: снова суммируем рейтинги (в той же транзакции)
SELECT SUM(rating) FROM pizzeria;
-- Результат: 26.9
-- Аномалии Phantom Read нет

-- Фиксируем транзакцию Session #1
COMMIT;

-- Третья агрегация: суммируем рейтинги
SELECT SUM(rating) FROM pizzeria;
-- Результат: 30.9
-- После COMMIT Session #1 начинает видеть изменения Session #2
