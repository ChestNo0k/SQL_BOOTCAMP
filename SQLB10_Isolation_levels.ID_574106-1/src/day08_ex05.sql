-- ex05

-- Session #1
-- Проверяем уровень изоляции (должен быть read committed)
SHOW TRANSACTION ISOLATION LEVEL;

-- Начинаем транзакцию
BEGIN;

-- Первая агрегация: суммируем рейтинги всех пиццерий
SELECT SUM(rating) FROM pizzeria;
-- Результат: 21.9

-- Session #2 (параллельно)
-- Начинаем транзакцию
BEGIN;

-- Вставляем новую пиццерию "Kazan Pizza" с рейтингом 5
INSERT INTO pizzeria VALUES (10, 'Kazan Pizza', 5);

-- Фиксируем изменения
COMMIT;

-- Session #1 (продолжение)
-- Вторая агрегация: снова суммируем рейтинги всех пиццерий (в той же транзакции)
SELECT SUM(rating) FROM pizzeria;
-- Результат: 26.9
-- Два одинаковых запроса в одной транзакции вернули разные результаты

-- Фиксируем транзакцию
COMMIT;

-- Финальные проверки

-- Session #1
SELECT SUM(rating) FROM pizzeria;
-- Session #2
SELECT SUM(rating) FROM pizzeria;
-- Результаты: 26.9