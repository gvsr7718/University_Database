
--DROP DATABASE IF EXISTS university_db;
--CREATE DATABASE university_db;
USE university_db;

-- Table Department

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    office_phone VARCHAR(20),
    head_instructor_id INT
);

-- Table Instructor

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    title VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id) ON DELETE SET NULL
);


ALTER TABLE Department
ADD CONSTRAINT fk_head_instructor
FOREIGN KEY (head_instructor_id) REFERENCES Instructor(instructor_id) ON DELETE SET NULL;

-- Table Program

CREATE TABLE Program (
    program_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    degree_type VARCHAR(100) NOT NULL,
    department_id INT,
    duration_years INT CHECK (duration_years BETWEEN 1 AND 6),
    UNIQUE (name, degree_type),
    FOREIGN KEY (department_id) REFERENCES Department(department_id) ON DELETE SET NULL
);

-- Table Student

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE,
    gender ENUM('M','F','O'),
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    admission_date DATE NOT NULL,
    program_id INT,
    FOREIGN KEY (program_id) REFERENCES Program(program_id) ON DELETE SET NULL
);

-- Table Course

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    title VARCHAR(100) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 6),
    department_id INT,
    description TEXT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id) ON DELETE SET NULL
);

-- Table Semester

CREATE TABLE Semester (
    semester_id INT PRIMARY KEY,
    name ENUM('Spring','Summer','Fall','Winter','Monsoon') NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    UNIQUE(name, start_date) 
);

-- Table Classroom

CREATE TABLE Classroom (
    classroom_id INT PRIMARY KEY,
    building VARCHAR(100),
    room_no VARCHAR(100),
    capacity INT,
    UNIQUE(building, room_no) 
);

-- Table Section

CREATE TABLE Section (
    section_id INT PRIMARY KEY,
    course_id INT,
    semester_id INT,
    year YEAR NOT NULL,
    section_no VARCHAR(50),
    instructor_id INT,
    classroom_id INT,
    capacity INT,
    FOREIGN KEY (course_id) REFERENCES Course(course_id) ON DELETE CASCADE,
    FOREIGN KEY (semester_id) REFERENCES Semester(semester_id) ON DELETE CASCADE,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id) ON DELETE SET NULL,
    FOREIGN KEY (classroom_id) REFERENCES Classroom(classroom_id) ON DELETE SET NULL,
    UNIQUE (course_id, semester_id, year, section_no)
);

-- Table Enrollment

CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    section_id INT NOT NULL,
    enroll_date DATE DEFAULT (CURRENT_DATE),
    grade VARCHAR(10),
    status ENUM('Enrolled','Completed','Dropped') DEFAULT 'Enrolled',
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE,
    FOREIGN KEY (section_id) REFERENCES Section(section_id) ON DELETE CASCADE,
    UNIQUE (student_id, section_id)
);

-- Table Prerequisite

CREATE TABLE Prerequisite (
    course_id INT NOT NULL,
    prereq_course_id INT NOT NULL,
    PRIMARY KEY (course_id, prereq_course_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id) ON DELETE CASCADE,
    FOREIGN KEY (prereq_course_id) REFERENCES Course(course_id) ON DELETE CASCADE
);


-- Table Advisor

CREATE TABLE Advisor (
    advisor_id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_id INT,
    student_id INT NOT NULL UNIQUE, 
    assigned_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id) ON DELETE SET NULL,
    FOREIGN KEY (student_id) REFERENCES Student(student_id) ON DELETE CASCADE
);


-- View: Transcript

CREATE VIEW Transcript AS
SELECT
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.code AS course_code,
    c.title AS course_title,
    c.credits,
    e.grade,
    e.status,
    sec.year,
    sem.name AS semester_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Section sec ON e.section_id = sec.section_id
JOIN Semester sem ON sec.semester_id = sem.semester_id
JOIN Course c ON sec.course_id = c.course_id
LEFT JOIN Instructor i ON sec.instructor_id = i.instructor_id;
