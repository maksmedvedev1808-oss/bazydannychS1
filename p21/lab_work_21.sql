
-- Практична робота №21
-- Варіант 1 — Бібліотека

-- Завдання 1. Функція обчислення
CREATE OR REPLACE FUNCTION calculate_weekly_copies(p_copies INTEGER)
RETURNS INTEGER AS $$
BEGIN
    RETURN p_copies * 7;
END;
$$ LANGUAGE plpgsql;

-- Виклик функції
SELECT
    title,
    copies_count,
    calculate_weekly_copies(copies_count) AS weekly_copies
FROM books;
