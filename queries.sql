
-- 1. List all students with their program and department

SELECT s.student_id, CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       p.name AS program_name, d.name AS department_name
FROM Student s
JOIN Program p ON s.program_id = p.program_id
JOIN Department d ON p.department_id = d.department_id
ORDER BY department_name, student_name;


-- 2. Find all instructors and their respective departments

SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       i.title, d.name AS department_name, i.hire_date
FROM Instructor i
LEFT JOIN Department d ON i.department_id = d.department_id
ORDER BY d.name;


-- 3. Count number of students enrolled in each program

SELECT p.name AS program_name, COUNT(s.student_id) AS total_students
FROM Program p
LEFT JOIN Student s ON p.program_id = s.program_id
GROUP BY p.name
ORDER BY total_students DESC;

-- 4. Find the head instructor of each department

SELECT d.name AS department_name,
       CONCAT(i.first_name, ' ', i.last_name) AS head_instructor
FROM Department d
JOIN Instructor i ON d.head_instructor_id = i.instructor_id
ORDER BY d.name;

-- 5. List all courses and their prerequisites

SELECT c.title AS course, pre.title AS prerequisite
FROM Prerequisite pr
JOIN Course c ON pr.course_id = c.course_id
JOIN Course pre ON pr.prereq_course_id = pre.course_id
ORDER BY c.title;

-- 6. Show all courses taught by instructor "Rajesh Gupta"

SELECT
    c.code,
    c.title,
    sct.year AS year,
    sem.name AS semester_name,
    cr.building,
    cr.room_no
FROM Section sct
JOIN Course c ON sct.course_id = c.course_id
JOIN Semester sem ON sct.semester_id = sem.semester_id
JOIN Classroom cr ON sct.classroom_id = cr.classroom_id
JOIN Instructor i ON sct.instructor_id = i.instructor_id
WHERE i.first_name = 'Rajesh' AND i.last_name = 'Gupta';


-- 7. Average grade per course (only for completed enrollments)

SELECT c.title AS course_name,
       ROUND(AVG(CASE 
           WHEN e.grade = 'A+' THEN 10
           WHEN e.grade = 'A' THEN 9
           WHEN e.grade = 'A-' THEN 8
           WHEN e.grade = 'B+' THEN 7
           WHEN e.grade = 'B' THEN 6
           WHEN e.grade = 'C+' THEN 5
           WHEN e.grade = 'C' THEN 4
           ELSE 0 END), 2) AS avg_grade_points
FROM Enrollment e
JOIN Section s ON e.section_id = s.section_id
JOIN Course c ON s.course_id = c.course_id
WHERE e.status = 'Completed'
GROUP BY c.title
ORDER BY avg_grade_points DESC;

-- 8. Find all students currently enrolled (status = 'Enrolled')

SELECT DISTINCT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.title AS course_title, sem.name AS semester_name
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Section sec ON e.section_id = sec.section_id
JOIN Course c ON sec.course_id = c.course_id
JOIN Semester sem ON sec.semester_id = sem.semester_id
WHERE e.status = 'Enrolled';

-- 9. Count total enrollments handled by each instructor

SELECT CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       COUNT(e.enrollment_id) AS total_enrollments
FROM Instructor i
LEFT JOIN Section s ON i.instructor_id = s.instructor_id
LEFT JOIN Enrollment e ON s.section_id = e.section_id
GROUP BY i.instructor_id
ORDER BY total_enrollments DESC;

-- 10. Find classrooms with capacity greater than 100

SELECT building, room_no, capacity
FROM Classroom
WHERE capacity > 100
ORDER BY capacity DESC;

-- 11. Display advisor details for each student

SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       CONCAT(i.first_name, ' ', i.last_name) AS advisor_name,
       i.email AS advisor_email
FROM Advisor a
JOIN Student s ON a.student_id = s.student_id
LEFT JOIN Instructor i ON a.instructor_id = i.instructor_id
ORDER BY student_name;

-- 12. List courses offered by each department with credits

SELECT d.name AS department_name, c.code, c.title, c.credits
FROM Course c
JOIN Department d ON c.department_id = d.department_id
ORDER BY department_name, c.title;

-- 13. Total number of male vs female students

SELECT gender, COUNT(*) AS count_students
FROM Student
GROUP BY gender;

-- 14. View transcript for a student (using view)

SELECT * 
FROM Transcript
WHERE student_name = 'Aditya Sharma';

-- 15. Find top 5 students with highest number of completed courses

SELECT CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       COUNT(e.enrollment_id) AS completed_courses
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
WHERE e.status = 'Completed'
GROUP BY s.student_id
ORDER BY completed_courses DESC
LIMIT 5;
