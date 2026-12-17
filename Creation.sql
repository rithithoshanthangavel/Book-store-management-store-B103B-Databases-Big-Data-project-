create database bookstore;

use bookstore;

create table publisher (
    publisher_id int primary key auto_increment,
    name varchar(60) not null,
    country varchar(40)
);

create table author (
    author_id int primary key auto_increment,
    name varchar(60) not null,
    country varchar(40)
);

create table book (
    book_id int primary key auto_increment,
    title varchar(100) not null,
    genre varchar(30),
    price decimal(6,2) not null,
    publisher_id int not null,
    author_id int not null,
    foreign key (publisher_id) references publisher(publisher_id),
    foreign key (author_id) references author(author_id)
);

create table customer (
    customer_id int primary key auto_increment,
    name varchar(60) not null,
    email varchar(80) unique
);

-- table is called orders because ORDER is a reserved word in sql
create table orders (
    order_id int primary key auto_increment,
    customer_id int not null,
    order_date date not null,
    status varchar(20) default 'Pending',
    foreign key (customer_id) references customer(customer_id)
);

create table order_item (
    item_id int primary key auto_increment,
    order_id int not null,
    book_id int not null,
    quantity int not null,
    unit_price decimal(6,2) not null,
    foreign key (order_id) references orders(order_id),
    foreign key (book_id) references book(book_id)
);

-- order_id is unique here so one order can only have one payment (1:1)
create table payment (
    payment_id int primary key auto_increment,
    order_id int not null unique,
    amount decimal(8,2) not null,
    pay_date date not null,
    method varchar(20),
    foreign key (order_id) references orders(order_id)
);