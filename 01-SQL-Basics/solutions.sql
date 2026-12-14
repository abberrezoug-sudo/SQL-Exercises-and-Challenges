USE university_management;

-- 001 All student records.
SELECT * FROM students;
-- 002 Projection keeps only the requested attributes.
SELECT first_name, last_name, email FROM students;
-- 003 Catalogue identifiers and names.
SELECT course_code, course_name FROM courses;
-- 004 Column aliases make report headings readable.
SELECT course_name AS title, credits AS credit_value FROM courses;
-- 005 DISTINCT removes duplicate credit values.
SELECT DISTINCT credits FROM courses ORDER BY credits;
-- 006 CONCAT combines each student's name.
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM students ORDER BY student_id;
-- 007 Each semester appears once.
SELECT DISTINCT semester FROM enrollments ORDER BY semester;
-- 008 A computed column does not change stored data.
SELECT course_code, credits * 3 AS contact_hours FROM courses ORDER BY course_id;
-- 009 SUBSTRING_INDEX returns the portion after the at-sign.
SELECT email, SUBSTRING_INDEX(email, '@', -1) AS email_domain FROM students;
-- 010 Format a compact label for each course.
SELECT CONCAT(course_code, ': ', course_name) AS course_label FROM courses ORDER BY course_code;
-- 011 ROUND provides a readable one-decimal salary figure.
SELECT CONCAT(first_name, ' ', last_name) AS instructor,
       ROUND(salary / 1000, 1) AS salary_thousands
FROM instructors ORDER BY instructor_id;
-- 012 Nullable instructor IDs remain visible in the result.
SELECT course_code, course_name, instructor_id FROM courses ORDER BY course_id;
-- 013 A literal expression produces one report-heading row.
SELECT 'University course report' AS report_name;
-- 014 Explicit ordering makes the roster predictable.
SELECT student_id, last_name FROM students ORDER BY student_id;

-- 015 Restrict to students in Computer Science.
SELECT * FROM students WHERE department_id = 1 ORDER BY student_id;
-- 016 Inclusive date comparison for recent enrollment.
SELECT student_id, first_name, enrollment_date FROM students
WHERE enrollment_date >= '2023-01-01' ORDER BY enrollment_date DESC;
-- 017 BETWEEN includes both endpoints.
SELECT student_id, course_id, grade FROM enrollments WHERE grade BETWEEN 80 AND 90;
-- 018 Compare credits with a minimum.
SELECT course_code, course_name, credits FROM courses WHERE credits >= 4;
-- 019 IN is concise for a fixed set of department IDs.
SELECT student_id, first_name, department_id FROM students
WHERE department_id IN (1, 2, 4) ORDER BY student_id;
-- 020 % matches any trailing sequence.
SELECT first_name, last_name FROM students WHERE first_name LIKE 'A%';
-- 021 Match the email suffix.
SELECT student_id, email FROM students WHERE email LIKE '%.edu';
-- 022 NULL requires IS NULL, not an equality comparison.
SELECT student_id, first_name, last_name FROM students WHERE department_id IS NULL;
-- 023 Exclude courses that have no assigned instructor.
SELECT course_code, course_name FROM courses WHERE instructor_id IS NOT NULL;
-- 024 DESC places the highest grades first.
SELECT grade, student_id, course_id FROM enrollments ORDER BY grade DESC, student_id;
-- 025 Stable ID order defines which four rows are first.
SELECT student_id, first_name FROM students ORDER BY student_id LIMIT 4;
-- 026 OFFSET skips the first three ordered rows.
SELECT course_id, course_code FROM courses ORDER BY course_id LIMIT 3 OFFSET 3;
-- 027 Both conditions must be true.
SELECT student_id, course_id, grade FROM enrollments
WHERE grade >= 90 AND semester = 'Spring 2025';
-- 028 NOT IN does not match NULL department IDs.
SELECT student_id, department_id FROM students
WHERE department_id NOT IN (1, 2) ORDER BY student_id;
-- 029 Parentheses keep the OR condition grouped as intended.
SELECT enrollment_id, student_id, course_id, grade FROM enrollments
WHERE grade IS NULL OR grade < 70;
-- 030 The default utf8mb4 collation is case-insensitive.
SELECT student_id, first_name, last_name FROM students WHERE last_name LIKE '%son%';
