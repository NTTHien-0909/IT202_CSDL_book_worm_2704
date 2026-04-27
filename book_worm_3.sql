create database book_worm;

use book_worm;

create table authors (
	id int primary key auto_increment,
    full_name varchar(100),
    birth_year year,
    nationality varchar(100)
);

create table books (
	id int primary key auto_increment,
    book_name varchar(100),
    category varchar(100),
    author_id int,
    constraint fk_books foreign key (author_id) references authors(id),
    price decimal(12, 2) not null default 0 check(price >= 0),
    publish_year year
);

create table customer (
	id int primary key auto_increment,
    full_name varchar(100),
    email char(100) unique ,
    phone char(15)unique,
    registration_date date default(current_date)
);

alter table authors
modify birth_year int;

insert into authors (full_name, birth_year, nationality)
values
('Nguyễn Nhật Anh', 1955, 'Vietnam'),
('Agatha Christie', 1890, 'British'),
('Dale Carnegie', 1888, 'American');

insert into books (book_name, category, author_id, price, publish_year)
values
('Mắt biếc', 'Văn học', 1, 85000, 1990),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 90000, 2010),
('Then There Were None', 'Trinh thám', 2, 120000, 1939),
('Murder on the Orient Express', 'Trinh thám', 2, 150000, 1934),
('How to Win Friends and Influence People', 'Kỹ năng', 3, 200000, 1936),
('The Leader in You', 'Kỹ năng', 3, 180000, 1993),
('Đoạn tuyệt', 'Văn học', 1, 70000, 1934),
('The ABC Murders', 'Trinh thám', 2, 110000, 1936);

insert into customer (full_name, email, phone)
values
('Nguyễn A', 'na@gmail.com', '0901234567'),
('Lê B', 'lb@gmail.com', '0912345678'),
('Trần C', 'tc@gmail.com', '0923456789'),
('Pham D', 'pd@gmail.com', '0934567890'),
('Hoàng E', 'he@gmail.com', '0945678901');

insert into customer (full_name, email, phone)
value ('Phan H', 'he@gmail.com', '0956789012');

-- lệnh thêm khách hàng Phan H bị lỗi vì email đó đã bị tồn tại của 1 khách hàng khác
-- do sự thiết lập ràng buộc của unique nên sẽ không cho giá trị trùng lặp thông tin
-- nên khi thêm vào 1 email đã tồn tại thì sẽ từ chối và báo lỗi đã vi phạm ràng buộc unique

-- 1.
select * from books
where category = 'Trinh thám';

-- 2.
insert into customer (full_name, email, phone)
value ('Vũ H', 'vh@yaho.vn', '0967890123');

select * from customer
where email like '%gmail.com';

-- 3.
select * from books
order by price desc
limit 3;

-- 4.
set SQL_SAFE_UPDATES = 0;
update books
set price = price * 0.9
where publish_year < 2020;

select * from books;
set SQL_SAFE_UPDATES = 1;