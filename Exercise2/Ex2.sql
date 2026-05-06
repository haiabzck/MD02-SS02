create database md_ss02_ex2;
USE md_ss02_ex2;

CREATE TABLE products (
    MaSP VARCHAR(15)  PRIMARY KEY NOT NULL,
    TenSP VARCHAR(100) NOT NULL,
    GiaBan DECIMAL(10, 2) NOT NULL CHECK (GiaBan >= 0),
    SoLuong INT DEFAULT 1
);
