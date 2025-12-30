CREATE TABLE Reader (
    reader_id INT AUTO_INCREMENT,
    reader_name VARCHAR(100) NOT NULL,
    phone varchar(15) unique,
    register_date date,
    CONSTRAINT pk_reader PRIMARY KEY (reader_id)
);
drop table borrow;
CREATE TABLE Book (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    book_title VARCHAR(150) NOT NULL,
    author VARCHAR(100),
    publish_year INT,
    CONSTRAINT ck_publish_year CHECK (publish_year >= 1900)
);
CREATE TABLE Borrow (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    reader_id INT,
    borrow_date DATE NOT NULL,
    return_date DATE,
    CONSTRAINT ck_return_after_borrow CHECK (return_date IS NULL OR return_date >= borrow_date)
);

alter table reader add email varchar(100) unique;
alter table book modify author varchar(150);
insert into reader (reader_name, phone, Email, register_date)
values
('Nguyễn Văn An', '0901234567', 'an.nguyen@gmail.com', '2024-09-01'),
('Trần Thị Bình','0912345678','binh.tran@gmail.com','2024-09-05'),
('Lê Minh Châu','0923456789','chau.le@gmail.com','2024-09-10');

insert into book (book_title, author, publish_year)
values
('Lập trình C căn bản','Nguyễn Văn A', '2018'),
('Cơ sở dữ liệu','Trần Thị B','2020'),
('Lập trình Java','Lê Minh C','2019'),
('Hệ quản trị MySQL','Phạm Văn D','2021');

INSERT INTO borrow (book_id, borrow_date, return_date)
VALUES
(1, '2024-09-15', NULL),
(2, '2024-09-15', '2024-09-25'),
(3, '2024-09-18', NULL);

UPDATE borrow
SET return_date = '2024-10-01'
WHERE reader_id = 1;

UPDATE book
SET publish_year = 2023
WHERE publish_year >= 2021;

DELETE FROM borrow
WHERE borrow_date < '2024-09-18';

SELECT book_id, book_title, author, publish_year
FROM Book;
