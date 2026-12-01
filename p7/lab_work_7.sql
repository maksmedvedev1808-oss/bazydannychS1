-- Налаштування відображення результатів
.headers on
.mode column

-- Завдання 1. INNER JOIN: книги та видачі

SELECT
    books.title AS Назва_книги,
    loans.loan_date AS Дата_видачі,
    loans.return_date AS Дата_повернення
FROM loans
INNER JOIN books ON loans.book_id = books.id
ORDER BY loans.loan_date;


-- Завдання 2. INNER JOIN усіх трьох таблиць

SELECT
    books.title AS Назва_книги,
    readers.last_name AS Прізвище_читача,
    loans.loan_date AS Дата_видачі
FROM loans
INNER JOIN books ON loans.book_id = books.id
INNER JOIN readers ON loans.reader_id = readers.id
ORDER BY loans.loan_date;


-- Завдання 3. Якщо немає книги без видач, додаємо нову

INSERT INTO books (title, author, publication_year, copies_count)
SELECT 'Нова книга', 'Тестовий автор', 2026, 3
WHERE NOT EXISTS (
    SELECT 1
    FROM books
    LEFT JOIN loans ON books.id = loans.book_id
    WHERE loans.id IS NULL
);

-- LEFT JOIN: книги, які ще ніхто не брав

SELECT
    books.title AS Назва_книги,
    books.author AS Автор
FROM books
LEFT JOIN loans ON books.id = loans.book_id
WHERE loans.id IS NULL;


-- Завдання 4. CROSS JOIN

SELECT COUNT(*) AS Кількість_книг FROM books;

SELECT COUNT(*) AS Кількість_читачів FROM readers;

SELECT COUNT(*) AS Добуток_рядків
FROM books, readers;