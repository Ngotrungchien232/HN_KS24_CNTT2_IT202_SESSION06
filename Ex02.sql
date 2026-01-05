create database ex02;
use ex02;

create table customers (
    customer_id int primary key auto_increment,
    full_name varchar(255),
    city varchar(255)
);

create table orders (
    order_id int primary key auto_increment,
    customer_id int,
    order_date date,
    status enum('pending', 'completed', 'cancelled'),
    foreign key (customer_id) references customers(customer_id)
);

insert into customers (full_name, city) values 
('nguyen van a', 'ha noi'),
('tran thi b', 'tp hcm'),
('le van c', 'da nang'),
('pham van d', 'can tho'),
('hoang thi e', 'hai phong');

insert into orders (customer_id, order_date, status) values 
(1, '2025-01-10', 'completed'),
(2, '2025-01-11', 'pending'),
(1, '2025-01-12', 'cancelled'),
(3, '2025-01-13', 'completed'),
(5, '2025-01-14', 'pending'),
(2, '2025-01-15', 'completed');

-- 1. phan DML: bo sung cot va sua du lieu
-- them cot total_amount
alter table orders add column total_amount decimal(10,2);

-- cap nhat du lieu (update) cho tung don hang
update orders set total_amount = 1500000 where order_id = 1;
update orders set total_amount = 500000 where order_id = 2;
update orders set total_amount = 200000 where order_id = 3;
update orders set total_amount = 3000000 where order_id = 4;
update orders set total_amount = 120000 where order_id = 5;
update orders set total_amount = 450000 where order_id = 6;

-- 2. phan truy van SQL

-- hien thi tong tien moi khach hang da chi tieu
select c.full_name, sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

-- hien thi gia tri don hang cao nhat cua tung khach
select c.full_name, max(o.total_amount) as max_order_value
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name;

-- sap xep khach hang theo tong tien giam dan
select c.full_name, sum(o.total_amount) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name
order by total_spent desc;