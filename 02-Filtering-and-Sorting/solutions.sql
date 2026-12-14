USE university_management;

-- 015 Match the department key.
SELECT * FROM students WHERE department_id = 1 ORDER BY student_id;
-- 016 Keep dates on or after the boundary.
SELECT student_id, first_name, enrollment_date FROM students
WHERE enrollment_date >= '2023-01-01' ORDER BY enrollment_date DESC;
-- 017 BETWEEN includes 80 and 90.
SELECT student_id, course_id, grade FROM enrollments WHERE grade BETWEEN 80 AND 90;
-- 018 Minimum credit count.
SELECT course_code, course_name, credits FROM courses WHERE credits >= 4;
-- 019 Match any listed department.
SELECT student_id, first_name, department_id FROM students
WHERE department_id IN (1, 2, 4) ORDER BY student_id;
-- 020 Prefix wildcard.
SELECT first_name, last_name FROM students WHERE first_name LIKE 'A%';
-- 021 Match email addresses ending in .edu.
SELECT student_id, email FROM students WHERE email LIKE '%.edu';
-- 022 NULL needs the IS predicate.
SELECT student_id, first_name, last_name FROM students WHERE department_id IS NULL;
-- 023 Exclude courses without an instructor.
SELECT course_code, course_name FROM courses WHERE instructor_id IS NOT NULL;
-- 024 Sort grades descending; student ID breaks ties.
SELECT grade, student_id, course_id FROM enrollments ORDER BY grade DESC, student_id;
-- 025 Deterministic limit.
SELECT student_id, first_name FROM students ORDER BY student_id LIMIT 4;
-- 026 Skip the first three course IDs.
SELECT course_id, course_code FROM courses ORDER BY course_id LIMIT 3 OFFSET 3;
-- 027 Conjunctive predicates.
SELECT student_id, course_id, grade FROM enrollments
WHERE grade >= 90 AND semester = 'Spring 2025';
-- 028 NOT IN excludes NULL values by SQL three-valued logic.
SELECT student_id, department_id FROM students WHERE department_id NOT IN (1, 2) ORDER BY student_id;
-- 029 Preserve the intended OR grouping.
SELECT enrollment_id, student_id, course_id, grade FROM enrollments
WHERE grade IS NULL OR grade < 70;
-- 030 The database's default collation is case-insensitive.
SELECT student_id, first_name, last_name FROM students WHERE last_name LIKE '%son%';
