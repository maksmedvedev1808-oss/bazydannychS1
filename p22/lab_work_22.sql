-- Завдання 1. Процедура оформлення видачі книги

CREATE OR REPLACE PROCEDURE register_loan(
    p_book_id INTEGER,
    p_reader_id INTEGER
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO loans (book_id, reader_id, loan_date, return_date)
    VALUES (p_book_id, p_reader_id, CURRENT_DATE, NULL);

    UPDATE books
    SET copies_count = copies_count - 1
    WHERE id = p_book_id;
END;
$$;

-- Стан до виклику
SELECT id, title, copies_count
FROM books
WHERE id = 1;

SELECT *
FROM loans
WHERE book_id = 1
ORDER BY id DESC;

-- Виклик процедури
CALL register_loan(1, 1);

-- Стан після виклику
SELECT id, title, copies_count
FROM books
WHERE id = 1;

SELECT *
FROM loans
WHERE book_id = 1
ORDER BY id DESC;