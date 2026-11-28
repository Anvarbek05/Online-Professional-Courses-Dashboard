
-- Academy KPI View

CREATE OR REPLACE VIEW academy_kpi AS
SELECT
    (SELECT COUNT(*) FROM students)
        AS total_students,

    (SELECT COUNT(*) FROM courses)
        AS total_courses,

    (SELECT COUNT(*) FROM enrollments)
        AS total_enrollments,

    (SELECT COUNT(*) FROM quizzes)
        AS total_quizzes,

    (SELECT COUNT(*) FROM quiz_results)
        AS total_quiz_results,

    (SELECT COALESCE(SUM(amount), 0)
     FROM payments)
        AS total_payments;

-- View results
SELECT * FROM academy_kpi;
