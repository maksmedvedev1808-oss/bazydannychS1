.headers on
.mode column
PRAGMA foreign_keys = ON;

-- Завдання 1. Створення таблиці бронювань
CREATE TABLE reservations (
    id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL REFERENCES books(id) ON DELETE RESTRICT,
    reader_id INTEGER NOT NULL REFERENCES readers(id) ON DELETE CASCADE,
    reservation_date TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'очікує'
        CHECK (status IN ('очікує', 'виконано', 'скасовано')),
    queue_position INTEGER NOT NULL CHECK (queue_position > 0),
    UNIQUE (book_id, reader_id)
);

-- Додавання 8 бронювань
INSERT INTO reservations
    (book_id, reader_id, reservation_date, status, queue_position)
VALUES
    (1, 1, '2026-10-01', 'очікує', 1),
    (1, 2, '2026-10-02', 'очікує', 2),
    (1, 3, '2026-10-03', 'скасовано', 3),
    (2, 1, '2026-10-04', 'очікує', 1),
    (2, 4, '2026-10-05', 'виконано', 2),
    (3, 2, '2026-10-06', 'очікує', 1),
    (4, 3, '2026-10-07', 'скасовано', 1),
    (5, 4, '2026-10-08', 'очікує', 1);

-- Перевірка доданих бронювань
SELECT * FROM reservations ORDER BY id;


-- Завдання 2. JOIN + GROUP BY
-- Кількість бронювань кожної книги
SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS Кількість_бронювань
FROM books
JOIN reservations ON books.id = reservations.book_id
JOIN readers ON readers.id = reservations.reader_id
GROUP BY books.id
ORDER BY books.id;


-- Завдання 3. Додавання HAVING
-- Книги, які забронювали більше одного разу
SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS Кількість_бронювань
FROM books
JOIN reservations ON books.id = reservations.book_id
JOIN readers ON readers.id = reservations.reader_id
GROUP BY books.id
HAVING COUNT(reservations.id) > 1
ORDER BY books.id;


-- Завдання 4. WHERE + JOIN + GROUP BY + HAVING
-- Книги, які мають щонайменше 2 активні бронювання
SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS Активні_бронювання
FROM books
JOIN reservations ON books.id = reservations.book_id
JOIN readers ON readers.id = reservations.reader_id
WHERE reservations.status = 'очікує'
GROUP BY books.id
HAVING COUNT(reservations.id) >= 2
ORDER BY books.id;


-- Завдання 5а. Додавання книги з такою самою назвою
INSERT INTO books
    (title, author, publication_year, genre, copies_count)
VALUES
    ('Кобзар', 'Тарас Шевченко', 1840, 'Поезія', 12);

-- Бронювання для нової книги
INSERT INTO reservations
    (book_id, reader_id, reservation_date, status, queue_position)
VALUES
    ((SELECT MAX(id) FROM books), 5, '2026-11-01', 'очікує', 1);

-- Групування за ID книги
SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS Кількість_бронювань
FROM books
JOIN reservations ON books.id = reservations.book_id
GROUP BY books.id
HAVING COUNT(reservations.id) > 1
ORDER BY books.id;

-- Групування за назвою книги
SELECT
    books.title,
    COUNT(reservations.id) AS Кількість_бронювань
FROM books
JOIN reservations ON books.id = reservations.book_id
GROUP BY books.title
HAVING COUNT(reservations.id) > 1
ORDER BY books.title;


-- Завдання 5б. LEFT JOIN замість JOIN
SELECT
    books.id,
    books.title,
    COUNT(reservations.id) AS Активні_бронювання
FROM books
LEFT JOIN reservations ON books.id = reservations.book_id
LEFT JOIN readers ON readers.id = reservations.reader_id
WHERE reservations.status = 'очікує'
GROUP BY books.id
HAVING COUNT(reservations.id) >= 2
ORDER BY books.id;