CREATE TABLE authors (
	id SERIAL PRIMARY KEY,
	first_name VARCHAR(50),
	last_name VARCHAR(50)
);

CREATE TABLE categories (
	id SERIAL PRIMARY KEY,
	name VARCHAR(50)
);

CREATE TABLE books (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100),
	author_id INT REFERENCES authors(id),
	category_id INT REFERENCES categories(id),
	price NUMERIC(10,2),
	cover_url TEXT not null
);

--- AUTHORS (26 ta author)
-- ================================================
INSERT INTO authors (id, first_name, last_name) VALUES
(1,  'Fyodor',     'Dostoevsky'),
(2,  'Leo',        'Tolstoy'),
(3,  'George',     'Orwell'),
(4,  'J.K.',       'Rowling'),
(5,  'J.R.R.',     'Tolkien'),
(6,  'Ernest',     'Hemingway'),
(7,  'F. Scott',   'Fitzgerald'),
(8,  'Harper',     'Lee'),
(9,  'Gabriel',    'Garcia Marquez'),
(10, 'Albert',     'Camus'),
(11, 'Mark',       'Twain'),
(12, 'Jane',       'Austen'),
(13, 'Charles',    'Dickens'),
(14, 'Victor',     'Hugo'),
(15, 'Franz',      'Kafka'),
(16, 'Oscar',      'Wilde'),
(17, 'Aldous',     'Huxley'),
(18, 'John',       'Steinbeck'),
(19, 'William',    'Golding'),
(20, 'Dan',        'Brown'),
(21, 'Stephen',    'King'),
(22, 'Agatha',     'Christie'),
(23, 'Arthur',     'Conan Doyle'),
(24, 'Antoine',    'de Saint-Exupery'),
(25, 'Paulo',      'Coelho'),
(26, 'Kristin',    'Hannah');
 
SELECT setval('authors_id_seq', 26);
 
-- ================================================
-- CATEGORIES (10 ta)
-- ================================================
INSERT INTO categories (id, name) VALUES
(1,  'Classic Fiction'),
(2,  'Fantasy'),
(3,  'Science Fiction'),
(4,  'Mystery & Thriller'),
(5,  'Romance'),
(6,  'Historical Fiction'),
(7,  'Self-Help'),
(8,  'Biography & Memoir'),
(9,  'Horror'),
(10, 'Adventure');
 
SELECT setval('categories_id_seq', 10);
 
-- ================================================
-- BOOKS (50 ta, cover_url = Open Library ISBN covers)
-- ================================================
INSERT INTO books (id, name, author_id, category_id, price, cover_url) VALUES
 

