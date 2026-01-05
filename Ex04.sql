create database ex04;
use ex04;

-- 1. tao bang products
create table products (
    product_id int primary key auto_increment,
    product_name varchar(255),
    price decimal(10,2)
);

-- 2. tao bang order_items va lien ket khoa ngoai
create table order_items (
    order_id int,
    product_id int,
    quantity int,
    foreign key (product_id) references products(product_id)
);

-- 3. them du lieu mau
insert into products (product_name, price) values 
('laptop dell', 15000000), 
('chuot logitech', 200000), 
('ban phim co', 1000000), 
('man hinh lg', 3000000), 
('tai nghe sony', 500000);

insert into order_items (order_id, product_id, quantity) values 
(101, 1, 2), 
(101, 2, 5),
(102, 3, 10), 
(103, 1, 1),
(103, 4, 2), 
(104, 5, 4);

-- 4. hien thi moi san pham da ban duoc bao nhieu cai
select p.product_name, sum(oi.quantity) as total_sold
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

-- 5. tinh doanh thu cua tung san pham (gia * so luong)
select p.product_name, sum(oi.quantity * p.price) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name;

-- 6. chi hien thi san pham co doanh thu > 5.000.000
select p.product_name, sum(oi.quantity * p.price) as revenue
from products p
join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having revenue > 5000000;