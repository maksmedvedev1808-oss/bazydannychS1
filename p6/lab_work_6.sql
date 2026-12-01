PRAGMA foreign_keys = ON;

-- Завдання 1. Оновлення фактової таблиці
-- Заповнюємо дату повернення для видачі id = 3

UPDATE loans
SET return_date = '2026-10-01'
WHERE id = 3;

SELECT * FROM loans WHERE id = 3;


-- Завдання 2. Оновлення таблиці-виміру
-- Змінюємо прізвище читача id = 2

UPDATE readers
SET last_name = 'Коваленко'
WHERE id = 2;

SELECT * FROM readers WHERE id = 2;


-- Завдання 3. Видалення одного рядка з loans

SELECT COUNT(*) AS loans_before_delete FROM loans;

DELETE FROM loans
WHERE id = 10;

SELECT COUNT(*) AS loans_after_delete FROM loans;


-- Завдання 4. Перевірка ON DELETE SET NULL

-- Перевіряємо видачу, пов'язану з читачем id = 6
SELECT * FROM loans WHERE reader_id = 6;

-- Видаляємо читача
DELETE FROM readers
WHERE id = 6;

-- Перевіряємо, чи залишилася видача без reader_id
SELECT * FROM loans WHERE id = 7;

-- Перевіряємо зовнішні ключі
PRAGMA foreign_key_check;