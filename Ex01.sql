create database ex01;
use ex01;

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

-- 1. hien thi don hang kem ten khach
select o.order_id, o.order_date, o.status, c.full_name 
from orders o 
join customers c on o.customer_id = c.customer_id;

-- 2. dem so don hang cua moi khach
select c.customer_id, c.full_name, count(o.order_id) as total_orders 
from customers c 
left join orders o on c.customer_id = o.customer_id 
group by c.customer_id, c.full_name;

-- 3. khach co it nhat 1 don
select c.full_name, count(o.order_id) as total_orders 
from customers c 
join orders o on c.customer_id = o.customer_id 
group by c.customer_id, c.full_name 
having total_orders >= 1;