--- Q1. Total number of students enrolled in each course

SELECT
    c.id,
    c.title,
    COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.title
ORDER BY total_students DESC;

--- Q2. Course with the highest number of enrolled students

SELECT
    c.title,
    COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.title
ORDER BY total_students DESC
LIMIT 1;

-- Q4. Students who have paid and those who haven't

SELECT
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM payments p
            WHERE p.student_id = s.id
        )
        THEN 'Paid'
        ELSE 'Not Paid'
    END AS payment_status,
    COUNT(*) AS total_students
FROM students s
GROUP BY payment_status;

--- Q5. Top 3 courses with the highest number of enrolled students

SELECT
    c.title,
    COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.title
ORDER BY total_students DESC
LIMIT 3;

--- Q6. Total payments received per month
SELECT
    DATE_TRUNC('month', payment_date)::date AS month,
    SUM(amount) AS monthly_payments
FROM payments
GROUP BY 1
ORDER BY month;

--- Q7. Average quiz score per course
SELECT
    c.title,
    ROUND(AVG(qr.score), 2) AS avg_score
FROM courses c
LEFT JOIN quizzes q ON c.id = q.course_id
LEFT JOIN quiz_results qr ON q.id = qr.quiz_id
GROUP BY c.id, c.title
ORDER BY avg_score DESC NULLS LAST;

-- Q8. Students enrolled in multiple courses

SELECT
    s.id,
    s.first_name,
    s.last_name,
    COUNT(DISTINCT e.course_id) AS total_courses
FROM students s
JOIN enrollments e
    ON s.id = e.student_id
GROUP BY s.id, s.first_name, s.last_name
HAVING COUNT(DISTINCT e.course_id) > 1
ORDER BY total_courses DESC;
