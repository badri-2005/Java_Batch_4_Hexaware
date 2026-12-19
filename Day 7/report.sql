create database logistic_day7;

use logistic_day7;

create table customers(
customer_id int primary key,
customer_name varchar(50),
city varchar(50)
);

create table carriers(
carrier_id int primary key,
carrier_name varchar(50)
);

create table hubs(
hub_id int primary key,
hub_name varchar(50),
location varchar(50)
);

-- shipment_id, customer_id, carrier_id, source_hub_id, destination_hub_id, shipping_cost, expected_delivery, actual_delivery 

create table shipments(
shipment_id int primary key,
 customer_id int,
 carrier_id int, 
 source_hub_id int,
 destination_hub_id int,
 shipping_cost decimal(10,2),
 expected_delivery date,
 actual_delivery date,
 
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id),
 FOREIGN KEY (source_hub_id) REFERENCES hubs(hub_id),
 FOREIGN KEY (destination_hub_id) REFERENCES hubs(hub_id)
);

create table employees(
	employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    supervisor_id INT,
    hub_id INT ,

    FOREIGN KEY (supervisor_id) REFERENCES employees(employee_id),
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id)
);

CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT ,
    event_status VARCHAR(50) ,
    event_date DATE,

    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);

INSERT INTO customers VALUES
(1, 'Arun', 'Salem'),
(2, 'Priya', 'Coimbatore'),
(3, 'Ravi', 'Chennai'),
(4, 'Kumar', 'Madurai'),
(5, 'Divya', 'Erode');

INSERT INTO carriers VALUES
(1, 'Blue Dart'),
(2, 'DTDC'),
(3, 'Delhivery'),
(4, 'FedEx'),
(5, 'DHL');

INSERT INTO hubs VALUES
(1, 'Salem Hub', 'Salem'),
(2, 'Coimbatore Hub', 'Coimbatore'),
(3, 'Chennai Hub', 'Chennai'),
(4, 'Madurai Hub', 'Madurai'),
(5, 'Erode Hub', 'Erode');

INSERT INTO shipments VALUES
(101, 1, 1, 1, 2, 500.00, '2026-12-10', '2026-12-14'),
(102, 2, 2, 1, 3, 800.00, '2026-12-11', '2026-12-12'),
(103, 1, 1, 2, 3, 600.00, '2026-12-12', '2026-12-16'),
(104, 3, 2, 2, 1, 900.00, '2026-12-13', '2026-12-13'),
(105, 4, 3, 1, 3, 1000.00, '2026-12-14', '2026-12-18'),
(106, 1, 3, 3, 1, 1200.00, '2026-12-15', '2026-12-15'),
(107, 2, 1, 2, 3, 1500.00, '2026-12-16', NULL),
(108, 3, 2, 3, 2, 750.00, '2026-12-17', '2026-12-18'),
(109, 1, 4, 1, 4, 850.00, '2026-12-14', '2026-12-16'),
(110, 1, 2, 2, 5, 950.00, '2026-12-15', '2026-12-18');

INSERT INTO employees VALUES
(1, 'Arun', NULL, 1),
(2, 'Priya', 1, 1),
(3, 'Ravi', 1, 2),
(4, 'Kumar', 2, 1),
(5, 'Divya', 3, 2),
(6, 'Karthik', 3, 3),
(7, 'Vijay', 1, 4),
(8, 'Sneha', 7, 5);

INSERT INTO delivery_events VALUES
(1, 101, 'Dispatched', '2026-12-08'),
(2, 101, 'In Transit', '2026-12-10'),
(3, 101, 'Delivered', '2026-12-14'),
(4, 102, 'Dispatched', '2026-12-09'),
(5, 102, 'Delivered', '2026-12-12'),
(6, 103, 'Dispatched', '2026-12-10'),
(7, 103, 'Delivered', '2026-12-16'),
(8, 104, 'Delivered', '2026-12-13'),
(9, 105, 'Delivered', '2026-12-18'),
(10, 106, 'Delivered', '2026-12-15'),
(11, 107, 'In Transit', '2026-12-16'),
(12, 109, 'Delivered', '2026-12-16'),
(13, 110, 'Delivered', '2026-12-18');


-- Task 1 – Ten business questions using joins 

-- Q1 - Display shipments along with customer names.
select c.customer_id , c.customer_name ,s.shipment_id , s.carrier_id , s.source_hub_id , s.destination_hub_id , s.shipping_cost from shipments s
join customers c on c.customer_id = s.customer_id; 

-- Q2 Find shipments delayed by more than two days with carrier names.
select *  from shipments s join carriers c on s.carrier_id = c.carrier_id where datediff(s.actual_delivery,s.expected_delivery) > 2;

-- Q3 Display shipments with source and destination hub names.
select s.shipment_id , s.source_hub_id , h1.hub_name as source, s.destination_hub_id , h2.hub_name as destination
from shipments s
inner join hubs h1 on h1.hub_id = s.source_hub_id
inner join hubs h2 on h2.hub_id = s.destination_hub_id;

-- Display shipments along with their delivery events.
 select s.*  , d.event_status from shipments s join delivery_events d on s.shipment_id = d.shipment_id;
 
 -- Find hubs with no outbound shipments.
 select h.hub_id , h.hub_name from hubs h left join shipments s on h.hub_id = s.source_hub_id where s.shipment_id is null;
 
 -- Display all customers, including those without shipments.
 select c.* , s.shipment_id from customers c left join shipments s on c.customer_id = s.customer_id; 
 
 -- Display all shipments, including those without delivery events.
 select s.* , e.event_id from shipments s left join delivery_events e on e.shipment_id = s.shipment_id;
 
 -- Display all carriers, including those without shipments.
 select c.* from carriers c right join shipments s on c.carrier_id = s.carrier_id;
 
 --  Display all hubs with their inbound shipments, including unused hubs.
 select h.* from hubs h right join shipments s on h.hub_id = s.destination_hub_id;
 
 -- Display employees along with their supervisors. 
 select e.employee_id , e.employee_name , s.employee_name as EmployeeName from employees e 
 left join employees s
 on e.supervisor_id = s.employee_id;
 
 -- Task 2 and Task 3
 -- Subqueries using IN, EXISTS, ANY and ALL
 
 -- IN 
 select customer_name from customers where customer_id in (select customer_id from shipments 
 where datediff(actual_delivery,expected_delivery) > 2 );
 
 -- Exists
 -- Find customers who have made at least one shipment.
 select c.customer_name from customers c where exists (select 1 from shipments s where s.customer_id = c.customer_id);
 
 
 -- Find shipments costing more than every shipment from hub 1.
 select shipment_id , shipping_cost from shipments where shipping_cost > all (select shipping_cost from shipments 
 where source_hub_id = 1); 
 
 -- Write one nested subquery returning the second-highest shipping cost per hub.
 
SELECT h.hub_name,
(
    SELECT DISTINCT s.shipping_cost
    FROM shipments s
    WHERE s.source_hub_id = h.hub_id
    ORDER BY s.shipping_cost DESC
    LIMIT 1 OFFSET 1
) AS second_highest_cost
FROM hubs h ;

