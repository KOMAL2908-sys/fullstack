create database k;
use k;
create table operator
(
   id int,
   name varchar(20),
   pricee int
);
insert into operator(id,name,pricee)values(11,'komal',1200);
insert into operator(id,name,pricee)values(12,'nikul',1300);
insert into operator(id,name,pricee)values(13,'asha',1400);

select name from operator where pricee between 1500 and 2200;
select name from operator where pricee not between 1500 and 2200;

select * from operator where name like 'a%';
select * from operator where name like 'a%';
select * from operator where name like '%l%';

select * from operator order by pricee desc;
select * from operator order by pricee;

select * from operator where id in(11,13);
select * from operator where id not in(11,13);

alter table operator add (email varchar(30));
alter table operator add modifyemail varchar(30) unique;
                                                                                                                                                          


