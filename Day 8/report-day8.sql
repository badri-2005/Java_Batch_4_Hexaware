create database bank_db_day8;

use bank_db_day8;

create table accounts(
	account_id int primary key,
	name varchar(50),
	balance decimal(10,2)check (balance >= 0),
	status varchar(20)
);

create table transactions(
	transaction_id int primary key auto_increment,
	account_id int,
    transaction_type varchar(20),
    amount decimal(10,2),
    balance_after decimal(10,2),
    transaction_date date,
    foreign key (account_id) references accounts(account_id)
);

INSERT INTO accounts VALUES
(101, 'Arun', 10000, 'ACTIVE'),
(102, 'Priya', 5000, 'ACTIVE'),
(103, 'Ravi', 3000, 'INACTIVE');

INSERT INTO transactions
(account_id, transaction_type, amount, balance_after, transaction_date)
VALUES
(101, 'CREDIT', 5000, 5000, '2026-12-01'),
(101, 'CREDIT', 6000, 11000, '2026-12-02'),
(101, 'DEBIT', 1000, 10000, '2026-12-03'),
(102, 'CREDIT', 5000, 5000, '2026-12-01'),
(103, 'CREDIT', 3000, 3000, '2026-12-01');

-- Task 1 - Funds transfer using COMMIT and ROLLBACK

Start transaction;

select * from accounts where account_id in (101,102);

update accounts set balance = balance - 2000 
where account_id = 101;

update accounts set balance = balance + 2000 
where account_id = 102;

commit;

-- Task 2 -  Deliberate failure and ROLLBACK
--  Considering an scenario where there is wrong debit happened in account 101.
-- Before saving the changes we can use rollback and alter the statement and commmit accordinglt

start transaction;

update accounts set balance = balance - 3000 where account_id = 101;

select * from accounts; 

rollback ;

select * from accounts;

-- Task 3
-- savepoint example

start transaction;

update accounts set balance = balance - 1000 where 
account_id = 101;

update accounts set balance = balance + 1000 where
account_id = 102;

savepoint sp1;

select * from accounts;

update accounts set balance = balance - 50
where account_id = 101;

savepoint sp2;

select * from accounts;

-- Here I am going to undo upto only the deduction of fee
rollback to sp1;

commit;

select * from accounts; 

-- Task 4
-- CTE - Temporary named result set
-- Row_number - Generates a sequential row numbers
-- LAG - Retrieves the Previous Row values

   
with monthly_statement as (
select * from transactions
where month(transaction_date) = 12 
and year(transaction_date) = 2026
 )
 select * , row_number() over (
 partition by account_id order by transaction_id
 ) as row_num,
 
 lag(balance_after) over(
 partition by account_id order by transaction_id
 ) as previous_balance
 
 from monthly_statement;
 
 -- Task 5 - AutoCommit
 
 set autocommit = 1;
 
 update accounts set balance = balance + 500
 where account_id = 103;
 
 select * from accounts;
 
 rollback ; 
 
 select * from accounts;
 
 -- Ravi balance becomes 3500 because the update is automatically committed. 
 
 set autocommit = 0;
 
 update accounts set balance = balance + 500
 where account_id = 103;
 
 rollback;
 
 select * from accounts;
 
 set autocommit = 1;
 
 -- Ravi's balance remains 3500 because the second update is rolled back. 