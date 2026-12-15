create database if not exists retail_inventory;

use retail_inventory;

select database();

-- Category Table

create table Category(
    category_id int PRIMARY KEY,
    category_name varchar(50) not null
);

-- Supplier Table

create table Supplier(
    supplier_id int PRIMARY KEY,
    supplier_name varchar(50) not null,
    supplier_phone VARCHAR(10) UNIQUE  not null
);

-- Warehouse Table

create table Warehouse(
    warehouse_id int PRIMARY KEY,
    warehouse_name VARCHAR(50) not null
);
-- Product Table

create table Product(
    sku VARCHAR(20) PRIMARY KEY,   
    pName varchar(50) not null,
    category_id int not null,
    supplier_id int not null,
    FOREIGN KEY (category_id) REFERENCES Category(category_id),
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);

-- Inventory Table

create table Inventory(
    inventory_id int PRIMARY KEY,
    warehouse_id int not null,
    quantity int not null DEFAULT 0 check(quantity>= 0),
    reorder_level int not null check(reorder_level >= 0),

    FOREIGN KEY(warehouse_id) REFERENCES Warehouse(warehouse_id)
);

