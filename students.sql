SELECT s.student_id, s.student_name
FROM Students s
WHERE 
    EXISTS (
        SELECT 1
        FROM Enrollments e
        WHERE e.student_id = s.student_id
          AND e.course_id = 101
    )
AND EXISTS (
        SELECT 1
        FROM Enrollments e
        WHERE e.student_id = s.student_id
          AND e.course_id = 102
    )
AND NOT EXISTS (
        SELECT 1
        FROM Enrollments e
        WHERE e.student_id = s.student_id
          AND e.course_id = 103
    )
ORDER BY s.student_id;