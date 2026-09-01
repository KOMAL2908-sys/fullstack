create database ques1;
use ques1;

create table cust
(
    custno int primary key,
    custname varchar(15)unique not null,
    add1 varchar(30),
    add2 varchar(30),
    city varchar(20) not null,
    state varchar(20) not null,
    phone varchar(10) unique not null
);

insert into cust(custno,custname,add1,add2,city,state,phone)values(101,'Alice','20-Aachaman','Shela','Ahmedabad','Gujarat','8521479603');
insert into cust(custno,custname,add1,add2,city,state,phone)values(102,'Prince','8-Shreyas','Bopal','Ahmedabad','Gujarat','8521479321');
insert into cust(custno,custname,add1,add2,city,state,phone)values(103,'Manu','Shri nivas','Lalbaug','Baroda','Mumbai','9871479603');
insert into cust(custno,custname,add1,add2,city,state,phone)values(104,'Bob','Aagman','shilaj','Kalol','Delhi','8528619603');
insert into cust(custno,custname,add1,add2,city,state,phone)values(105,'Ragini','401-mahalaxmi','Usmanpura','Ahmedabad','Gujarat','8521479653');


create table item
(
itemno int primary key,
    itemname varchar(20) unique not null,
    itemprice int,
    qty_on_hand int
);

insert into item(itemno,itemname,itemprice,qty_on_hand,colour)values
(1001,'AC',50000,25),
(1002,'TV',75000,8),
(1003,'Fan',5500,50),
(1004,'Laptop',90000,15),
(1005,'Mobile',150000,22),
(1006,'Light',400,31),
(1007,'switch',200,32);



create table invoice
(
invno int primary key,
    invdate date,
    custno int not null,
    foreign key (custno)references cust(custno)
);

insert into invoice(invno, invdate, custno)values
(1,'2026-08-13',101),
(2,'2026-09-13',102),
(3,'2026-09-23',103),
(4,'2026-06-30',104);

create table inv_item
(
    invno int not null,
    itemno int not null,
    qty_used int,
    primary key(invno,itemno),
    foreign key (invno)references invoice(invno),
    foreign key (itemno)references item(itemno)
);

insert into inv_item(invno,itemno,qty_used)values
(1,1001,15),
(2,1002,6),
(3,1001,8),
(4,1003,30),
(1,1004,11),
(2,1005,14);


alter table item add(colour varchar(15)not null);
update item set colour='White' where itemno=1001;
update item set colour='Black' where itemno=1002;
update item set colour='Blue' where itemno=1003;
update item set colour='Silver' where itemno=1004;
update item set colour='Gray' where itemno=1005;
update item set colour='pink' where itemno=1006;
update item set colour='yallow' where itemno=1006;
update item set colour='purple' where itemno=1006;



select concat('The item ',itemname,' has price ',itemprice) from item;
select concat('The item ',itemname,' has price ',itemprice) as details from item;

select itemname, itemprice*qty_on_hand as total_value  from item;
select * from cust where state='Gujarat';
select * from item where itemprice between 100 and 500;

select * from cust where add2='Lalbaug' and city in ('Ahmedabad','Baroda');

select custname from cust where custname like 'P%';

select
sum(itemprice) as total,
avg(itemprice) as average,
max(itemprice) as highest,
min(itemprice) as lowest from item;


