.headers on
.mode column

-- Завдання 1. COUNT(*) проти COUNT(return_date)

SELECT
    COUNT(*) AS Усього_видач,
    COUNT(return_date) AS Видачі_з_датою_повернення
FROM loans;

-- Кількість видач без дати повернення

SELECT COUNT(*) - COUNT(return_date) AS Без_дати_повернення
FROM loans;


-- Завдання 2. SUM і AVG для кількості примірників книг

SELECT
    SUM(copies_count) AS Загальна_кількість_примірників,
    AVG(copies_count) AS Середня_кількість_примірників
FROM books;


-- Завдання 3. MIN і MAX для текстової дати

SELECT
    MIN(loan_date) AS Найраніша_дата_видачі,
    MAX(loan_date) AS Найпізніша_дата_видачі
FROM loans;


-- Завдання 4. Кілька агрегатних функцій для loans

SELECT
    COUNT(*) AS Усього_видач,
    COUNT(return_date) AS Повернені_книги,
    MIN(loan_date) AS Перша_дата,
    MAX(loan_date) AS Остання_дата
FROM loans;


-- Завдання 5. Агрегатні функції з WHERE
-- Враховуємо видачі книг, у яких є не менше 8 примірників

SELECT
    COUNT(loans.id) AS Кількість_видач,
    COUNT(loans.return_date) AS Повернені_книги
FROM loans
INNER JOIN books ON loans.book_id = books.id
WHERE books.copies_count >= 8;


-- Контрольне питання: SUM, якщо всі значення NULL

WITH test_values(value) AS (
    VALUES (NULL), (NULL), (NULL)
)
SELECT SUM(value) AS Сума_значень
FROM test_values;