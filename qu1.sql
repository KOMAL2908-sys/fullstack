create database qu1;
use qu1;
create table cust
(
   custno int primary key,
   custname varchar(20)unique not null,
   add1 varchar(30),
   add2 varchar(30),
   city varchar(10)not null,
   state varchar(15)not null,
   phone int unique not null
);
alter table cust modify phone varchar(10);
insert into cust(custno, custname, add1, add2, city, state, phone)values(1,'komal','25-jay','neelgiri','Ahmedabad','Gujarat','9876504422');
insert into cust(custno, custname, add1, add2, city, state, phone)values(2,'ashu','30-shubhangn','shela','Ahmedabad','Gujarat','9771504421');
insert into cust(custno, custname, add1, add2, city, state, phone)values(3,'dhoni','35-ranchi','lalbag','Broda','Gujarat','9673540422');
create table item
(
    itemno int primary key,
    itemname varchar(20)unique not null,
    itemprice int,
    qty_on_hand int
);    
 insert into item(itemno,itemname,itemprice,qty_on_hand)values(1001,'AC',60000,22);
 insert into item(itemno,itemname,itemprice,qty_on_hand)values(1002,'Laptop',70000,20);
 insert into item(itemno,itemname,itemprice,qty_on_hand)values(1003,'TV',80000,12);
 
create table invoice
(
   invno int primary key,
   invdate date,
   custno int not null,
   foreign key(custno)references cust(custno)
   
);
 insert into invno(invno,invdate,custno)values(1,'2026-08-12',101);
 insert into invno(invno,invdate,custno)values(2,'2026-08-13',102);
 insert into invno(invno,invdate,custno)values(3,'2026-08-14',103);

create table inv_item
(
    Invno int not null,
    Itemno int not null ,
    Qty_Used int,
    foreign key(invno)references invoice(invno),
    foreign key(itemno)references item(itemno)
      
);


















CUST (Custno, Custname, Addln1, Addln2, City, State, Phone)  
ITEM (Itemno, Itemname, Itemprice, Qty_On_Hand) 
INVOICE (Invno, Invdate, Custno) 
INV_ITEM (Invno, Itemno, Qty_Used) 
Create the above four tables along with key constraints. 
Write an Insert script for insertion of rows with substitution variables and insert Appropriate data. 
Add a column – “colour” to the Item table. 
Display the column Item name and Price in sentence form using concatenation. 
Find the total value of each item (item price * qty). 
Display the list of customers belonging to “Gujarat” state. Display items with unit price between`100 and ` 500. 
  Find the customers from “Lalbaug” city of Ahmedabad and Baroda. 
Find all the customers whose name starts with the letter ‘P’. 
.Find the total, average, highest and lowest unit price of an item. 


STUDENT (Rollno, Name, Class, Birthdate) 
COURSE (Courseno, Coursename, Max_Marks, Pass_Marks) 
 SC (Rollno, Courseno, Marks) 
Create the above three tables along with key constraints. 
Write an Insert script for insertion of rows with substitution variables and insert Appropriate data. 
Add a constraint that the marks entered should strictly be between 0 and 100. Display details of students who take the ‘Database Management System’ course. 
Display the average marks obtained by each student. 
Select all courses where passing marks are more than 30% of average maximum mark. 
Display details of students who were born in 1980 or 1982. 
Create a view that displays student courseno and its corresponding marks. 
