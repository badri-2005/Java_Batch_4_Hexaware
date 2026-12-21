create database  retailfulfilment_day9;

use retailfulfilment_day9;

create table products (
    product_id int primary key,
    product_name varchar(50) not null,
    selling_price decimal(10,2) not null,
    cost_price decimal(10,2) not null,
    supplier varchar(50),
    stock int not null check (stock >= 0)
);

create table orders (
    order_id int primary key auto_increment,
    customer_name varchar(50) not null,
    order_date date not null,
    status varchar(20) default 'Pending'
);

create table order_lines (
    order_id int,
    product_id int,
    quantity int not null check (quantity > 0),
    unit_price decimal(10,2) not null,
    primary key (order_id, product_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

create table follow_ups (
    follow_up_id int primary key auto_increment,
    order_id int not null unique,
    follow_up_date date not null,
    message varchar(100),
    foreign key (order_id) references orders(order_id)
);

insert into products values
(101, 'Keyboard', 1000, 700, 'ABC Suppliers', 20),
(102, 'Mouse', 500, 300, 'XYZ Suppliers', 5),
(103, 'Monitor', 8000, 6000, 'ABC Suppliers', 3);

insert into orders (customer_name, order_date, status) values
('Arun', curdate() - interval 5 day, 'Pending'),
('Priya', curdate() - interval 1 day, 'Pending'),
('Ravi', curdate() - interval 6 day, 'Delivered');

insert into order_lines values
(1, 101, 2, 1000), (2, 102, 1, 500), (3, 103, 1, 8000);

-- Task 1 - Create two views: vw_order_summary (hiding cost price and supplier columns) and vw_low_stock; demonstrate an updatable view with WITH CHECK OPTION.

create view vw_order_summary as
select o.customer_name , p.product_name , p.product_id , o.order_id , o.order_date from orders o join products p ;

select * from vw_order_summary;

create view vw_low_stock as select product_id, product_name, stock
from products where stock < 10;

select * from vw_low_stock;

update vw_low_stock set stock = 8 where product_id = 102;

select * from products where product_id = 102;

-- Task 2 - Write sp_place_order with IN parameters and an OUT parameter returning the order number; validate stock, insert the order and lines and update the stock in one transaction with a DECLARE ... HANDLER for rollback.

delimiter //

create procedure sp_place_order(
    in p_customer varchar(50),
    in p_product_id int,
    in p_quantity int,
    out p_order_id int
)
begin
    declare available_stock int;
    declare price decimal(10,2);

    select stock, selling_price
    into available_stock, price
    from products
    where product_id = p_product_id;

    if available_stock >= p_quantity and p_quantity > 0 then

        start transaction;

        insert into orders(customer_name, order_date)
        values(p_customer, curdate());

        set p_order_id = last_insert_id();

        insert into order_lines
        values(p_order_id, p_product_id, p_quantity, price);

        update products
        set stock = stock - p_quantity
        where product_id = p_product_id;

        commit;

    else
        set p_order_id = null;
        select 'Invalid product, quantity or insufficient stock' as message;
    end if;

end //

delimiter ;

call sp_place_order('Kumar', 101, 2, @order_id);

select @order_id; 

-- Task 3 - Create a stored function fn_order_total_with_tax and use it inside a SELECT; compare functions and procedures in a short table.

desc order_lines;
delimiter //

create function total_with_tax(p_order_id int)
returns decimal(10,2)
reads sql data
begin
    declare total decimal(10,2);

    select sum(quantity * unit_price)
    into total
    from order_lines
    where order_id = p_order_id;

    return total + (total * 0.18);

end //

delimiter ; 

select order_id, customer_name,
       total_with_tax(order_id) as total_with_tax
from orders;

-- Task 4 - Write a cursor-based procedure with a NOT FOUND handler that walks orders pending for more than three days and inserts a follow-up row; then rewrite it as a set-based statement.

delimiter //

create procedure sp_pending_orders()
begin
    declare o_id int;
    declare done int default 0;

    declare order_cursor cursor for
        select order_id
        from orders
        where status = 'Pending'
        and order_date < curdate() - interval 3 day;

    declare continue handler for not found
        set done = 1;

    open order_cursor;

    order_loop: loop

        fetch order_cursor into o_id;

        if done = 1 then
            leave order_loop;
        end if;

        insert into follow_ups(order_id, follow_up_date)
        values(o_id, curdate());

    end loop;

    close order_cursor;

end //

delimiter ;

call sp_pending_orders();

select * from follow_ups;

