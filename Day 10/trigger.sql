create database retail_db_day10;
use retail_db_day10;

create table product_price(
    product_id int primary key auto_increment,
    product_name varchar(50),
    cost_price decimal(10,2) not null,
    selling_price decimal(10,2) not null
);

create table price_audit(
    audit_id int primary key auto_increment,
    product_id int,
    old_price decimal(10,2),
    new_price decimal(10,2),
    changed_by varchar(100),
    changed_at datetime
);

insert into product_price
(product_name, cost_price, selling_price)
values
('Laptop', 35000, 45000),
('Mouse', 300, 500),
('Keyboard', 700, 1000),
('Monitor', 8000, 12000),
('Headphone', 1000, 1500);

-- Task 1 - Create an AFTER UPDATE trigger on product_price that records the old price, the new price, the user and the time into price_audit using OLD and NEW.

delimiter //

create trigger after_price_update
after update on product_price
for each row
begin
    if old.selling_price <> new.selling_price then

        insert into price_audit
        (product_id, old_price, new_price,
         changed_by, changed_at)
        values
        (old.product_id, old.selling_price,
         new.selling_price, user(), now());

    end if;
end //

delimiter ; 

-- Task 2 - Create a BEFORE UPDATE trigger that rejects any price below cost using SIGNAL SQLSTATE '45000' with a clear message. 

delimiter //

create trigger before_price_update
before update on product_price
for each row
begin
    if new.selling_price < new.cost_price then
        signal sqlstate '45000'
        set message_text = 'Selling price cannot be below cost price';
    end if;
end //

delimiter ;

-- Task 3 Test with single-row and multi-row updates and record the evidence; explain that MySQL triggers are row-level.

update product_price set selling_price = 48000 where product_id = 1;

select * from price_audit; 

update product_price set selling_price = 25000 where product_id = 1;

select * from price_audit;

select * from product_price
where product_id = 1;

-- Multi Row Execution 
update product_price set selling_price = selling_price * 1.10 where product_id in (2, 3, 4);

select * from price_audit;

-- Task 5 - Show how to list the triggers in the schema from information_schema.

select trigger_name
from information_schema.triggers
where trigger_schema = 'retail_db_day10'; 