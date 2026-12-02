INSERT INTO members (first_name, last_name, email, phone_number) 
VALUES ('Bob', 'Williams', 'bwills@gmail.com', '111-111-1111');

INSERT INTO members (first_name, last_name, email, phone_number) 
VALUES ('Jerry', 'Hawkins', 'jhawkins@gmail.com', '222-222-2222');

INSERT INTO members (first_name, last_name, email, phone_number) 
VALUES ('Kaitlin', 'Mews', 'kmews@gmail.com', '333-333-3333');

INSERT INTO members (first_name, last_name, email)
VALUES ('Sally', 'Goodwins', 'sgoods@gmail.com');

INSERT INTO members (first_name, last_name)
VALUES ('Richard', 'Hane');


INSERT INTO books (title, author, publish_date, is_hardcover, price)
VALUES ('Jump Story', 'Dat Guy', '2024-02-25', true, 29.99);

INSERT INTO books (title, author, publish_date, is_hardcover, price)
VALUES ('Bald Peasant', 'Dat Gal', '2022-05-14', false, 5.99);

INSERT INTO books (title, author, publish_date, is_hardcover, price)
VALUES ('Dashing Fish', 'Dat Gal', '2022-05-17', false, 8.00);

INSERT INTO books (title, author, publish_date, is_hardcover, price)
VALUES ('Runaway Goof', 'Dat Guy', '2022-02-05', true, 2.99);

INSERT INTO books (title, author, publish_date, is_hardcover, price)
VALUES ('Awkward Club', 'New Dude ', '2024-07-28', true, 14.50);

INSERT INTO books (title, author, publish_date, is_hardcover, price)
VALUES ('Cliff Hanging', 'New Dude', '2026-01-12', false, 11.11);

INSERT INTO books (title, author, publish_date, is_hardcover, price)
VALUES ('Getting Rich', 'Rich Miss', '2026-09-04', true, 999.99);


INSERT INTO loans (member_id, book_id, start_date, due_date)
VALUES (
	(SELECT member_id FROM members WHERE first_name = 'Bob'),
	(SELECT book_id FROM books WHERE title = 'Jump Story'),
	'2026-07-23',
	'2026-07-29'
);

INSERT INTO loans (member_id, book_id, start_date, due_date, return_date)
VALUES(
	(SELECT member_id FROM members WHERE first_name = 'Kaitlin'),
	(SELECT book_id FROM books WHERE title = 'Runaway Goof'),
	'2026-09-12',
	'2026-09-16',
	'2026-09-22'
);

INSERT INTO loans (member_id, book_id, start_date, due_date, return_date)
VALUES(
	(SELECT member_id FROM members WHERE first_name = 'Jerry'),
	(SELECT book_id FROM books WHERE title = 'Getting Rich'),
	'2025-04-16',
	'2025-04-25',
	'2025-04-24'
);

INSERT INTO loans (member_id, book_id, start_date, due_date)
VALUES(
	(SELECT member_id FROM members WHERE first_name = 'Jerry'),
	(SELECT book_id FROM books WHERE title = 'Dashing Fish'),
	'2026-07-14',
	'2026-07-20'
);

INSERT INTO loans (member_id, book_id, start_date, due_date)
VALUES(
	(SELECT member_id FROM members WHERE first_name = 'Richard'),
	(SELECT book_id FROM books WHERE title = 'Getting Rich'),
	'2026-10-14',
	'2026-10-18'
);

INSERT INTO loans (member_id, book_id, start_date, due_date, return_date)
VALUES(
	(SELECT member_id FROM members WHERE first_name = 'Sally'),
	(SELECT book_id FROM books WHERE title = 'Bald Peasant'),
	'2026-09-14',
	'2026-09-20',
	'2026-09-26'
);