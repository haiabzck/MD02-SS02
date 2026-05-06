CREATE DATABASE md_ss02_ex3;
USE md_ss02_ex3;

CREATE TABLE students_constraint (
    MaSV VARCHAR(15)  PRIMARY KEY,
    HoTen VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE,
    Tuoi INT CHECK(Tuoi>=18) 
);