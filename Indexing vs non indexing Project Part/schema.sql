-- Assignment 04 - Schema
-- Drop tables if they already exist
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;

-- Table 1: students (12 attributes)
CREATE TABLE students (
    student_id      SERIAL PRIMARY KEY,
    first_name      VARCHAR(50)  NOT NULL,
    last_name       VARCHAR(50)  NOT NULL,
    email           VARCHAR(100) NOT NULL UNIQUE,
    age             INTEGER,
    gpa             DECIMAL(3,2),
    major           VARCHAR(50),
    year_level      VARCHAR(20),
    phone           VARCHAR(20),
    city            VARCHAR(50),
    state           VARCHAR(30),
    enrollment_date DATE
);

-- Table 2: enrollments (11 attributes, FK to students)
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id    INTEGER REFERENCES students(student_id),
    course_name   VARCHAR(100),
    department    VARCHAR(50),
    credits       INTEGER,
    instructor    VARCHAR(100),
    grade         VARCHAR(5),
    semester      VARCHAR(10),
    year          INTEGER,
    room_number   VARCHAR(20),
    status        VARCHAR(20)
);
