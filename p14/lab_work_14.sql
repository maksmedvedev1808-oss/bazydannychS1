
.headers on
.mode column

-- Завдання 1. Атомарна пара INSERT + UPDATE
BEGIN;

INSERT INTO loans (book_id, reader_id, loan_date, return_date)
VALUES (1, 1, '2026-10-11', NULL);

UPDATE books
SET copies_count = copies_count - 1
WHERE id = 1 AND copies_count > 0;

COMMIT;

SELECT * FROM loans
WHERE book_id = 1 AND loan_date = '2026-10-11';

SELECT id, title, copies_count
FROM books
WHERE id = 1;


-- Завдання 2. Свідомий ROLLBACK
BEGIN;

UPDATE books
SET copies_count = copies_count - 1
WHERE id = 2;

ROLLBACK;

SELECT id, title, copies_count
FROM books
WHERE id = 2;


-- Завдання 3. Проміжний стан усередині транзакції
BEGIN;

INSERT INTO loans (book_id, reader_id, loan_date, return_date)
VALUES (3, 2, '2026-10-12', NULL);

SELECT *
FROM loans
WHERE book_id = 3 AND loan_date = '2026-10-12';

ROLLBACK;


-- Завдання 4. Помилка всередині транзакції та ROLLBACK
BEGIN;

INSERT INTO loans (book_id, reader_id, loan_date, return_date)
VALUES (4, 3, '2026-10-13', NULL);

INSERT INTO readers (last_name, first_name, email, registration_date)
VALUES ('Тестовий', 'Користувач', 'olena@gmail.com', '2026-10-13');

SELECT *
FROM loans
WHERE book_id = 4 AND loan_date = '2026-10-13';

ROLLBACK;

SELECT *
FROM loans
WHERE book_id = 4 AND loan_date = '2026-10-13';


-- Завдання 5. Помилка всередині транзакції та COMMIT
BEGIN;

INSERT INTO loans (book_id, reader_id, loan_date, return_date)
VALUES (5, 4, '2026-10-14', NULL);

INSERT INTO readers (last_name, first_name, email, registration_date)
VALUES ('Тестовий', 'Користувач', 'olena@gmail.com', '2026-10-14');

SELECT *
FROM loans
WHERE book_id = 5 AND loan_date = '2026-10-14';

COMMIT;

SELECT *
FROM loans
WHERE book_id = 5 AND loan_date = '2026-10-14';

SELECT *
FROM readers
WHERE email = 'olena@gmail.com';
