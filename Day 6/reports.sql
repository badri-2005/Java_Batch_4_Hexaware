create database Day6RetailSales;

use Day6RetailSales;

-- Customer Table

 create table Customers(
	customer_id INT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    city VARCHAR(50) NOT NULL
 );
 
 -- Product Table
 
 create table Products(
	product_id INT PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(40) NOT NULL,
    price DECIMAL(10,2) NOT NULL
 );
 
-- Orders Table 

 CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Items Table 

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Payment Table

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    payment_date DATE,
    payment_amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- Inserting Values

-- 2. Insert sample customers
INSERT INTO customers VALUES
(1, 'Arun', 'Coimbatore'),
(2, 'Bala', 'Chennai'),
(3, 'Chitra', 'Coimbatore'),
(4, 'Deepak', 'Salem'),
(5, 'Ezhil', 'Chennai'),
(6, 'Farah', 'Madurai'),
(7, 'Gokul', 'Coimbatore'),
(8, 'Harini', 'Salem'),
(9, 'Irfan', 'Madurai'),
(10, 'Jaya', 'Chennai');

-- 3. Insert sample products
INSERT INTO products VALUES
(1, 'Rice Bag', 'Groceries', 800.00),
(2, 'Cooking Oil', 'Groceries', 180.00),
(3, 'Soap', 'Personal Care', 40.00),
(4, 'Shampoo', 'Personal Care', 120.00),
(5, 'Biscuits', 'Snacks', 30.00),
(6, 'Juice', 'Beverages', 50.00),
(7, 'Milk', 'Dairy', 30.00),
(8, 'Bread', 'Bakery', 40.00),
(9, 'Tea Powder', 'Beverages', 150.00),
(10, 'Toothpaste', 'Personal Care', 90.00);

-- 4. Insert sample orders
INSERT INTO orders VALUES
(101, 1, '2026-10-01'),
(102, 1, '2026-10-05'),
(103, 1, '2026-10-12'),
(104, 1, '2026-11-02'),
(105, 2, '2026-10-03'),
(106, 2, '2026-11-10'),
(107, 3, '2026-10-15'),
(108, 4, '2026-10-20'),
(109, 5, '2026-11-05'),
(110, 6, '2026-11-12'),
(111, 7, '2026-11-15'),
(112, 8, '2026-11-18');

-- 5. Insert products in each order
INSERT INTO order_items VALUES
(1, 101, 1, 1), (2, 101, 3, 2),
(3, 102, 2, 2), (4, 102, 5, 4),
(5, 103, 1, 1), (6, 103, 7, 5),
(7, 104, 4, 2), (8, 104, 10, 1),
(9, 105, 1, 1), (10, 105, 8, 2),
(11, 106, 2, 1), (12, 106, 6, 3),
(13, 107, 3, 3), (14, 107, 5, 5),
(15, 108, 9, 1), (16, 108, 7, 4),
(17, 109, 1, 2), (18, 109, 2, 1),
(19, 110, 6, 4), (20, 110, 8, 2),
(21, 111, 4, 1), (22, 111, 3, 2),
(23, 112, 5, 6), (24, 112, 7, 3);

-- 6. Insert payments. Orders 111 and 112 do not have payments.
INSERT INTO payments VALUES
(1, 101, '2026-10-01', 880.00),
(2, 102, '2026-10-05', 480.00),
(3, 103, '2026-10-12', 950.00),
(4, 104, '2026-11-02', 330.00),
(5, 105, '2026-10-03', 880.00),
(6, 106, '2026-11-10', 330.00),
(7, 107, '2026-10-15', 270.00),
(8, 108, '2026-10-20', 270.00),
(9, 109, '2026-11-05', 1780.00),
(10, 110, '2026-11-12', 280.00);
 

--  Task 1

-- Top-5 products by revenue 

SELECT p.product_name,SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY total_revenue DESC
LIMIT 5;

-- Month-wise sales 

-- Customers with more than three orders (HAVING) 

select c.customer_id , c.customer_name , count(o.order_id) as Total 
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_id having Total > 3;

-- Average basket value per city 

-- Orders without payment (LEFT JOIN) 

select o.order_id from orders o left join payments p on o.order_id = p.order_id where p.payment_amount is null;

-- Customers with no orders

select c.customer_name from customers c left join orders o on c.customer_id = o.customer_id where o.order_id is null;

-- Day with the highest sales. 

SELECT payment_date, SUM(payment_amount) AS total_sales
FROM payments
GROUP BY payment_date
ORDER BY total_sales DESC limit 1;

-- Task 2
select customer_id , upper(customer_name) as Customers , upper(city) as Location from customers; 

select product_id , concat(upper(product_name),' - ',upper(category)) as ProductName, price from products;

-- Task 3

-- Demonstrate NULL behaviour in COUNT(*), COUNT(column), SUM and AVG with an example from your data.

select payment_date , sum(payment_amount) as amount from payments group by payment_id; 

SELECT 
    payment_date, 
    payment_amount AS Max
FROM payments 
WHERE payment_amount = (SELECT MAX(payment_amount) FROM payments);

SELECT 
    payment_date, 
    payment_amount AS Min
FROM payments 
WHERE payment_amount = (SELECT min(payment_amount) FROM payments);

select avg(payment_amount) as Average from payments;


-- Task 4
-- Where Clause is used for filtering a row based on the requirement
-- Having is similar to where clause but it is used after grouping the data.The having clause is used after the group by command while retriving the data.

