USE university_db;


-- Department Table
INSERT INTO Department (department_id, name, office_phone) VALUES
(1, 'Computer Science & Engineering', '555-0101'), (2, 'Electrical & Electronics Engineering', '555-0102'),
(3, 'Mechanical Engineering', '555-0103'), (4, 'Civil Engineering', '555-0104'),
(5, 'Chemical Engineering', '555-0105'), (6, 'Biotechnology', '555-0106'),
(7, 'Physics', '555-0107'), (8, 'Mathematics & Statistics', '555-0108'),
(9, 'Chemistry', '555-0109'), (10, 'Humanities & Social Sciences', '555-0110'),
(11, 'School of Management', '555-0111'), (12, 'Aerospace Engineering', '555-0112'),
(13, 'Metallurgical Engineering', '555-0113'), (14, 'Ocean Engineering', '555-0114'),
(15, 'Industrial Design', '555-0115'), (16, 'Environmental Science', '555-0116'),
(17, 'Geological Sciences', '555-0117'), (18, 'Textile Technology', '555-0118'),
(19, 'Architecture & Planning', '555-0119'), (20, 'Pharmaceutical Sciences', '555-0120');

-- Instructor Table
INSERT INTO Instructor (instructor_id, first_name, last_name, title, email, hire_date, department_id) VALUES
(1, 'Rajesh', 'Gupta', 'Professor', 'rajesh.gupta@univ.edu', '2010-08-15', 1),
(2, 'Sunita', 'Menon', 'Associate Prof.', 'sunita.menon@univ.edu', '2012-07-20', 2),
(3, 'Amitabh', 'Joshi', 'Professor', 'amitabh.joshi@univ.edu', '2009-01-10', 3),
(4, 'Priya', 'Desai', 'Assistant Prof.', 'priya.desai@univ.edu', '2018-11-05', 4),
(5, 'Sanjay', 'Verma', 'Professor', 'sanjay.verma@univ.edu', '2011-06-01', 5),
(6, 'Meera', 'Krishnan', 'Lecturer', 'meera.krishnan@univ.edu', '2021-02-12', 6),
(7, 'Arun', 'Chopra', 'Professor', 'arun.chopra@univ.edu', '2008-09-01', 7),
(8, 'Deepika', 'Rao', 'Associate Prof.', 'deepika.rao@univ.edu', '2014-03-18', 8),
(9, 'Vivek', 'Agarwal', 'Assistant Prof.', 'vivek.agarwal@univ.edu', '2019-10-01', 9),
(10, 'Kavita', 'Nair', 'Professor', 'kavita.nair@univ.edu', '2013-04-25', 10),
(11, 'Manoj', 'Saxena', 'Professor', 'manoj.saxena@univ.edu', '2015-05-30', 11),
(12, 'Anjali', 'Mehta', 'Associate Prof.', 'anjali.mehta@univ.edu', '2017-08-11', 12),
(13, 'Harish', 'Patel', 'Lecturer', 'harish.patel@univ.edu', '2022-01-20', 13),
(14, 'Geeta', 'Iyer', 'Assistant Prof.', 'geeta.iyer@univ.edu', '2020-07-07', 14),
(15, 'Rakesh', 'Sharma', 'Professor', 'rakesh.sharma@univ.edu', '2016-12-01', 15),
(16, 'Pooja', 'Singh', 'Associate Prof.', 'pooja.singh@univ.edu', '2018-06-19', 1),
(17, 'Nitin', 'Kumar', 'Lecturer', 'nitin.kumar@univ.edu', '2023-08-01', 2),
(18, 'Sneha', 'Tiwari', 'Assistant Prof.', 'sneha.tiwari@univ.edu', '2021-09-10', 3),
(19, 'Ravi', 'Chandra', 'Professor', 'ravi.chandra@univ.edu', '2011-11-15', 8),
(20, 'Isha', 'Malhotra', 'Associate Prof.', 'isha.malhotra@univ.edu', '2019-05-22', 11);

