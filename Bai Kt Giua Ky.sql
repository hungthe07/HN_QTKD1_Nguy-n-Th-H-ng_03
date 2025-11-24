create database SalesManagement;
use SalesManagement;
create table Customers (
CustomerId varchar(10) primary key,
FullName varchar(100) not null,
PhoneNumber varchar(15) unique,
Address varchar(255)
);
create table Product (
ProductId varchar(10) primary key,
ProductName varchar(100) not null,
Price decimal(10,2) default ('>0') ,
Category ENUM('ThoiTrang', 'DienTu', 'GiaDung')
);
create table Orders (
CustomerId varchar(10),
foreign key (CustomerId) references Customers(CustomerId),
ProductId varchar(10),
foreign key (ProductId) references Product (ProductId),
Quantity int not null default (1),
OrderDate date,
primary key (CustomerId, ProductId)
);
insert into Customers values 
('KH001', 'Nguyen Van A', '0901234567', 'Ha Noi'),
('KH002', 'Tran Thi B', '0902345678', 'Ho Chi Minh'),
('KH003', 'Le Van C', '0903456789', 'Da Nang'),
('KH004', 'Pham Thi D', '0904567890', 'Ha Noi'),
('KH005', 'Hoang Van E', '0905678901', 'Hai Phong');

insert into Product values 
('SP001', 'Laptop Dell', 15000.00, 'DienTu'),
('SP002', 'Ao Thun', 200.00, 'ThoiTrang'),
('SP003', 'Noi Com Dien', 800.00, 'GiaDung');

insert into Orders values 
('KH001', 'SP001', 1, '2023-01-10'),
('KH001', 'SP002', 2, '2023-01-12'),
('KH002', 'SP002', 5, '2023-02-01'),
('KH003', 'SP001', 1, '2023-02-15'),
('KH003', 'SP003', 2, '2023-02-20'),
('KH004', 'SP002', 3, '2023-03-05'),
('KH005', 'SP001', 1, '2023-03-10');
-- PHẦN 3: TRUY VẤN DỮ LIỆU - (50 điểm)
-- Câu 3: Cập nhật dữ liệu (10 điểm)
-- 1.
update Product
set Price = 16000.00
where ProductId =  'SP001';
-- 2.
update Orders
set Quantity = 10
where CustomerId = 'KH002';
-- 3.
delete from Orders
where CustomerId = 'KH003' and  ProductId =  'SP003';
-- Câu 4: Truy vấn cơ bản (30 điểm)
-- 1.
select CustomerId, FullName, Address
from Customers
where Address = 'Ha Noi';
-- 2.
select ProductId, ProductName, Price
from Product
where category = 'DienTu';
-- 3.
select CustomerId, ProductId, Quantity
from Orders
where Quantity >= 2;
-- 4.
select * from Product
where ProductName like '%Dien%';
-- 5.
select * from Orders
where OrderDate > '2023-02-01'
order by OrderDate desc;
-- 6.
select max(Price) 
from Product;
-- Câu 5: Truy vấn nâng cao (20 điểm)
-- 1.
select productId, count(productId) as SoldAmount
from Orders 
group by productId;
-- 2.
select Address , count(CustomerId) as QuantityOfCustomer
from Customers 
group by Address;
-- 3.
select c.CustomerId, c.FullName, o.Quantity
from Customers c
join Orders on c.customerId = o.


