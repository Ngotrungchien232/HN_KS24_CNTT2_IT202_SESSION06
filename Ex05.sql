create database ex05;
use ex05;

create table customers (
    customer_id int primary key auto_increment,
    full_name varchar(255)
);

create table orders (
    order_id int primary key auto_increment,
    customer_id int,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id)
);

-- them du lieu mau
insert into customers (full_name) values 
('nguyen van a'), 
('tran thi b'), 
('le van c'),     
('pham van d');   

insert into orders (customer_id, total_amount) values 
-- khach A: 3 don, tong > 10tr -> THOA MAN
(1, 5000000), (1, 4000000), (1, 2000000),

-- khach B: 2 don, tong > 10tr -> LOAI (vi don < 3)
(2, 8000000), (2, 5000000),

-- khach C: 4 don, tong < 10tr -> LOAI (vi tien < 10tr)
(3, 500000), (3, 200000), (3, 300000), (3, 1000000),

-- khach D: 1 don -> LOAI
(4, 150000);

select 
    c.full_name, 
    count(o.order_id) as total_orders, 
    sum(o.total_amount) as total_spent, 
    avg(o.total_amount) as avg_order_value 
from customers c 
join orders o on c.customer_id = o.customer_id 
group by c.customer_id, c.full_name 
having total_orders >= 3 and total_spent > 10000000 
order by total_spent desc;