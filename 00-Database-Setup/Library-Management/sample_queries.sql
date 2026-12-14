USE library_management;

SELECT m.full_name, b.title, l.borrowed_on, l.due_on
FROM loans AS l
JOIN members AS m ON m.member_id = l.member_id
JOIN books AS b ON b.book_id = l.book_id
WHERE l.returned_on IS NULL
ORDER BY l.due_on;

SELECT b.category, COUNT(*) AS loan_count
FROM loans AS l
JOIN books AS b ON b.book_id = l.book_id
GROUP BY b.category
ORDER BY loan_count DESC;
