-- All active loans from a given member's email
SELECT loans.*
FROM loans
JOIN members ON loans.member_id = members.member_id
WHERE (members.email = 'bwill@gmail.com' 
    AND loans.return_date IS NULL);

-- All overdue loans
SELECT *
FROM loans
WHERE (due_date < current_date 
    AND return_date IS NULL);

-- Count of a given member's active loans
SELECT COUNT(*)
FROM loans
WHERE (member_id = 1 
    AND return_date IS NULL);

-- All books that are currently available
SELECT *
FROM books
WHERE NOT EXISTS (
    SELECT book_id
    FROM loans
    WHERE (loans.book_id = books.book_id
      AND loans.return_date IS NULL)
);

-- Joins loans, books, and members while ordering loans by start_date
SELECT loan_id, l.member_id, first_name, last_name, title, start_date,
due_date, return_date
FROM loans l
JOIN members m ON m.member_id = l.member_id
JOIN books b ON b.book_id = l.book_id
ORDER BY start_date;