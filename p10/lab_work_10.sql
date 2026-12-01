.headers on
.mode column

-- Завдання 1. HAVING на COUNT
SELECT
    book_id,
    COUNT(*) AS Кількість_видач
FROM loans
GROUP BY book_id
HAVING COUNT(*) > 1
ORDER BY book_id;

-- Завдання 2. HAVING на AVG
-- Середня кількість днів, протягом яких книга була на руках.
-- Враховуються лише повернуті книги.
SELECT
    book_id,
    ROUND(AVG(julianday(return_date) - julianday(loan_date)), 2) AS Середній_термін_днів
FROM loans
WHERE return_date IS NOT NULL
GROUP BY book_id
HAVING AVG(julianday(return_date) - julianday(loan_date)) > 8
ORDER BY book_id;

-- Завдання 3. WHERE + GROUP BY + HAVING
-- Беремо видачі, оформлені починаючи з 18 вересня.
-- Залишаємо книги, які в цей період видавали щонайменше 2 рази.
SELECT
    book_id,
    COUNT(*) AS Кількість_видач
FROM loans
WHERE loan_date >= '2026-09-18'
GROUP BY book_id
HAVING COUNT(*) >= 2
ORDER BY book_id;

-- Завдання 4. Навмисна помилка: агрегат у WHERE
SELECT
    book_id,
    COUNT(*) AS Кількість_видач
FROM loans
WHERE COUNT(*) > 1
GROUP BY book_id;

-- Очікувана помилка SQLite:
-- Parse error: misuse of aggregate: COUNT()

-- Завдання 5. LEFT JOIN + GROUP BY + HAVING
-- Знаходимо читачів, які мають менше 2 видач, включно з 0.
SELECT
    readers.id,
    readers.last_name,
    readers.first_name,
    COUNT(loans.id) AS Кількість_видач
FROM readers
LEFT JOIN loans ON readers.id = loans.reader_id
GROUP BY readers.id
HAVING COUNT(loans.id) < 2
ORDER BY readers.id;