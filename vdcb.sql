/*
ký tự = chỉ so sánh 1 giá trị
Subquery của mày trả về nhiều giá trị (do ông A có nhiều khóa)*/
CREATE DATABASE course_management;
USE course_management;

CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    price DECIMAL(10,2),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);

-- Giảng viên
INSERT INTO Instructors VALUES
(5, 'Tran Van A'),
(6, 'Le Van B');

INSERT INTO Courses (title, price, instructor_id) VALUES
('SQL Basic', 100, 5),
('SQL Advanced', 200, 5),
('Database Design', 300, 5),
('Java Core', 100, 6),
('Python', 200, 6),
('Web Dev', 400, 6);

SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);
