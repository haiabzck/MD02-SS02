CREATE DATABASE md_ss02_ex6;
USE md_ss02_ex6;

CREATE TABLE products(
	pro_id INT PRIMARY KEY NOT NULL,
    pro_name VARCHAR(150) NOT NULL,
    pro_price DECIMAL(10, 2) NOT NULL CHECK (pro_price >= 0)
);

CREATE TABLE orders(
	or_id INT PRIMARY KEY AUTO_INCREMENT,
    or_date DATETIME DEFAULT current_timestamp,
    or_stauts VARCHAR(20) NOT NULL ,
    CONSTRAINT CHK_Status CHECK (or_stauts IN ('NEW', 'PAID'))
);

CREATE TABLE order_items (
    or_id INT NOT NULL,
    pro_id INT NOT NULL,
    stock INT DEFAULT 1,
    FOREIGN KEY (or_id) REFERENCES orders(or_id),
    FOREIGN KEY (pro_id) REFERENCES products(pro_id),
    PRIMARY KEY(or_id,pro_id)
);
