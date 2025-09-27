create database milkdb;
use milkdb;

-- farmers table
Create table Farmers (
	farmer_id int auto_increment primary key,
    first_name varchar(100) not null,
    last_name varchar (100) not null,
    phone_number varchar (15) not null unique,
    email varchar (100) unique,
    location varchar(100)
);

-- vendors table  
Create table vendors(
	vendor_id int auto_increment primary key,
    first_name varchar(100) not null,
    last_name varchar(100) not null,
    phone_number varchar(20) not null unique,
    email varchar(100) unique,
    location varchar(100) not null
);

-- deliveries table
create table deliveries(
	delivery_id int auto_increment primary key,
    farmer_id int not null,
    vendor_id int not null,
    quantity_litres decimal(10,2) not null, 
    delivery_time timestamp default current_timestamp,
    payment_status enum('paid','pending','overdue') default 'pending ',
    
    constraint fk_farmer
    foreign key (farmer_id)
    references farmers(farmer_id)
    on delete cascade
    on update cascade, 
    
    constraint fk_vendor
    foreign key (vendor_id)
    references vendors(vendor_id)
    on delete cascade
    on update cascade
);

-- Payments table
create table payments(
	payment_id int auto_increment primary key,
    delivery_id int not null,
    farmer_id int not null,
    vendor_id int not null, 
    amount decimal(10,2) not null,
    payment_date timestamp default current_timestamp,
    payment_method enum('cash','mpesa','bank') not null,
    payment_status enum('paid', 'pending', 'failed'),
    
    constraint fk_payment_delivery 
    foreign key (delivery_id)
    references deliveries(delivery_id)
    on update cascade
    on delete cascade,
    
    constraint fk_payment_farmer
    foreign key (farmer_id)
    references farmers(farmer_id)
    on update cascade
    on delete cascade,
    
    constraint fk_payments_vendor
    foreign key (vendor_id)
    references vendors(vendor_id)
    on update cascade
    on delete cascade
    
);

-- inventory table
create table inventory(
	inventory_id int auto_increment primary key,
    vendor_id int not null,
    total_received decimal(10,2) default(0.00),
    total_sold decimal (10,2) default(0.00),
    total_stock_litres decimal(10,2) not null default(0.00),
    total_expired decimal(10,2) not null default (0.00), 
    total_wasted decimal(10,2) not null default (0.00),
    current_stock decimal(10,2) as
        (total_received - (total_sold + total_expired + total_wasted)) STORED,
    last_updated timestamp default current_timestamp on update current_timestamp,

	constraint fk_inventory_vendor
    foreign key(vendor_id) references vendors(vendor_id)
    on update cascade
    on delete cascade
);