-- Update head instructors after all instructors have been inserted
UPDATE Department SET head_instructor_id = 1 WHERE department_id = 1;
UPDATE Department SET head_instructor_id = 2 WHERE department_id = 2;
UPDATE Department SET head_instructor_id = 3 WHERE department_id = 3;
UPDATE Department SET head_instructor_id = 4 WHERE department_id = 4;
UPDATE Department SET head_instructor_id = 5 WHERE department_id = 5;
UPDATE Department SET head_instructor_id = 6 WHERE department_id = 6;
UPDATE Department SET head_instructor_id = 7 WHERE department_id = 7;
UPDATE Department SET head_instructor_id = 8 WHERE department_id = 8;
UPDATE Department SET head_instructor_id = 9 WHERE department_id = 9;
UPDATE Department SET head_instructor_id = 10 WHERE department_id = 10;
UPDATE Department SET head_instructor_id = 11 WHERE department_id = 11;
UPDATE Department SET head_instructor_id = 12 WHERE department_id = 12;
UPDATE Department SET head_instructor_id = 13 WHERE department_id = 13;
UPDATE Department SET head_instructor_id = 14 WHERE department_id = 14;
UPDATE Department SET head_instructor_id = 15 WHERE department_id = 15;
UPDATE Department SET head_instructor_id = 16 WHERE department_id = 16;
UPDATE Department SET head_instructor_id = 17 WHERE department_id = 17;
UPDATE Department SET head_instructor_id = 18 WHERE department_id = 18;
UPDATE Department SET head_instructor_id = 19 WHERE department_id = 19;
UPDATE Department SET head_instructor_id = 20 WHERE department_id = 20;


-- Program Table
INSERT INTO Program (program_id, name, degree_type, department_id, duration_years) VALUES
(1, 'B.Tech Computer Science', 'B.Tech', 1, 4), (2, 'M.Tech Software Engineering', 'M.Tech', 1, 2),
(3, 'B.Tech Electrical Engineering', 'B.Tech', 2, 4), (4, 'M.Tech Power Systems', 'M.Tech', 2, 2),
(5, 'B.Tech Mechanical Engineering', 'B.Tech', 3, 4), (6, 'M.Tech Thermal Engineering', 'M.Tech', 3, 2),
(7, 'B.Tech Civil Engineering', 'B.Tech', 4, 4), (8, 'PhD in Chemical Engineering', 'PhD', 5, 5),
(9, 'B.Sc Biotechnology', 'B.Sc', 6, 3), (10, 'M.Sc Physics', 'M.Sc', 7, 2),
(11, 'M.Sc Mathematics', 'M.Sc', 8, 2), (12, 'B.Sc Chemistry', 'B.Sc', 9, 3),
(13, 'MA in Economics', 'MA', 10, 2), (14, 'Master of Business Administration', 'MBA', 11, 2),
(15, 'B.Tech Aerospace Engineering', 'B.Tech', 12, 4), (16, 'M.Tech Materials Science', 'M.Tech', 13, 2),
(17, 'B.Arch', 'B.Arch', 19, 5), (18, 'Bachelor of Design', 'B.Des', 15, 4),
(19, 'M.Sc Environmental Science', 'M.Sc', 16, 2), (20, 'PhD in Geology', 'PhD', 17, 5);

-- Student Table
INSERT INTO Student (student_id, first_name, last_name, dob, gender, email, phone, admission_date, program_id) VALUES
(1, 'Aditya', 'Sharma', '2003-05-12', 'M', 'aditya.sharma@univ.edu', '9876543210', '2021-08-01', 1),
(2, 'Ananya', 'Gupta', '2003-09-22', 'F', 'ananya.gupta@univ.edu', '9876543211', '2021-08-01', 1),
(3, 'Rohan', 'Verma', '2002-11-30', 'M', 'rohan.verma@univ.edu', '9876543212', '2020-08-01', 3),
(4, 'Saanvi', 'Patel', '2002-01-15', 'F', 'saanvi.patel@univ.edu', '9876543213', '2020-08-01', 3),
(5, 'Arjun', 'Kumar', '2001-07-07', 'M', 'arjun.kumar@univ.edu', '9876543214', '2019-08-01', 5),
(6, 'Myra', 'Singh', '2001-04-19', 'F', 'myra.singh@univ.edu', '9876543215', '2019-08-01', 5),
(7, 'Vihaan', 'Reddy', '2000-08-25', 'M', 'vihaan.reddy@univ.edu', '9876543216', '2018-08-01', 8),
(8, 'Aadhya', 'Nair', '2000-12-03', 'F', 'aadhya.nair@univ.edu', '9876543217', '2018-08-01', 8),
(9, 'Vivaan', 'Jain', '2004-02-28', 'M', 'vivaan.jain@univ.edu', '9876543218', '2022-08-01', 14),
(10, 'Kiara', 'Chopra', '2004-06-11', 'F', 'kiara.chopra@univ.edu', '9876543219', '2022-08-01', 14),
(11, 'Ishaan', 'Mehra', '2003-10-05', 'M', 'ishaan.mehra@univ.edu', '9876543220', '2021-08-01', 15),
(12, 'Diya', 'Saxena', '2003-03-20', 'F', 'diya.saxena@univ.edu', '9876543221', '2021-08-01', 15),
(13, 'Kabir', 'Malhotra', '2002-05-18', 'M', 'kabir.malhotra@univ.edu', '9876543222', '2020-08-01', 10),
(14, 'Pari', 'Khan', '2002-08-08', 'F', 'pari.khan@univ.edu', '9876543223', '2020-08-01', 10),
(15, 'Ayaan', 'Bansal', '2001-01-26', 'M', 'ayaan.bansal@univ.edu', '9876543224', '2019-08-01', 17),
(16, 'Navya', 'Biswas', '2001-07-31', 'F', 'navya.biswas@univ.edu', '9876543225', '2019-08-01', 17),
(17, 'Reyansh', 'Das', '2004-04-04', 'M', 'reyansh.das@univ.edu', '9876543226', '2022-08-01', 4),
(18, 'Zara', 'Shah', '2004-09-09', 'F', 'zara.shah@univ.edu', '9876543227', '2022-08-01', 4),
(19, 'Krishna', 'Murthy', '2000-11-11', 'M', 'krishna.murthy@univ.edu', '9876543228', '2018-08-01', 20),
(20, 'Anika', 'Thakur', '2000-10-10', 'F', 'anika.thakur@univ.edu', '9876543229', '2018-08-01', 20);

