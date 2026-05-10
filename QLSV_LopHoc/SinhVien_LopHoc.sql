CREATE DATABASE ss03_tsu;
USE ss03_tsu;
CREATE TABLE classes (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL
);

CREATE TABLE students(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    dob DATE,
    class_id INT NOT NULL,
    -- Thiết lập Khóa ngoại tham chiếu đến bảng classes
    CONSTRAINT fk_student_class 
    FOREIGN KEY (class_id) REFERENCES classes(class_id)
);

