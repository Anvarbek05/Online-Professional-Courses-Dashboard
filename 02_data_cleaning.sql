
-- 1. Table row counts
SELECT 'students' AS table_name, COUNT(*) FROM students
UNION ALL
SELECT 'courses', COUNT(*) FROM courses
UNION ALL
SELECT 'enrollments', COUNT(*) FROM enrollments
UNION ALL
SELECT 'quizzes', COUNT(*) FROM quizzes
UNION ALL
SELECT 'quiz_results', COUNT(*) FROM quiz_results
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;

-- 2. Missing student information
SELECT *
FROM students
WHERE first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL;

-- 3. Duplicate emails
SELECT email, COUNT(*) AS occurrences
FROM students
WHERE email IS NOT NULL
GROUP BY email
HAVING COUNT(*) > 1;

-- 4. Invalid payment amounts
SELECT *
FROM payments
WHERE amount IS NULL OR amount < 0;

-- 5. Invalid quiz results
SELECT *
FROM quiz_results
WHERE score IS NULL OR score < 0;

-- 6. Duplicate enrollments
SELECT student_id, course_id, COUNT(*) AS total
FROM enrollments
GROUP BY student_id, course_id
HAVING COUNT(*) > 1;