-- Course Table
INSERT INTO Course (course_id, code, title, credits, department_id, description) VALUES
(1, 'CSE101', 'Intro to Programming', 3, 1, 'Fundamentals of programming using Python.'),
(2, 'CSE202', 'Data Structures & Algorithms', 4, 1, 'Advanced data structures and algorithmic analysis.'),
(3, 'EEE101', 'Basic Electrical Engineering', 3, 2, 'Fundamentals of circuits and systems.'),
(4, 'EEE205', 'Digital Logic Design', 4, 2, 'Combinational and sequential logic circuits.'),
(5, 'MEC101', 'Engineering Mechanics', 4, 3, 'Statics, dynamics, and kinematics.'),
(6, 'MEC203', 'Thermodynamics', 4, 3, 'Laws of thermodynamics and energy systems.'),
(7, 'CIV100', 'Surveying and Geomatics', 3, 4, 'Principles of land surveying and modern techniques.'),
(8, 'CHE210', 'Chemical Process Calculations', 3, 5, 'Material and energy balances in chemical processes.'),
(9, 'BIO101', 'Introduction to Biology', 3, 6, 'Cell biology, genetics, and evolution.'),
(10, 'PHY101', 'Classical Mechanics', 4, 7, 'Newtonian mechanics, work, energy, and momentum.'),
(11, 'MTH101', 'Calculus I', 4, 8, 'Limits, derivatives, and integrals.'),
(12, 'MTH201', 'Linear Algebra', 3, 8, 'Vectors, matrices, and linear transformations.'),
(13, 'CHM101', 'General Chemistry', 4, 9, 'Atomic structure, bonding, and reactions.'),
(14, 'HSS101', 'Principles of Economics', 3, 10, 'Microeconomics and macroeconomics concepts.'),
(15, 'MGT501', 'Marketing Management', 3, 11, 'Core concepts of marketing strategy.'),
(16, 'AER201', 'Fluid Dynamics', 4, 12, 'Behavior of fluids in motion.'),
(17, 'MET301', 'Physical Metallurgy', 3, 13, 'Structure and properties of metals.'),
(18, 'OCE350', 'Coastal Engineering', 3, 14, 'Design of coastal protection structures.'),
(19, 'DES110', 'Elements of Design', 3, 15, 'Fundamentals of visual design and composition.'),
(20, 'ENV201', 'Ecology and Environment', 3, 16, 'Study of ecosystems and environmental issues.');

-- Semester Table
INSERT INTO Semester (semester_id, name, start_date, end_date) VALUES
(1, 'Fall', '2020-09-01', '2020-12-20'), (2, 'Spring', '2021-01-15', '2021-05-10'),
(3, 'Fall', '2021-09-01', '2021-12-20'), (4, 'Spring', '2022-01-15', '2022-05-10'),
(5, 'Fall', '2022-09-01', '2022-12-20'), (6, 'Spring', '2023-01-15', '2023-05-10'),
(7, 'Fall', '2023-09-01', '2023-12-20'), (8, 'Spring', '2024-01-15', '2024-05-10'),
(9, 'Fall', '2024-09-01', '2024-12-20'), (10, 'Spring', '2025-01-15', '2025-05-10'),
(11, 'Summer', '2021-06-01', '2021-08-10'), (12, 'Summer', '2022-06-01', '2022-08-10'),
(13, 'Summer', '2023-06-01', '2023-08-10'), (14, 'Summer', '2024-06-01', '2024-08-10'),
(15, 'Winter', '2021-12-21', '2022-01-14'), (16, 'Winter', '2022-12-21', '2023-01-14'),
(17, 'Winter', '2023-12-21', '2024-01-14'), (18, 'Winter', '2024-12-21', '2025-01-14'),
(19, 'Monsoon', '2023-07-15', '2023-11-05'), (20, 'Monsoon', '2024-07-15', '2024-11-05');

