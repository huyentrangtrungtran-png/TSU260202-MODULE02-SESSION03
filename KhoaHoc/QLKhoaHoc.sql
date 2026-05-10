CREATE DATABASE ss03_tsu;
USE ss03_tsu;
-- 1. Tạo bảng Giảng viên
CREATE TABLE teachers (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE -- Ràng buộc UNIQUE cho email
);

-- 2. Tạo bảng Khóa học
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(200) NOT NULL,
    price DECIMAL(10, 2), -- Sẽ thêm CHECK constraint ở bước sau
    teacher_id INT,
    CONSTRAINT fk_teacher FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

-- 3. Tạo bảng Học viên
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE -- Ràng buộc UNIQUE cho email
);

-- 4. Tạo bảng trung gian Đăng ký (enrollments)
CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    enroll_date DATE NOT NULL,
    PRIMARY KEY (student_id, course_id), -- Khóa chính kép
    CONSTRAINT fk_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_course FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
-- thêm cột 
ALTER TABLE students 
ADD COLUMN phone_number VARCHAR(15) NOT NULL;
-- xoá cột
ALTER TABLE students 
DROP COLUMN phone_number;
-- xoá bảng
DROP TABLE students;