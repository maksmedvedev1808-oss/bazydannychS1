.headers on
.mode column

-- Завдання 1. ORDER BY за однією колонкою
-- Найновіші видачі спочатку
SELECT id, book_id, reader_id, loan_date, return_date
FROM loans
ORDER BY loan_date DESC;


-- Завдання 2. ORDER BY за двома колонками
-- Спочатку неповернені книги, потім повернені.
-- Усередині кожної групи — від найновішої видачі до найстарішої.
SELECT
    id,
    book_id,
    reader_id,
    loan_date,
    return_date,
    CASE
        WHEN return_date IS NULL THEN 'Не повернено'
        ELSE 'Повернено'
    END AS Статус
FROM loans
ORDER BY
    CASE WHEN return_date IS NULL THEN 0 ELSE 1 END,
    loan_date DESC;


-- Завдання 3. Три найновіші видачі
SELECT id, book_id, reader_id, loan_date
FROM loans
ORDER BY loan_date DESC
LIMIT 3;


-- Завдання 4а. Унікальні жанри книг
SELECT DISTINCT genre
FROM books
ORDER BY genre;


-- Завдання 4б. Видачі за період
SELECT id, book_id, loan_date
FROM loans
WHERE loan_date BETWEEN '2026-09-15' AND '2026-09-20'
ORDER BY loan_date;


-- Завдання 5. LIKE з малої та великої кириличної літери
-- Пошук назв, що починаються з малої літери к
SELECT title
FROM books
WHERE title LIKE 'к%';

-- Пошук назв, що починаються з великої літери К
SELECT title
FROM books
WHERE title LIKE 'К%';

-- Порівняння кількості знайдених рядків
SELECT
    SUM(CASE WHEN title LIKE 'к%' THEN 1 ELSE 0 END) AS Мала_літера,
    SUM(CASE WHEN title LIKE 'К%' THEN 1 ELSE 0 END) AS Велика_літера
FROM books;