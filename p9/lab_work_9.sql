.headers on
.mode column

-- Завдання 1. GROUP BY за book_id

SELECT
    book_id,
    COUNT(*) AS Кількість_видач
FROM loans
GROUP BY book_id
ORDER BY book_id;


-- Завдання 2. JOIN + GROUP BY
-- Показуємо назви книг замість id

SELECT
    books.title AS Назва_книги,
    COUNT(loans.id) AS Кількість_видач
FROM books
LEFT JOIN loans ON books.id = loans.book_id
GROUP BY books.id
ORDER BY books.id;


-- Завдання 3. COUNT і AVG в одній групі

SELECT
    book_id,
    COUNT(*) AS Кількість_видач,
    ROUND(AVG(id), 2) AS Середній_ID_видачі
FROM loans
GROUP BY book_id
ORDER BY book_id;


-- Завдання 4. GROUP BY за двома колонками

SELECT
    book_id,
    reader_id,
    COUNT(*) AS Кількість_видач
FROM loans
GROUP BY book_id, reader_id
ORDER BY book_id, reader_id;


-- Кількість унікальних значень окремо

SELECT COUNT(DISTINCT book_id) AS Унікальні_книги
FROM loans;

SELECT COUNT(DISTINCT reader_id) AS Унікальні_читачі
FROM loans;


-- Завдання 5. Колонка поза GROUP BY
-- Виконати двічі та порівняти результати

SELECT
    book_id,
    return_date,
    COUNT(*) AS Кількість_видач
FROM loans
GROUP BY book_id
ORDER BY book_id;

SELECT
    book_id,
    return_date,
    COUNT(*) AS Кількість_видач
FROM loans
GROUP BY book_id
ORDER BY book_id;