-- ex07

-- Session #1
-- Начинаем транзакцию (можно использовать уровень изоляции по умолчанию)
BEGIN;

-- Session #2 (параллельно)
-- Начинаем транзакцию
BEGIN;

-- Session #1 (продолжение)
-- Обновляем строку с id=1
UPDATE pizzeria SET rating = 4 WHERE id = 1;
-- Успешно выполнено, блокировка на id=1 удерживается Session #1

-- Session #2 (продолжение)
-- Обновляем строку с id=2
UPDATE pizzeria SET rating = 2 WHERE id = 2;
-- Успешно выполнено, блокировка на id=2 удерживается Session #2

-- Session #1 (продолжение)
-- Пытаемся обновить строку с id=2 (но блокировка удерживается Session #2)
UPDATE pizzeria SET rating = 4 WHERE id = 2;
-- Команда ЗАВИСАЕТ, ждёт освобождения блокировки от Session #2

-- Session #2 (продолжение)
-- Пытаемся обновить строку с id=1 (но блокировка удерживается Session #1)
UPDATE pizzeria SET rating = 2 WHERE id = 1;
-- DEADLOCK! PostgreSQL обнаруживает взаимоблокировку
-- ERROR: deadlock detected
-- Транзакция Session #2 автоматически откатывается

-- Session #1 (продолжение)
-- После отката Session #2 блокировка освобождается
-- UPDATE из предыдущего шага выполняется успешно
COMMIT;

