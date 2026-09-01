create database student_managment;
use  student_managment;
create table department
( dept_id int primary key,
    dept_name varchar(50) unique key not null,
    email varchar(30) unique,
    dept_no int not null,
    address varchar(30)
 )   
 alter table department rename column dept_id to dept_code; 
 alter table department modify column address varchar(25);
 alter table department drop column address;
 desc department;
 insert into department(dept_code,dept_name,email,dept_no)values(1001,'computer science','com@123',101);
 insert into department(dept_code,dept_name,email,dept_no)values(1002,'history','his@456',102);
 insert into department(dept_code,dept_name,email,dept_no)values(1003,'science','sci@852',1004);
 delete from department where dept_no=1004;