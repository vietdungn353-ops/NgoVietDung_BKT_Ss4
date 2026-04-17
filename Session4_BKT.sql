create database ShopManager;
use ShopManager;

create table Categories (
	category_id int primary key auto_increment,
    category_name varchar(50) not null
);

insert into Categories(category_id, category_name)
values( NULL, 'Điện tử'),(NULL, 'Thời trang');

create table Products (
	product_id int primary key auto_increment,
    product_name varchar(50) not null,
    price decimal(12,2) not null check (price >0),
    stock int check (stock >=0),
    category_id int ,
    foreign key (category_id) references Categories(category_id)
);

insert into Products(product_id, product_name, price, stock, category_id)
values(NULL,'iPhone 15', 25000000, 10, 1),
	(NULL, 'Samsung S23', 20000000 , 5, 1),
	(NULL, 'Áo sơ mi nam', 500000  , 50, 2),
    (NULL, 'Giày thể thao', 1200000, 20, 2 );

set SQL_SAFE_UPDATES = 0;
update Products
set price = 26000000 where product_name = 'iPhone 15';

update Products
set stock = stock + 10 where category_id = 1;

delete from Products where product_id = 4;
delete from Products where price < 1000000;

select*from Products;
select product_id, product_name, price, stock, category_id 
from Products where stock > 15;

select product_id, product_name, price, stock, category_id 
from Products where price >= 1000000 and price <= 25000000;

select product_id, product_name, price, stock, category_id
from Products where product_name != 'iPhone 15' and stock > 0;

select product_id, product_name, price, stock, category_id
from Products where category_id != 1 and price > 500000;
