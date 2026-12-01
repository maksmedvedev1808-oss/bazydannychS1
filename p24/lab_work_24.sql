CREATE TABLE books_log (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    book_id INTEGER,
    action TEXT,
    old_copies_count INTEGER,
    new_copies_count INTEGER,
    logged_at TIMESTAMP DEFAULT now()
);