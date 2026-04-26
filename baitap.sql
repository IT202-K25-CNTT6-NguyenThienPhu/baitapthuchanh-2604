---------------------------
-- BÀI TẬP THỰC HÀNH 01
----------------------------
CREATE DATABASE IF NOT EXISTS book_worm;
USE book_worm;

-- TẠO BẢNG AUTHORS
CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(50)
);

-- TẠO BẢNG BOOKS
CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    author_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL DEFAULT 0,
    publish_year INT,

    FOREIGN KEY (author_id) REFERENCES authors(id),
    CHECK (price >= 0)
);

-- TẠO BẢNG CUSTOMERS
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20) UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

-- NHẬP DỮ LIỆU MẪU
INSERT INTO authors (full_name, birth_year, nationality) 
VALUES
	('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
	('J.K. Rowling', 1965, 'Anh'),
	('Haruki Murakami', 1949, 'Nhật Bản'),
	('Tô Hoài', 1920, 'Việt Nam'),
	('Jane Austen', 1775, 'Anh');

INSERT INTO books (book_name, category, author_id, price, publish_year) 
VALUES
	('Cho tôi xin một vé đi tuổi thơ', 'Tiểu thuyết', 1, 85000, 2008),
	('Harry Potter và Hòn đá Phù thủy', 'Fantasy', 2, 120000, 1997),
	('Norwegian Wood', 'Tiểu thuyết', 3, 95000, 1987),
	('Dế Mèn Phiêu Lưu Ký', 'Thiếu nhi', 4, 45000, 1941),
	('Pride and Prejudice', 'Tiểu thuyết lãng mạn', 5, 75000, 1813);


INSERT INTO customers (full_name, email, phone, registration_date) 
VALUES
	('Lê Văn Minh',    'minh.le@gmail.com',         '0987654321', '2026-01-15'),
	('Trần Thị Hương', 'huong.tran@yahoo.com',       '0912345678', '2026-02-20'),
	('Phạm Quang Huy', 'huy.pham@outlook.com',       '0978123456', DEFAULT),
	('Nguyễn Thị Lan', 'lan.nguyen@gmail.com',       '0933456789', '2026-03-10'),
	('Vũ Minh Quân',   'quan.vu@student.edu.vn',     '0967890123', '2026-04-05');

-- KIỂM TRA DỮ LIỆU
SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM customers;

-- TRUY VẤN
SELECT book_name, price, publish_year
FROM books
WHERE price > 80000
ORDER BY price DESC;

SELECT
    b.book_name,
    a.full_name AS author_name,
    b.category,
    b.price
FROM books b
JOIN authors a ON b.author_id = a.id;

SELECT * FROM customers
ORDER BY registration_date DESC
LIMIT 3;

-----------------------
-- BÀI TẬP THỰC HÀNH 02
------------------------
USE book_worm;

INSERT INTO authors (full_name, birth_year, nationality) 
VALUES
	('Agatha Christie', 1890, 'Anh'),
	('Dale Carnegie',1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) 
VALUES
	('Đi tìm lẽ sống','Kỹ năng sống', 7, 65000,  1946),
	('Sát thủ chuyên nghiệp','Trinh thám',6, 95000,  1939),
	('Nghệ thuật tư duy phản biện','Kỹ năng',7, 120000, 2015),
	('Vụ án Roger Ackroyd','Trinh thám',6, 78000,  1926),
	('Tôi thấy hoa vàng trên cỏ xanh','Văn học',1, 92000,  2010),
	('Đắc Nhân Tâm','Kỹ năng sống', 7, 110000, 1936);

INSERT INTO customers (full_name, email, phone, registration_date) 
VALUES
('Lê Minh Quân','quan.le@gmail.com','0987123456', '2025-03-01'),
('Trần Thị Ngọc','ngoc.tran@gmail.com','0918765432', '2025-03-05'),
('Phạm Văn Hải','hai.pham@yahoo.com','0978456123', '2025-03-10'),
('Nguyễn Thị Linh','linh.nguyen@outlook.com','0934567890', '2025-03-15'),
('Vũ Hoàng Nam','nam.vu@student.edu.vn','0967891234', '2025-03-20');

INSERT INTO customers (full_name, email, phone, registration_date)
VALUES ('Lê Minh Quân New', 'quan.le@gmail.com', '0999888777', '2025-04-01');