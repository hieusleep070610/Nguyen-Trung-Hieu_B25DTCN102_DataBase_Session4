
CREATE DATABASE learning;
USE learning;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    gender ENUM('Nam', 'Nữ', 'Khác')
);

CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    specialization VARCHAR(100)
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE ,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT,
    midterm_score DECIMAL(5,2),
    final_score DECIMAL(5,2),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollment(enrollment_id)
);

INSERT INTO Student (full_name, email, phone, gender) 
VALUES ('Nguyễn Văn An', 'an@gmail.com', '0912345678', 'Nam'),
('Trần Thị Bình', 'binh@gmail.com', '0987654321', 'Nữ'),
('Lê Hoàng Cường', 'cuong@gmail.com', '0934567890', 'Nam'),
('Phạm Thị Dung', 'dung@gmail.com', '0978123456', 'Nữ'),
('Hoàng Minh Đức', 'duc@gmail.com', '0909876543', 'Nam');

INSERT INTO Instructor (full_name, email, specialization) 
VALUES ('Trần Thị Lan', 'lan@edu.vn', 'Lập trình Web'),
('Nguyễn Văn Hải', 'hai@edu.vn', 'Trí tuệ nhân tạo'),
('Lê Thị Mai', 'mai@edu.vn', 'Cơ sở dữ liệu'),
('Phạm Văn Nam', 'nam@edu.vn', 'Lập trình Mobile'),
('Vũ Thị Hương', 'huong@edu.vn', 'Mạng máy tính');

INSERT INTO Course (course_name, description, instructor_id) 
VALUES ('Python cơ bản', 'Học lập trình Python từ đầu', 1),
('Cơ sở dữ liệu MySQL', 'Học thiết kế và quản lý CSDL', 3),
('Nhập môn AI', 'Giới thiệu về trí tuệ nhân tạo', 2),
('Web Fullstack', 'Học làm website hoàn chỉnh', 1),
('Lập trình Flutter', 'Xây dựng app di động', 4);

INSERT INTO Enrollment (student_id, course_id) 
VALUES (1, 1),   
(2, 2),   
(3, 4),   
(4, 1),   
(5, 5);   

INSERT INTO Result (enrollment_id, midterm_score, final_score) 
VALUES (1, 85, 90),
(2, 78, 82),
(3, 92, 88),
(4, 75, 80),
(5, 88, 85);

UPDATE Student 
SET email = 'an.nguyen@gmail.com' 
WHERE student_id = 1;

UPDATE Course 
SET description = 'Khóa học Python ' 
WHERE course_id = 1;

UPDATE Result 
SET final_score = 95 
WHERE enrollment_id = 1;

DELETE FROM Enrollment 
WHERE enrollment_id = 4;

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;