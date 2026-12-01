
CREATE TABLE books (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT NOT NULL,
    publication_year INTEGER,
    genre TEXT,
    copies_count INTEGER
);

INSERT INTO books (title, author, publication_year, genre, copies_count) VALUES
('Кобзар', 'Тарас Шевченко', 1840, 'Поезія', 12),
('Тіні забутих предків', 'Михайло Коцюбинський', 1911, 'Повість', 8),
('Захар Беркут', 'Іван Франко', 1883, 'Історичний роман', 6),
('Лісова пісня', 'Леся Українка', 1911, 'Драма', 10),
('Місто', 'Валерʼян Підмогильний', 1928, 'Роман', 5),
('Чорна рада', 'Пантелеймон Куліш', 1857, 'Історичний роман', 7);

.schema books
.tables
SELECT * FROM books;
