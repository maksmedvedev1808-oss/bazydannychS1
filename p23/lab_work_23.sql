CREATE OR REPLACE PROCEDURE issue_book(
    p_book_id INTEGER,
    p_reader_id INTEGER
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_copies INTEGER;
BEGIN
    IF p_book_id IS NULL OR p_book_id <= 0 THEN
        RAISE EXCEPTION 'Некоректний ID книги: %', p_book_id;
    END IF;

    SELECT copies_count INTO v_copies
    FROM books
    WHERE id = p_book_id
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Книгу з ID % не знайдено', p_book_id;
    END IF;

    IF v_copies IS NULL OR v_copies <= 0 THEN
        RAISE EXCEPTION 'Немає примірників книги ID %', p_book_id;
    END IF;

    INSERT INTO loans (book_id, reader_id, loan_date, return_date)
    VALUES (p_book_id, p_reader_id, CURRENT_DATE, NULL);

    UPDATE books
    SET copies_count = copies_count - 1
    WHERE id = p_book_id;

    RAISE NOTICE 'Книгу ID % видано читачу ID %. Залишок: %',
        p_book_id, p_reader_id, v_copies - 1;
END;
$$;