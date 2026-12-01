
.headers on
.mode column

-- Завдання 1. План до створення індексу
EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE book_id = 1;


-- Завдання 2. Індекс на зовнішньому ключі
CREATE INDEX idx_loans_book_id
ON loans(book_id);

EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE book_id = 1;


-- Завдання 3. Композитний індекс
-- План до створення композитного індексу
EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE book_id = 1 AND reader_id = 1;

-- Створення композитного індексу
CREATE INDEX idx_loans_book_reader
ON loans(book_id, reader_id);

-- План після створення композитного індексу
EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE book_id = 1 AND reader_id = 1;


-- Завдання 4. Індекс для сортування за датою
-- План до створення індексу
EXPLAIN QUERY PLAN
SELECT loan_date
FROM loans
ORDER BY loan_date;

-- Створення індексу
CREATE INDEX idx_loans_loan_date
ON loans(loan_date);

-- План після створення індексу
EXPLAIN QUERY PLAN
SELECT loan_date
FROM loans
ORDER BY loan_date;


-- Завдання 5. Видалення індексу
DROP INDEX idx_loans_book_id;

-- Повторна перевірка плану
EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE book_id = 1;

-- Перевірка наявних індексів
SELECT name
FROM sqlite_master
WHERE type = 'index'
  AND name NOT LIKE 'sqlite_autoindex%'
ORDER BY name;

-- Перевірка, що видалений індекс відсутній
SELECT name
FROM sqlite_master
WHERE type = 'index'
  AND name = 'idx_loans_book_id';
