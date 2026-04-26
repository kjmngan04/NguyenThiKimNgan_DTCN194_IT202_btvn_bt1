create database kngan;
use kngan;

create table customers (
customers_id varchar(5) primary key,
customers_name varchar(100) not null,
customers_phone varchar(15) not null unique,
customers_adđress varchar(50) not null,
customers_type varchar(15) check(customers_type = 'Normal'  OR customers_type = 'VIP' )
);

create table products (
products_id varchar(5) primary key,
products_name varchar(100) not null,
products_category varchar(100) not null ,
products_price decimal(10,2) not null ,
products_stock varchar(20) not null ,
foreign key (customers_id) references customers(customers_id)
);

create table orders(
orders_id varchar(5) primary key,
customers_id varchar(5) not null,
orders_date date not null,
orders_status varchar(15) check(orders_status = 'completed'  OR orders_status = 'cancelled' ) default 'completed',
foreign key (customers_id) references customers(customers_id)
);

create table order_details(
id varchar(5) primary key,
orders_id int not null,
quantity int check(quantity > 0),
products_id int not null,
total_price decimal(10,2) default 100000 check(total_price >= 0),
foreign key (orders_id) references orders(order_id),
foreign key (products_id) references products(products_id)
);

insert into customers (customers_name, customers_phone, customers_adđress, customers_type) 
values
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Ha Noi', 'Normal'),
('Le Van C', '0903333333', 'HCM', 'VIP'),
('Pham Thi D', '0904444444', 'Da Nang', 'Normal'),
('Hoang Van E', '0905555555', 'Hai Phong', 'Normal'),
('Do Thi F', '0906666666', 'Can Tho', 'Normal'),
('Bui Van G', '0907777777', 'Hue', 'Normal');

insert into products (products_name, products_category, products_price, products_stock) 
values
('Sua tuoi', 'Do uong', 20000, 50),
('Banh mi', 'Thuc pham', 10000, 100),
('Mi tom', 'Thuc pham', 5000, 200),
('Nuoc ngot', 'Do uong', 15000, 80),
('Ca phe', 'Do uong', 30000, 60),
('Banh quy', 'Thuc pham', 25000, 40),
('Kem danh rang', 'Gia dung', 35000, 30),
('Dau goi', 'Gia dung', 70000, 20),
('Nuoc rua chen', 'Gia dung', 45000, 10),
('Banh snack', 'Thuc pham', 12000, 0);

insert into orders (customers_id, orders_date, orders_status)
values
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(1, '2026-04-04', 'completed'),
(4, '2026-04-05', 'completed');

insert into order_details (orders_id, products_id, quantity, total_price) 
values
(1, 1, 2, 40000),
(1, 2, 3, 30000),
(2, 3, 5, 25000),
(2, 4, 2, 30000),
(3, 5, 1, 30000),
(3, 6, 2, 50000),
(4, 1, 1, 20000),
(4, 7, 1, 35000),
(4, 8, 1, 70000),
(5, 2, 2, 20000),
(5, 9, 1, 45000),
(5, 3, 3, 15000);

select * from prducts;

update products
set products_stock = products_stock - 5
where products_id = 1;