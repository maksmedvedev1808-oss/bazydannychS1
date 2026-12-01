
-- Практична робота №20
-- Варіант 1 — Бібліотека

-- Завдання 1. Створення звичайного подання
CREATE VIEW active_loans AS
SELECT id, book_id, loan_date, return_date
FROM loans
WHERE return_date IS NULL;

-- Перегляд подання
SELECT * FROM active_loans;


-- Завдання 2. Додавання нового рядка в базову таблицю
-- Перевірка подання до INSERT
SELECT * FROM active_loans;

INSERT INTO loans (book_id, reader_id, loan_date, return_date)
VALUES (1, 1, '2026-12-02', NULL);

-- Перевірка після INSERT
SELECT * FROM active_loans;


-- Завдання 3. Запис безпосередньо через подання
INSERT INTO active_loans (book_id, loan_date)
VALUES (2, '2026-12-03');

-- Перевірка базової таблиці
SELECT * FROM loans
ORDER BY id DESC
LIMIT 5;


-- Завдання 4. Матеріалізоване подання
CREATE MATERIALIZED VIEW active_loans_mat AS
SELECT id, book_id, loan_date, return_date
FROM loans
WHERE return_date IS NULL;

-- Кількість рядків до нового INSERT
SELECT COUNT(*) FROM active_loans;
SELECT COUNT(*) FROM active_loans_mat;

-- Додавання нового рядка в базову таблицю
INSERT INTO loans (book_id, reader_id, loan_date, return_date)
VALUES (3, 2, '2026-12-04', NULL);

-- Звичайне подання вже бачить новий рядок,
-- матеріалізоване ще не оновлене
SELECT COUNT(*) FROM active_loans;
SELECT COUNT(*) FROM active_loans_mat;

-- Оновлення матеріалізованого подання
REFRESH MATERIALIZED VIEW active_loans_mat;

-- Перевірка після оновлення
SELECT COUNT(*) FROM active_loans_mat;


-- Завдання 5. Зміна звичайного подання
CREATE OR REPLACE VIEW active_loans AS
SELECT id, book_id, loan_date, return_date, reader_id
FROM loans
WHERE return_date IS NULL;

SELECT * FROM active_loans;


-- Завдання 6. Подання з JOIN
CREATE VIEW loans_with_readers AS
SELECT
    l.id,
    b.title AS book_title,
    r.last_name AS reader_last_name,
    l.loan_date
FROM loans l
JOIN books b ON l.book_id = b.id
JOIN readers r ON l.reader_id = r.id;

SELECT * FROM loans_with_readers;

-- Цей INSERT навмисно викличе помилку.
-- Виконати окремо!
INSERT INTO loans_with_readers (book_title, reader_last_name, loan_date)
VALUES ('Тестова книга', 'Тестовий читач', '2026-12-05');


-- Додавання WITH CHECK OPTION
CREATE OR REPLACE VIEW active_loans AS
SELECT id, book_id, loan_date, return_date, reader_id
FROM loans
WHERE return_date IS NULL
WITH CHECK OPTION;

-- INSERT, який відповідає умові WHERE
INSERT INTO active_loans (book_id, loan_date, reader_id)
VALUES (4, '2026-12-06', 3);

-- INSERT, який не відповідає умові WHERE.
-- Виконати окремо: очікується помилка.
INSERT INTO active_loans (book_id, loan_date, return_date, reader_id)
VALUES (5, '2026-12-07', '2026-12-10', 4);

-- Перевірка результату
SELECT * FROM active_loans;
SELECT * FROM loans
ORDER BY id DESC
LIMIT 10;