-- Classroom Table
INSERT INTO Classroom (classroom_id, building, room_no, capacity) VALUES
(1, 'Academic Block A', 'A101', 75), (2, 'Academic Block A', 'A102', 75),
(3, 'Academic Block A', 'A201', 50), (4, 'Academic Block A', 'A202', 50),
(5, 'Academic Block B', 'B101', 120), (6, 'Academic Block B', 'B102', 120),
(7, 'Academic Block B', 'B301', 60), (8, 'Academic Block B', 'B302', 60),
(9, 'Tech Center', 'TC1', 100), (10, 'Tech Center', 'TC2', 100),
(11, 'Science Wing', 'S-L1', 40), (12, 'Science Wing', 'S-L2', 40),
(13, 'Central Library', 'CL-G1', 30), (14, 'Central Library', 'CL-G2', 30),
(15, 'Design Studio', 'DS-1', 45), (16, 'Design Studio', 'DS-2', 45),
(17, 'Management Hall', 'M-Auditorium', 150), (18, 'Management Hall', 'M-205', 50),
(19, 'Research Park', 'RP-1', 25), (20, 'Research Park', 'RP-2', 25);

-- Section Table
INSERT INTO Section (section_id, course_id, semester_id, year, section_no, instructor_id, classroom_id, capacity) VALUES
(1, 1, 3, 2021, 'A', 1, 1, 70), (2, 2, 4, 2022, 'A', 16, 2, 70),
(3, 3, 3, 2021, 'A', 2, 3, 50), (4, 4, 4, 2022, 'A', 17, 4, 50),
(5, 5, 1, 2020, 'A', 3, 5, 120), (6, 6, 2, 2021, 'A', 18, 6, 120),
(7, 7, 1, 2020, 'B', 4, 7, 60), (8, 8, 2, 2021, 'A', 5, 8, 60),
(9, 9, 3, 2021, 'A', 6, 9, 100), (10, 10, 4, 2022, 'A', 7, 10, 100),
(11, 11, 5, 2022, 'C', 8, 11, 40), (12, 12, 6, 2023, 'A', 19, 12, 40),
(13, 13, 5, 2022, 'A', 9, 13, 30), (14, 14, 6, 2023, 'B', 10, 14, 30),
(15, 15, 7, 2023, 'A', 11, 15, 45), (16, 16, 8, 2024, 'A', 12, 16, 45),
(17, 17, 7, 2023, 'A', 13, 17, 150), (18, 18, 8, 2024, 'A', 14, 18, 50),
(19, 19, 9, 2024, 'A', 15, 19, 25), (20, 20, 10, 2025, 'A', 7, 20, 25);

-- Enrollment Table

INSERT INTO Enrollment (student_id, section_id, grade, status) VALUES
(1, 1, 'A', 'Completed'), (2, 1, 'B+', 'Completed'),
(1, 2, 'A-', 'Completed'), (2, 2, 'A', 'Completed'),
(3, 3, 'B', 'Completed'), (4, 3, 'C', 'Completed'),
(3, 4, 'A', 'Completed'), (4, 4, 'B+', 'Completed'),
(5, 5, 'A', 'Completed'), (6, 5, 'A-', 'Completed'),
(7, 8, 'B', 'Completed'), (8, 8, 'B+', 'Completed'),
(9, 15, 'A', 'Enrolled'), (10, 15, 'A-', 'Enrolled'),
(11, 19, 'B', 'Enrolled'), (12, 19, 'C+', 'Dropped'),
(13, 14, 'A', 'Completed'), (14, 14, 'A', 'Completed'),
(17, 7, 'C', 'Completed'), (18, 7, 'B', 'Completed');

-- Prerequisite Table
INSERT INTO Prerequisite (course_id, prereq_course_id) VALUES
(2, 1), (4, 3), (6, 5), (6, 10), (12, 11), (16, 20), (17, 13), (4, 12),
(2, 12), (8, 11), (10, 11), (16, 5), (18, 7), (20, 9), (1, 11), (3, 10),
(5, 10), (7, 11), (14, 11), (15, 14);

-- Advisor Table

INSERT INTO Advisor (instructor_id, student_id) VALUES
(1, 1), (1, 2), (2, 3), (2, 4), (3, 5), (3, 6), (5, 7), (5, 8),
(11, 9), (11, 10), (15, 11), (15, 12), (10, 13), (10, 14), (19, 15),
(7, 16), (4, 17), (4, 18), (8, 19), (9, 20);
