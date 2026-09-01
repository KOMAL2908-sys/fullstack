create database qu5;
use qu5;

create table worker
(
worker_id int primary key,
    name varchar(25),
    wage_per_hour int,
    specialized_in varchar(25),
    manager_id int
);

insert into worker values
(1,'Rahul',500,'Electrician',101),
(2,'Amit',450,'Plumber',101),
(3,'Karan',400,'Carpenter',101),
(4,'Jay',550,'Electrician',101),
(5,'Ravi',450,'Painter',101),
(6,'Neha',400,'Electrician',101),
(7,'Priya',450,'Plumber',101),
(8,'Rohan',500,'Carpenter',101),
(9,'Mihir',420,'Painter',101),
(10,'Hetal',480,'Electrician',101),

(11,'Pooja',450,'Plumber',101),
(12,'Vivek',500,'Carpenter',101),
(13,'Nisha',400,'Painter',101),
(14,'Dhruv',550,'Electrician',101),
(15,'Komal',450,'Plumber',101),
(16,'Yash',500,'Carpenter',101),
(17,'Riya',420,'Painter',101),
(18,'Harsh',480,'Electrician',101),
(19,'Jinal',450,'Plumber',101),
(20,'Dev',500,'Carpenter',101),

(21,'Khushi',400,'Painter',102),
(22,'Meet',550,'Electrician',102),
(23,'Isha',450,'Plumber',102),
(24,'Parth',500,'Carpenter',103),
(25,'Mansi',420,'Painter',103),
(26,'Tirth',480,'Electrician',104),
(27,'Aarav',450,'Plumber',104),
(28,'Krisha',500,'Carpenter',105),
(29,'Manav',400,'Painter',105),
(30,'Avni',550,'Electrician',105),

(31,'Komal',450,'Plumber',101),
(32,'Yash',500,'Carpenter',101),
(33,'Riya',420,'Painter',101),
(34,'Harsh',480,'Electrician',101),
(35,'Jinal',450,'Plumber',101),
(36,'Dev',500,'Carpenter',101);

create table job
(
job_id int primary key,
    type_of_job varchar(20),
    status varchar(20)
);

insert into job values
(101,'Building Work','Pending'),
(102,'Road Work','Pending'),
(103,'Electrical Work','Pending'),
(104,'Painting Work','Complete'),
(105,'Repair Work','Pending');

create table job_assigned
(
worker_id int,
    job_id int,
    starting_date date,
    number_of_days int,
    primary key(worker_id,job_id),
    foreign key(worker_id)references worker(worker_id),
    foreign key(job_id)references job(job_id)
);

insert into job_assigned values
(1,101,'2026-07-05',20),
(2,101,'2026-05-05',20),
(3,101,'2026-01-15',20),
(4,101,'2026-02-15',20),
(5,101,'2026-10-05',20),
(6,101,'2011-10-05',20),
(7,101,'2011-10-05',20),
(8,101,'2011-10-05',20),
(9,101,'2011-10-05',20),
(10,101,'2011-10-05',20),

(11,101,'2011-10-05',20),
(12,101,'2011-10-05',20),
(13,101,'2011-10-05',20),
(14,101,'2011-10-05',20),
(15,101,'2011-10-05',20),
(16,101,'2011-10-05',20),
(17,101,'2011-10-05',20),
(18,101,'2011-10-05',20),
(19,101,'2011-10-05',20),
(20,101,'2011-10-05',20),

(21,102,'2010-06-15',30),
(22,102,'2010-06-15',30),
(23,102,'2010-06-15',30),
(24,103,'2026-09-28',10),
(25,103,'2026-09-30',10),
(26,104,'2026-10-05',20),
(27,104,'2026-10-15',20),
(28,105,'2026-09-25',15),
(29,105,'2026-10-21',15),
(30,105,'2026-12-12',15),

(31,101,'2011-10-05',20),
(32,101,'2011-10-05',20),
(33,101,'2011-10-05',20),
(34,101,'2011-10-05',20),
(35,101,'2011-10-05',20),
(36,101,'2011-10-05',20);

update job_assigned set starting_date='2026-09-14' where worker_id=20;
select worker_id,job_id,date_add(starting_date,interval number_of_days day)as end_date from job_assigned;

select w.worker_id,w.name,datediff(ja.starting_date,curdate())as remain_days from worker w,job_assigned ja where w.worker_id=ja.worker_id;

select concat('The fifth day of the month of ',MONTHNAME(starting_date),', ',YEAR(starting_date)) as starting_date from job_assigned;
 
update job set status = 'Complete' where job_id in(select job_id from job_assigned where starting_date like '2010%');
select * from job;

select j.* from job j,job_assigned ja where j.job_id=ja.job_id group by j.job_id having count(ja.worker_id)>=25;

select * from job where status='Complete';

select * from job_assigned where starting_date between curdate() and date_add(curdate(),interval 14 day);


