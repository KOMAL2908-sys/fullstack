create database q4;
use q4;

create table screen
(
screen_id varchar(5)primary key,
    location varchar(5)not null check(location='FF' or location='SF' or location='TF'),
    seating_capacity int
);

insert into screen(screen_id,location,seating_capacity)values
('S1','FF',150),
('S2','TF',200),
('S3','SF',100),
('S4','TF',175),
('S5','SF',150),
('S6','FF',300),
('S7','SF',200),
('S8','TF',275),
('S9','FF',190);


create table movie
(
movie_id int primary key,
    movie_name varchar(20)not null,
    date_of_release date
);

insert into movie(movie_id,movie_name,date_of_release)values
(101,'Dhamaal ','2020-07-01'),
(102,'double Dhamaal','2020-06-18'),
(103,'crew','2021-04-10'),
(104,'MS dhoni','2008-11-20'),
(105,'sitaraman','2009-08-23'),
(106,'Pushpa 2','2014-12-31'),
(107,'Awarapan','2010-10-10'),
(108,'Shrinivas','2009-05-17'),
(109,'Dhadak 2','2016-03-28'),
(110,'GOAT','2012-06-06');

create table current_movie
(  
screen_id varchar(5),
    movie_id int,
    date_of_arrival date,
    date_of_closure date,
check(date_of_arrival < date_of_closure),
    primary key(screen_id,movie_id),
    foreign key(screen_id)references screen(screen_id),
    foreign key(movie_id)references movie(movie_id)
);

insert into current_movie(screen_id,movie_id,date_of_arrival,date_of_closure)values
('S1',101,'2020-08-02','2022-01-10'),
('S2',102,'2020-07-25','2021-12-30'),
('S3',103,'2021-05-15','2022-10-19'),
('S4',104,'2008-12-20','2011-12-24'),
('S4',101,'2020-08-02','2022-03-10'),
('S5',102,'2020-07-25','2021-11-30'),
('S5',105,'2009-09-19','2011-12-24'),
('S6',106,'2015-02-10','2017-12-05'),
('S6',109,'2016-07-18','2017-08-11'),
('S7',107,'2010-11-10','2011-12-24'),
('S8',108,'2009-07-20','2010-05-18'),
('S9',109,'2016-06-18','2017-07-17');

select m.movie_name from movie m,current_movie c where m.movie_id = c.movie_id order by datediff(c.date_of_closure, c.date_of_arrival)desc limit 1;

select avg(datediff(date_of_closure, date_of_arrival)) as average_duration from current_movie where screen_id = 'S4';

select m.* from movie m,current_movie cm where m.movie_id=cm.movie_id and cm.date_of_closure='2011-12-24';

