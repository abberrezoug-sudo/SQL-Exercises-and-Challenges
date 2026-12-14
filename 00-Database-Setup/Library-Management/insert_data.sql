USE library_management;

INSERT INTO members (full_name,email,joined_on,membership_status) VALUES
('Priya Shah','priya@library.example','2022-03-14','active'),
('Jack Evans','jack@library.example','2021-09-02','active'),
('Fatima Noor','fatima@library.example','2023-01-18','active'),
('Lucas Green','lucas@library.example','2020-05-11','expired'),
('Emma White','emma@library.example','2024-02-20','active'),
('Amir Khan','amir@library.example','2024-06-12','suspended'),
('Ruby Scott','ruby@library.example','2022-10-09','active');

INSERT INTO authors (author_name) VALUES
('N. K. Jemisin'),('Ursula K. Le Guin'),('Andy Weir'),('Octavia E. Butler'),
('M. Mitchell Waldrop'),('R. L. Stevenson'),('A. Writer');

INSERT INTO books (isbn,title,published_year,category,copies_available) VALUES
('9780316229296','The Fifth Season',2015,'Fantasy',3),
('9780441478125','The Left Hand of Darkness',1969,'Science Fiction',2),
('9780553418026','The Martian',2014,'Science Fiction',4),
('9780807083697','Kindred',1979,'Fiction',1),
('9780143117002','Complexity',1992,'Science',2),
('9780140430043','Treasure Island',1883,'Adventure',5),
('9780060512804','Parable of the Sower',1993,'Fiction',2),
('9780441013593','A Wizard of Earthsea',1968,'Fantasy',3),
('9781000000001','SQL Query Cookbook',2022,'Technology',4);

INSERT INTO book_authors (book_id,author_id) VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,4),(8,2),(9,7);

INSERT INTO loans (member_id,book_id,borrowed_on,due_on,returned_on) VALUES
(1,1,'2024-01-03','2024-01-17','2024-01-15'),
(2,3,'2024-01-12','2024-01-26','2024-02-02'),
(1,2,'2024-02-01','2024-02-15','2024-02-12'),
(3,4,'2024-02-10','2024-02-24',NULL),
(4,6,'2024-03-01','2024-03-15','2024-03-12'),
(5,5,'2024-03-18','2024-04-01',NULL),
(2,1,'2024-04-02','2024-04-16','2024-04-14'),
(7,8,'2024-04-10','2024-04-24',NULL),
(3,7,'2024-05-01','2024-05-15','2024-05-20'),
(5,3,'2024-06-12','2024-06-26',NULL);
