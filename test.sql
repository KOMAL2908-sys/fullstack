use admin;
create table test
(
   id int,
   Rollno int,
   primary key(id,Rollno)
);

create table demo(id JSON);   

insert into test(id,Rollno)values(201,1);
insert into test(id,Rollno)values(202,2);
insert into test(id,Rollno)values(203,3);
insert into demo values('1001'); 
insert into demo values('{"name": "xyz","course":"Mca"}');
