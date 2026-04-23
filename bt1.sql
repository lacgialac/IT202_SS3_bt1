-- đây là sự sai lầm khi sử dụng lệnh update khi không kèm điều kiện 
drop database if exists ss3_bt1;
create database ss3_bt1;
use ss3_bt1;

create table products(
productId int auto_increment primary key,
productName varchar(50) not null,
category varchar(50) not null,
originprice decimal(18,2)
);

insert into products ( productName, category, originprice) values
('Áo thun', 'Thời trang', 150000),
('Quần jean', 'Thời trang', 300000),
('Laptop Dell', 'Điện tử', 15000000),
('Chuột Logitech', 'Phụ kiện', 250000),
('Bàn phím cơ', 'Phụ kiện', 1200000);

update products 
set originprice = originprice *0.9 ;
-- ở đây đã sai khi dùng lệnh update giá 10 % cho bảng điện tử nhưng  không dùng điều
 -- kiện để biết thay đổi ở đâu nên nó lỗi và làm  hay đổi cả bảng 
-- sửa lại cho đúng 

set sql_safe_updates =0 ;
update products 
set originprice = originprice *0.9 
where category ="Điện tử";


