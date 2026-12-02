DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS members;

CREATE TABLE members (
    member_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name    TEXT NOT NULL,
    last_name    TEXT NOT NULL,
    email        TEXT UNIQUE,
    phone_number    TEXT,

	CONSTRAINT email_not_empty_string CHECK (email <> ''),
	CONSTRAINT email_has_at CHECK (email LIKE '%@%')
);

CREATE TABLE books (
    book_id        INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title        TEXT NOT NULL,
    author        TEXT NOT NULL,
    publish_date    DATE NOT NULL,
    is_hardcover    BOOLEAN NOT NULL,
    price        NUMERIC(8,2) NOT NULL,

	CONSTRAINT price_positive CHECK (price >= 0)
);

CREATE TABLE loans (
    loan_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id    INTEGER NOT NULL REFERENCES members (member_id),
    book_id        INTEGER NOT NULL REFERENCES books (book_id),
    start_date    DATE NOT NULL,
    due_date    DATE NOT NULL,
    return_date    DATE,

    CONSTRAINT start_before_due CHECK (due_date > start_date),
	CONSTRAINT start_before_return CHECK (return_date IS NULL or return_date >= start_date)
);

CREATE UNIQUE INDEX one_active_loan_per_book
ON loans (book_id)
WHERE return_date is NULL;