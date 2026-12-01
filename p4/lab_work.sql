
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS readers;

CREATE TABLE readers (
    id INTEGER PRIMARY KEY,
    last_name TEXT NOT NULL,
    first_name TEXT NOT NULL,
    email TEXT NOT NULL,
    registration_date TEXT
);

CREATE TABLE loans (
    id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL,
    reader_id INTEGER,
    loan_date TEXT NOT NULL,
    return_date TEXT,
    FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE RESTRICT,
    FOREIGN KEY (reader_id) REFERENCES readers(id)
        ON DELETE SET NULL
);

INSERT INTO readers (last_name, first_name, email, registration_date) VALUES
('Шевченко', 'Олена', 'olena@gmail.com', '2026-09-01'),
('Коваль', 'Андрій', 'andriy@gmail.com', '2026-09-03'),
('Бондар', 'Марія', 'maria@gmail.com', '2026-09-05'),
('Мельник', 'Іван', 'ivan@gmail.com', '2026-09-08'),
('Ткаченко', 'Софія', 'sofia@gmail.com', '2026-09-10'),
('Петренко', 'Максим', 'maksym@gmail.com', '2026-09-12');

INSERT INTO loans (book_id, reader_id, loan_date, return_date) VALUES
(1, 1, '2026-09-15', '2026-09-25'),
(2, 2, '2026-09-16', '2026-09-26'),
(3, 3, '2026-09-17', NULL),
(4, 1, '2026-09-18', NULL),
(5, 4, '2026-09-19', '2026-09-29'),
(6, 5, '2026-09-20', NULL),
(1, 6, '2026-09-21', NULL),
(3, 2, '2026-09-22', NULL),
(4, 3, '2026-09-23', NULL),
(2, 5, '2026-09-24', NULL);
