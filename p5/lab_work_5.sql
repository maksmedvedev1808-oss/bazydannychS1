PRAGMA foreign_keys = OFF;

-- Завдання 1. NOT NULL для readers.registration_date

CREATE TABLE readers_new (
    id INTEGER PRIMARY KEY,
    last_name TEXT NOT NULL,
    first_name TEXT NOT NULL,
    email TEXT NOT NULL,
    registration_date TEXT NOT NULL
);

INSERT INTO readers_new
SELECT id, last_name, first_name, email, registration_date
FROM readers;

DROP TABLE readers;
ALTER TABLE readers_new RENAME TO readers;


-- Завдання 2. UNIQUE для readers.email

CREATE TABLE readers_new (
    id INTEGER PRIMARY KEY,
    last_name TEXT NOT NULL,
    first_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    registration_date TEXT NOT NULL
);

INSERT INTO readers_new
SELECT id, last_name, first_name, email, registration_date
FROM readers;

DROP TABLE readers;
ALTER TABLE readers_new RENAME TO readers;


-- Завдання 3. CHECK для books.copies_count

CREATE TABLE books_new (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT NOT NULL,
    publication_year INTEGER,
    genre TEXT,
    copies_count INTEGER CHECK (copies_count >= 0)
);

INSERT INTO books_new
SELECT id, title, author, publication_year, genre, copies_count
FROM books;

DROP TABLE books;
ALTER TABLE books_new RENAME TO books;


-- Завдання 4. DEFAULT для books.genre

CREATE TABLE books_new (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT NOT NULL,
    publication_year INTEGER,
    genre TEXT DEFAULT 'Не визначено',
    copies_count INTEGER CHECK (copies_count >= 0)
);

INSERT INTO books_new
SELECT id, title, author, publication_year, genre, copies_count
FROM books;

DROP TABLE books;
ALTER TABLE books_new RENAME TO books;

PRAGMA foreign_keys = ON;


-- Перевірка збереження кількості записів

SELECT COUNT(*) AS readers_count FROM readers;
SELECT COUNT(*) AS books_count FROM books;

-- Перевірка NOT NULL: очікується помилка

INSERT INTO readers (last_name, first_name, email)
VALUES ('Тест', 'Користувач', 'test_not_null@gmail.com');

-- Перевірка UNIQUE: очікується помилка

INSERT INTO readers (last_name, first_name, email, registration_date)
VALUES ('Тест', 'Користувач', 'olena@gmail.com', '2026-10-01');

-- Перевірка CHECK: очікується помилка

INSERT INTO books (title, author, copies_count)
VALUES ('Тестова книга', 'Тестовий автор', -1);

-- Перевірка CHECK: правильне значення, помилки бути не повинно

INSERT INTO books (title, author, copies_count)
VALUES ('Тестова книга', 'Тестовий автор', 3);

DELETE FROM books
WHERE title = 'Тестова книга' AND author = 'Тестовий автор';

-- Перевірка DEFAULT

INSERT INTO books (title, author, publication_year, copies_count)
VALUES ('Книга для перевірки', 'Тестовий автор', 2026, 2);

SELECT title, genre
FROM books
WHERE title = 'Книга для перевірки';

DELETE FROM books
WHERE title = 'Книга для перевірки';

-- Завдання 5. Перевірка NOT NULL через UPDATE

UPDATE readers
SET registration_date = NULL
WHERE id = 1;

-- Перевірка зовнішніх ключів

PRAGMA foreign_key_check;