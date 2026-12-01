-- Завдання 1
SELECT title, author, publication_year, genre
FROM books;

-- Завдання 2
SELECT title, publication_year
FROM books
WHERE publication_year > 1900;

-- Завдання 3
SELECT title, author
FROM books
LIMIT 3;

-- Завдання 4
INSERT INTO books (title, author, publication_year, genre, copies_count)
VALUES ('Кайдашева сім’я', 'Іван Нечуй-Левицький', 1879, NULL, 4);

SELECT title, genre
FROM books
WHERE genre IS NULL;

SELECT title, genre
FROM books
WHERE genre IS NOT NULL;

-- Завдання 5
SELECT title, author, publication_year, copies_count
FROM books
WHERE publication_year > 1900 AND copies_count >= 5;