(1,  'Crime and Punishment',         1,  1,  12.99, 'https://covers.openlibrary.org/b/isbn/9780486415871-L.jpg'),
(2,  'The Brothers Karamazov',       1,  1,  14.99, 'https://covers.openlibrary.org/b/isbn/9780374528379-L.jpg'),
(3,  'The Idiot',                    1,  1,  11.99, 'https://covers.openlibrary.org/b/isbn/9780140447927-L.jpg'),
(4,  'War and Peace',                2,  6,  16.99, 'https://covers.openlibrary.org/b/isbn/9780199232765-L.jpg'),
(5,  'Anna Karenina',                2,  5,  13.99, 'https://covers.openlibrary.org/b/isbn/9780143035008-L.jpg'),
(6,  '1984',                         3,  3,  10.99, 'https://covers.openlibrary.org/b/isbn/9780451524935-L.jpg'),
(7,  'Animal Farm',                  3,  3,   8.99, 'https://covers.openlibrary.org/b/isbn/9780451526342-L.jpg'),
(8,  'Harry Potter and the Sorcerer''s Stone',  4,  2,  12.99, 'https://covers.openlibrary.org/b/isbn/9780439708180-L.jpg'),
(9,  'Harry Potter and the Chamber of Secrets', 4,  2,  12.99, 'https://covers.openlibrary.org/b/isbn/9780439064873-L.jpg'),
(10, 'Harry Potter and the Prisoner of Azkaban',4, 2,  13.99, 'https://covers.openlibrary.org/b/isbn/9780439136365-L.jpg'),
(11, 'The Hobbit',                   5,  2,  11.99, 'https://covers.openlibrary.org/b/isbn/9780547928227-L.jpg'),
(12, 'The Fellowship of the Ring',   5,  2,  13.99, 'https://covers.openlibrary.org/b/isbn/9780618346257-L.jpg'),
(13, 'The Two Towers',               5,  2,  13.99, 'https://covers.openlibrary.org/b/isbn/9780618346264-L.jpg'),
(14, 'The Old Man and the Sea',      6,  1,   9.99, 'https://covers.openlibrary.org/b/isbn/9780684801223-L.jpg'),
(15, 'A Farewell to Arms',           6,  6,  11.99, 'https://covers.openlibrary.org/b/isbn/9780684801469-L.jpg'),
(16, 'The Great Gatsby',             7,  1,  10.99, 'https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg'),
(17, 'To Kill a Mockingbird',        8,  1,  11.99, 'https://covers.openlibrary.org/b/isbn/9780061935466-L.jpg'),
(18, 'One Hundred Years of Solitude',9,  1,  13.99, 'https://covers.openlibrary.org/b/isbn/9780060883287-L.jpg'),
(19, 'Love in the Time of Cholera',  9,  5,  12.99, 'https://covers.openlibrary.org/b/isbn/9780307389732-L.jpg'),
(20, 'The Stranger',                10,  1,   9.99, 'https://covers.openlibrary.org/b/isbn/9780679720201-L.jpg'),
(21, 'The Plague',                  10,  1,  11.99, 'https://covers.openlibrary.org/b/isbn/9780679720218-L.jpg'),
(22, 'The Adventures of Tom Sawyer',11, 10,   8.99, 'https://covers.openlibrary.org/b/isbn/9780486400778-L.jpg'),
(23, 'Adventures of Huckleberry Finn',11,10,  9.99, 'https://covers.openlibrary.org/b/isbn/9780486280615-L.jpg'),
(24, 'Pride and Prejudice',         12,  5,   9.99, 'https://covers.openlibrary.org/b/isbn/9780141439518-L.jpg'),
(25, 'Sense and Sensibility',       12,  5,  10.99, 'https://covers.openlibrary.org/b/isbn/9780141439662-L.jpg'),
(26, 'Oliver Twist',                13,  1,  10.99, 'https://covers.openlibrary.org/b/isbn/9780486424538-L.jpg'),
(27, 'Great Expectations',          13,  1,  11.99, 'https://covers.openlibrary.org/b/isbn/9780141439563-L.jpg'),
(28, 'Les Misérables',              14,  6,  15.99, 'https://covers.openlibrary.org/b/isbn/9780451419439-L.jpg'),
(29, 'The Hunchback of Notre-Dame', 14,  6,  12.99, 'https://covers.openlibrary.org/b/isbn/9780140443530-L.jpg'),
(30, 'The Metamorphosis',           15,  1,   7.99, 'https://covers.openlibrary.org/b/isbn/9780553213690-L.jpg'),
(31, 'The Trial',                   15,  1,  10.99, 'https://covers.openlibrary.org/b/isbn/9780805209990-L.jpg'), 
(32, 'The Picture of Dorian Gray',  16,  1,   9.99, 'https://covers.openlibrary.org/b/isbn/9780141439570-L.jpg'),
(33, 'Brave New World',             17,  3,  11.99, 'https://covers.openlibrary.org/b/isbn/9780060850524-L.jpg'),
(34, 'Of Mice and Men',             18,  1,   9.99, 'https://covers.openlibrary.org/b/isbn/9780140177398-L.jpg'),
(35, 'The Grapes of Wrath',         18,  6,  13.99, 'https://covers.openlibrary.org/b/isbn/9780143039433-L.jpg'),
(36, 'Lord of the Flies',           19,  1,  10.99, 'https://covers.openlibrary.org/b/isbn/9780399501487-L.jpg'),
(37, 'The Da Vinci Code',           20,  4,  12.99, 'https://covers.openlibrary.org/b/isbn/9780307474278-L.jpg'),
(38, 'Angels and Demons',           20,  4,  11.99, 'https://covers.openlibrary.org/b/isbn/9781416524793-L.jpg'),
(39, 'Inferno',                     20,  4,  12.99, 'https://covers.openlibrary.org/b/isbn/9780804172950-L.jpg'),
(40, 'The Shining',                 21,  9,  13.99, 'https://covers.openlibrary.org/b/isbn/9780307743657-L.jpg'),
(41, 'It',                          21,  9,  16.99, 'https://covers.openlibrary.org/b/isbn/9781501156700-L.jpg'),
(42, 'Murder on the Orient Express',22,  4,  10.99, 'https://covers.openlibrary.org/b/isbn/9780062073501-L.jpg'),
(43, 'And Then There Were None',    22,  4,  10.99, 'https://covers.openlibrary.org/b/isbn/9780062073488-L.jpg'),
(44, 'Death on the Nile',           22,  4,  11.99, 'https://covers.openlibrary.org/b/isbn/9780062073556-L.jpg'),
(45, 'The Hound of the Baskervilles',23, 4,  10.99, 'https://covers.openlibrary.org/b/isbn/9780140437867-L.jpg'),
(46, 'A Study in Scarlet',          23,  4,   9.99, 'https://covers.openlibrary.org/b/isbn/9780140439083-L.jpg'),
(47, 'The Little Prince',           24, 10,   8.99, 'https://covers.openlibrary.org/b/isbn/9780156012195-L.jpg'),
(48, 'The Alchemist',               25, 10,  11.99, 'https://covers.openlibrary.org/b/isbn/9780062315007-L.jpg'),
(49, 'Eleven Minutes',              25,  5,  11.99, 'https://covers.openlibrary.org/b/isbn/9780060589288-L.jpg'),
(50, 'The Nightingale',             26,  6,  13.99, 'https://covers.openlibrary.org/b/isbn/9780312577223-L.jpg');
 
SELECT setval('books_id_seq', 50);
 
-- ================================================
-- TEKSHIRISH
-- ================================================
SELECT b.id, b.name, a.first_name || ' ' || a.last_name AS author, c.name AS category, b.price
FROM books b
JOIN authors a ON b.author_id = a.id
JOIN categories c ON b.category_id = c.id
ORDER BY b.id;
 