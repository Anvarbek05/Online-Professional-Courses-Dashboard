
-- Q3. Total payments by student

SELECT
    s.id,
    s.first_name,
    s.last_name,
    COALESCE(SUM(p.amount), 0) AS total_paid
FROM students s
LEFT JOIN payments p
    ON s.id = p.student_id
GROUP BY s.id, s.first_name, s.last_name
ORDER BY total_paid DESC;

-- Q5. Top 3 courses by enrollment

SELECT
    c.id,
    c.title,
    COUNT(DISTINCT e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e
    ON c.id = e.course_id
GROUP BY c.id, c.title
ORDER BY total_students DESC
LIMIT 3;


-- Q9. Course ranking by enrollment

WITH course_counts AS (
    SELECT
        c.id,
        c.title,
        COUNT(DISTINCT e.student_id) AS total_students
    FROM courses c
    LEFT JOIN enrollments e
        ON c.id = e.course_id
    GROUP BY c.id, c.title
)
SELECT
    title,
    total_students,
    RANK() OVER (
        ORDER BY total_students DESC
    ) AS course_rank
FROM course_counts
ORDER BY course_rank;
-- Q10. Monthly revenue growth
WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', payment_date)::date AS month,
        SUM(amount) AS revenue
    FROM payments
    WHERE payment_status = 'completed'
    GROUP BY 1
),
revenue_with_previous AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY month
        ) AS previous_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    previous_revenue,
    ROUND(
        (revenue - previous_revenue) * 100.0
        / NULLIF(previous_revenue, 0),
        2
    ) AS growth_percent
FROM revenue_with_previous
ORDER BY month;
-- Q11. Grouping students based on test results
WITH student_scores AS (
    SELECT
        s.student_id,
        s.full_name,
        ROUND(
            AVG(
                r.score * 100.0
                / NULLIF(q.max_score, 0)
            ),
            2
        ) AS avg_percentage
    FROM students s
    LEFT JOIN enrollments e
        ON s.student_id = e.student_id
    LEFT JOIN results r
        ON e.enrollment_id = r.enrollment_id
    LEFT JOIN quizzes q
        ON r.quiz_id = q.quiz_id
        AND q.course_id = e.course_id
    GROUP BY s.student_id, s.full_name
)
SELECT
    student_id,
    full_name,
    avg_percentage,
    CASE
        WHEN avg_percentage >= 85 THEN 'Excellent'
        WHEN avg_percentage >= 70 THEN 'Good'
        WHEN avg_percentage >= 50 THEN 'Average'
        WHEN avg_percentage IS NULL THEN 'No Results'
        ELSE 'Needs Improvement'
    END AS performance_group
FROM student_scores
ORDER BY avg_percentage DESC NULLS LAST;