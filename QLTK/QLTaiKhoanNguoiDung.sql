CREATE DATABASE ss03_tsu;
USE ss03_tsu;
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    Email VARCHAR(50) UNIQUE,
    Password VARCHAR(255) NOT NULL,
    Status VARCHAR(10) DEFAULT 'ACTIVE',-- Nếu không nhập trạng thái thì mặc định là 'ACTIVE'
    CONSTRAINT chk_status CHECK (status IN ('ACTIVE', 'INACTIVE')) 
);
DROP TABLE users;