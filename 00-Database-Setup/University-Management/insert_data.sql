USE university_management;

INSERT INTO departments (department_name, building) VALUES
('Computer Science', 'Tech Hall'), ('Mathematics', 'Newton Hall'),
('Biology', 'Life Sciences'), ('History', 'Founders Hall'),
('Physics', 'Einstein Hall');

INSERT INTO students (first_name, last_name, email, enrollment_date, department_id) VALUES
('Ava','Patel','ava.patel@example.edu','2022-09-01',1),
('Noah','Kim','noah.kim@example.edu','2023-09-01',1),
('Mia','Garcia','mia.garcia@example.edu','2021-09-01',2),
('Liam','Brown','liam.brown@example.edu','2022-09-01',3),
('Zoe','Chen','zoe.chen@example.edu','2023-09-01',2),
('Ethan','Wilson','ethan.wilson@example.edu','2020-09-01',4),
('Ivy','Singh','ivy.singh@example.edu','2022-09-01',1),
('Leo','Martin','leo.martin@example.edu','2024-09-01',NULL),
('Sara','Ahmed','sara.ahmed@example.edu','2021-09-01',3),
('Owen','Davis','owen.davis@example.edu','2023-09-01',4),
('Nina','Lopez','nina.lopez@example.edu','2022-09-01',2),
('Kai','Turner','kai.turner@example.edu','2024-09-01',1),
('Ava','Patel','ava.patel2@example.edu','2024-09-01',1);

INSERT INTO instructors (first_name, last_name, email, salary, department_id) VALUES
('Grace','Hopper','grace.hopper@example.edu',98000,1),
('Alan','Turing','alan.turing@example.edu',105000,1),
('Katherine','Johnson','katherine.j@example.edu',92000,2),
('Rosalind','Franklin','rosalind.f@example.edu',88000,3),
('Howard','Zinn','howard.zinn@example.edu',84000,4);

INSERT INTO courses (course_code, course_name, credits, department_id, instructor_id) VALUES
('CS101','Introduction to Programming',4,1,1),
('CS220','Database Systems',4,1,2),
('CS310','Algorithms',3,1,1),
('MATH120','Statistics',3,2,3),
('MATH240','Linear Algebra',3,2,3),
('BIO110','Cell Biology',4,3,4),
('HIST205','Modern History',3,4,5),
('CS405','Data Mining',3,1,NULL);

INSERT INTO enrollments (student_id, course_id, semester, grade, enrolled_on) VALUES
(1,1,'Fall 2024',91,'2024-08-20'),(1,2,'Fall 2024',87,'2024-08-20'),
(1,4,'Spring 2025',94,'2025-01-15'),(2,1,'Fall 2024',76,'2024-08-20'),
(2,2,'Fall 2024',82,'2024-08-20'),(2,3,'Spring 2025',79,'2025-01-15'),
(3,4,'Fall 2024',88,'2024-08-20'),(3,5,'Spring 2025',92,'2025-01-15'),
(4,6,'Fall 2024',85,'2024-08-20'),(4,4,'Spring 2025',73,'2025-01-15'),
(5,4,'Fall 2024',97,'2024-08-20'),(5,1,'Spring 2025',89,'2025-01-15'),
(6,7,'Fall 2024',68,'2024-08-20'),(7,1,'Fall 2024',95,'2024-08-20'),
(7,2,'Spring 2025',90,'2025-01-15'),(9,6,'Fall 2024',91,'2024-08-20'),
(10,7,'Spring 2025',81,'2025-01-15'),(11,5,'Fall 2024',86,'2024-08-20');
