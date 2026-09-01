use demo;

create table exp1
(
    mobile varchar(20) check (mobile regexp('^[6-9] [0-9] {10}$'))
);

insert into exp(mobile)values('6734562398');
insert into exp(mobile)values('9988774321');
insert into exp(mobile)values('9876432678');

desc exp;
use information_schema ;
show tables;
select * from CHECK_CONSTRAINTS;









