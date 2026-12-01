
-- Практика 18. Варіант 1 — Бібліотека

-- Завдання 1. Похідне числове значення
ALTER TABLE books
ADD COLUMN weekly_copies INTEGER
GENERATED ALWAYS AS (copies_count * 7) VIRTUAL;

SELECT id, title, copies_count, weekly_copies
FROM books;

-- Завдання 2. Похідний логічний прапорець
ALTER TABLE books
ADD COLUMN is_novel INTEGER
GENERATED ALWAYS AS (
    CASE
        WHEN genre IS NULL THEN NULL
        WHEN genre = 'Роман' THEN 1
        ELSE 0
    END
) VIRTUAL;

SELECT id, title, genre, is_novel
FROM books;

-- Завдання 3. Спроба прямої зміни згенерованого стовпця
UPDATE books
SET weekly_copies = 100
WHERE id = 1;

-- Завдання 4. Автоматичний перерахунок
SELECT id, title, copies_count, weekly_copies
FROM books
WHERE id = 1;

UPDATE books
SET copies_count = copies_count + 1
WHERE id = 1;

SELECT id, title, copies_count, weekly_copies
FROM books
WHERE id = 1;

-- Повернення початкової кількості примірників
UPDATE books
SET copies_count = copies_count - 1
WHERE id = 1;

-- Завдання 5. Фільтрація за згенерованим стовпцем
SELECT id, title, copies_count, weekly_copies
FROM books
WHERE weekly_copies > 35;
