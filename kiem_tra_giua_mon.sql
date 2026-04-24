create database kiem_tra;
use kiem_tra;

create table Category (
	cat_id varchar(10) primary key,
    cat_name varchar(100) not null unique,
    des text
);

create table Product (
	product_id varchar(10) primary key,
    product_name varchar(150) not null unique,
    price decimal(10,2),
    status varchar(50) default ('Available'),
    cat_id varchar(10),
    foreign key (cat_id) references Category (cat_id)
);

create table Orders (
	order_id int primary key auto_increment,
    order_date datetime,
    total_amount decimal(15,2),
    customer_name varchar(100) not null
);

create table Order_detail (
	detail_id int primary key auto_increment,
    order_id int,
    product_id varchar(10),
    quantity int,
    subtotal decimal(12,2),
    foreign key (order_id) references Orders (order_id),
    foreign key (product_id) references Product (product_id),
    unique (order_id, product_id)
);

insert into Category 
values ('C01','Coffee','All types of coffee beans and brews'),
		('C02','Tea & Fruit','Fresh fruit juices and tea'),
		('C03','Bakery','Cakes and pastries');
        
insert into Product 
values 
('P001','Espresso',35000.00,'Available','C01'),
('P002','Matcha Latte',45000.00,'Available','C02'),
('P003','Tiramisu',55000.00,'Available','C03'),
('P004','Cold Brew',50000.00,'Out of Stock','C01'),
('P005','Croissant',30000.00,'Available','C03');

insert into Orders (order_date, total_amount, customer_name)
values 
('2025-01-01 08:30:00',80000.00,'Mr. An'),
('2025-01-01 09:15:00',45000.00,'Ms. Hoa'),
('2025-01-02 14:00:00',140000.00,'Mr. Binh'),
('2025-01-03 10:00:00',35000.00,'Anonymous'),
('2025-01-03 11:20:00',90000.00,'Ms. Lan');

insert into Order_detail (order_id, product_id, quantity, subtotal)
values 
(1,'P001',1,35000.00),
(1,'P004',1,50000.00),
(3,'P002',3,135000.00),
(3,'P001',2,70000.00),
(5,'P003',2,110000.00);

-- cau 3
update Product
set status = 'Available'
where product_name = 'Cold Brew';

-- cau 4
update Product
set price = price * 1.1
where cat_id = 'C03';

-- cau 5
set sql_safe_updates = 0;
delete from Order_detail
where quantity = 0 OR subtotal < 50000;

-- cau 6
select product_id, product_name, price
from Product 
where price > 40000 AND status = 'Available';

-- cau 7
select order_id, order_date, customer_name
from Orders
where customer_name like 'M%';

-- cau 8
select product_name, price
from Product 
order by price desc;

-- cau 9
select order_id, order_date, customer_name
from Orders
order by order_date desc
limit 3;

-- cau 10
select product_id, product_name, price
from Product 
limit 3 offset 2;

-- cau 11
select p.product_name, p.price, c.cat_name
from Product p
inner join Category c
on p.cat_id = c.cat_id;

-- cau 12
insert into Category 
values ('C04', 'Cake and milk', 'good for helth');

select c.cat_name ,p.product_name, p.price
from Category c
left join Product p
on p.cat_id = c.cat_id;

-- cau 13
-- , sum(total_amount) as total_by_day
-- select order_date, sum(total_amount) as total_by_day
-- from Orders
-- where total_by_day IN order_date
-- group by order_date;


-- cau 14
-- select total_amount
-- from Orders;

-- select order_id
-- from Order_detail
-- where product_id = d; 

-- cau 15
select product_name, price
from Product 
where price > (
	select avg(price)
	from Product 
);


-- cau 16
select customer_name
from Orders 
where order_id = (
	select order_id
	from Order_detail 
	where product_id = (
		select product_id
		from Product
		where product_name = 'Matcha Latte'
	)
);

-- cau 17
select o.order_id, o.order_date, product_name, quantity, subtotal
from Order_detail od
inner join orders o on o.order_id = od.order_id
inner join product p on p.product_id = od.product_id;