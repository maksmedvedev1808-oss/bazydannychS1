.headers on
.mode column

-- Завдання 1. printf() для числової колонки
-- Сире та відформатоване значення кількості примірників
SELECT
    title AS Назва_книги,
    copies_count AS Сире_значення,
    printf('%d прим.', copies_count) AS Форматоване_значення
FROM books;


-- Завдання 2. printf() з вирівнюванням
-- Ширина поля — 5 символів, вирівнювання праворуч
SELECT
    title AS Назва_книги,
    copies_count AS Кількість,
    printf('%5d', copies_count) AS Вирівняне_значення
FROM books;


-- Завдання 3. Зсув дати на 14 днів
-- Орієнтовна дата завершення двотижневого періоду після видачі
SELECT
    id,
    loan_date AS Дата_видачі,
    date(loan_date, '+14 days') AS Дата_через_14_днів
FROM loans;


-- Завдання 4. Групування видач за місяцем
SELECT
    strftime('%Y-%m', loan_date) AS Рік_і_місяць,
    COUNT(*) AS Кількість_видач
FROM loans
GROUP BY strftime('%Y-%m', loan_date)
ORDER BY Рік_і_місяць;


-- Завдання 5. Перевірка некоректної дати
SELECT
    strftime('%Y', 'not-a-date') AS Результат_strftime,
    date('not-a-date') AS Результат_date;