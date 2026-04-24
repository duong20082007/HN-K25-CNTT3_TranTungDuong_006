create database hackathon; 
use hackathon; 

drop database hackathon;

-- Tạo bảng Users
create table Users(
	user_id varchar(5) primary key ,
    full_name varchar(100) not null ,
    email varchar(100) not null unique,
    phone varchar(15) not null unique
); 

-- Tạo bảng Categogies
create table Categories (
	category_id varchar(5) primary key , 
    category_name varchar(100) not null unique
);

-- Tạo bảng Books
create table Books (
	book_id varchar(5) primary key ,
    title varchar(100) not null unique,
    category_id varchar(5) not null ,
    price decimal(10, 2) not null,
    stock int not null ,
    foreign key(category_id) references Categories(category_id)
);

-- Tạo bảng Borrows
create table Borrows (
	borrow_id int primary key auto_increment,
    user_id varchar(5) not null,
    book_id varchar(5) not null, 
    status varchar(20) not null ,
    borrow_date date not null ,
    foreign key (user_id) references Users(user_id), 
    foreign key (book_id) references Books(book_id)
);

-- CHèn dữ liệu 
insert into Users(user_id, full_name, email, phone) values 
('U01', 'Nguyễn Văn A', 'a@m.com', '0912345678'),
('U02', 'Trần Thị Bích', 'b@m.com', '0923456789'),
('U03', 'Lê Hoàng Minh', 'mi@m.com', '0934567890'),
('U04', 'Phạm Thu Hà', 'h@m.com', '0945678901'),
('U05', 'Võ Quốc Huy', 'hu@m.com', '0956789012');

insert into Categories(category_id, category_name) values 
('C01', 'IT'),
('C02', 'Literature'),
('C03', 'Science'),
('C04', 'History');

insert into Books(book_id, title, category_id, price, stock) values 
('B01', 'Clean Code', 'C01', 250000, 10), 
('B02', 'Design Pattern', 'C02', 300000, 5), 
('B03', 'Tat Den', 'C03', 50000, 20), 
('B04', 'Universe', 'C04', 150000, 8), 
('B05', 'Sapiens', 'C05', 200000, 15);

insert into Borrows(user_id, book_id, borrow_date, status) values 
('U01', 'B01', '2025-10-01', 'Borrowing'),
('U02', 'B03', '2025-10-02', 'Returned'),
('U03', 'B02', '2025-10-03', 'Returned'),
('U04', 'B05', '2025-10-04', 'Lost'),
('U05', 'B01', '2025-10-05', 'Borrowing');

-- câu 3 
update Book
set
    stock = stock + 10,
    price = price * 1.05
where title = 'Sapiens';

-- Câu 4: 
update Users
set phone = '0999999999'
where user_id = 'U03';

-- Câu 5:
delete from Borrows
where status = 'Returned' 
and borrow_date < '2025-10-03';

-- Câu 6: 
select  
    book_id,
    title,
    price
from Book
where price between 100000 and 250000 
and stock > 0;

-- Câu 7:
select
    full_name,
    email
from Users
where full_name like 'Nguyen %';

-- Câu 8: 
select 
    borrow_id,
    user_id,
    borrow_date
from Borrows
order by borrow_date desc ;

-- Câu 9: 
select 
    book_id,
    title,
    price
from Books
order by price desc 
limit 3;

-- Câu 10: 
select  
    title,
    stock
from Books
limit 2 offset 2;

-- Câu 11
select
    B.borrow_id,
    U.full_name,
    BK.title,
    B.borrow_date
from
    Borrows as B
join Users as U 
on B.user_id = U.user_id
join Books as BK 
on B.book_id = BK.book_id
where B.status = 'Borrowing';

-- Câu 12: 
select
    C.category_name,
    BK.title
from Categories as C
left join Books as BK 
    on C.category_id = BK.category_id
order by C.category_name, BK.title;

-- Câu 13 : 
select
    status,
    count(borrow_id) as Total_Borrows
from Borrows
group by status;

-- Câu 14: 
select
    U.full_name,
    count(B.borrow_id) as Total_Borrows
from 
    Users as U
join Borrows as B 
    on U.user_id = B.user_id
group by U.full_name
having count(B.borrow_id) >= 2;

-- Câu 15
select
    book_id,
    title,
    price
from Books
where  
    price < (
		select avg(price) 
        from Books
);