
.headers on
.mode column

-- Завдання 1. Кількість рядків до імпорту
SELECT COUNT(*) AS Кількість_до_імпорту
FROM books;


-- Завдання 2. Створення проміжної таблиці
CREATE TABLE books_staging (
    title TEXT,
    author TEXT,
    publication_year INTEGER,
    genre TEXT,
    copies_count INTEGER
);

-- Імпорт CSV у проміжну таблицю
.mode csv
.import --skip 1 v1_new_rows.csv books_staging

.mode column

-- Перевірка проміжної таблиці
SELECT * FROM books_staging;


-- Завдання 3. Перенесення даних у books
INSERT INTO books (
    title,
    author,
    publication_year,
    genre,
    copies_count
)
SELECT
    title,
    author,
    publication_year,
    genre,
    copies_count
FROM books_staging;

DROP TABLE books_staging;

-- Кількість рядків після імпорту
SELECT COUNT(*) AS Кількість_після_імпорту
FROM books;


-- Завдання 4. Перевірка нових записів
SELECT id, title, author, publication_year, genre, copies_count
FROM books
ORDER BY id DESC
LIMIT 8;


-- Завдання 5. Прямий імпорт у таблицю books
-- Виконується на окремій тестовій копії бази!
.open lab_work_16_test.db

.mode csv
.import --skip 1 v1_new_rows.csv books

.mode column

-- Перевірка кількості рядків у тестовій базі
SELECT COUNT(*) AS Кількість_після_помилки
FROM books;
