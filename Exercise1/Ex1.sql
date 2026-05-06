CREATE DATABASE md_ss02_ex1;
USE md_ss02_ex1;

CREATE TABLE students (
    MaSV VARCHAR(15)  PRIMARY KEY NOT NULL,
    HoTen VARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioTinh ENUM('Nam', 'Nu', 'Khac')
);
