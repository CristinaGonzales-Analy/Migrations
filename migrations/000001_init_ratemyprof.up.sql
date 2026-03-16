CREATE TABLE IF NOT EXISTS department (
    departmentID serial PRIMARY KEY,
    name varchar(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS student (
    studentID serial PRIMARY KEY,
    Lname varchar(100) NOT NULL,
    Fname varchar(100) NOT NULL,
    email varchar(255) UNIQUE NOT NULL,
    password text NOT NULL
);

CREATE TABLE IF NOT EXISTS professor (
    professorID serial PRIMARY KEY,
    Lname varchar(100) NOT NULL,
    Fname varchar(100) NOT NULL,
    departmentID integer REFERENCES department(departmentID)
);

CREATE TABLE IF NOT EXISTS courses (
    courseID serial PRIMARY KEY,
    courseName varchar(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS course_offerings (
    offeringID serial PRIMARY KEY,
    courseID integer REFERENCES courses(courseID),
    professorID integer REFERENCES professor(professorID)
);

CREATE TABLE IF NOT EXISTS review (
    reviewID serial PRIMARY KEY,
    studentID integer REFERENCES student(studentID),
    offeringID integer REFERENCES course_offerings(offeringID),
    rating integer CHECK (rating >= 1 AND rating <= 5),
    comment text
);
