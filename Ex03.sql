create database ex03;
use ex03;

create table orders (
    order_id int primary key auto_increment,
    order_date date,
    total_amount decimal(10,2)
);

-- them du lieu mau (ngay 01 va 03 se co doanh thu > 10 trieu)
insert into orders (order_date, total_amount) values 
('2025-03-01', 6000000),
('2025-03-01', 5000000),
('2025-03-02', 2000000),
('2025-03-02', 1500000),
('2025-03-03', 12000000),
('2025-03-03', 1000000),
('2025-03-04', 500000);

-- 1. tinh tong doanh thu theo tung ngay
select order_date, sum(total_amount) as daily_revenue
from orders
group by order_date;

-- 2. tinh so luong don hang theo tung ngay
select order_date, count(order_id) as total_orders
from orders
group by order_date;

-- 3. chi hien thi cac ngay co doanh thu > 10.000.000
select order_date, sum(total_amount) as daily_revenue
from orders
group by order_date
having daily_revenue > 10000000;