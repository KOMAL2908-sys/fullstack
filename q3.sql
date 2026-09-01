create database q3;
use q3;

create table hostel
(
    hno varchar(10) primary key,
    hname varchar(20) not null,
    haddress varchar(30) not null,
    total_capacity int,
    warden_nm varchar(15) not null
);

insert into hostel(hno,hname,haddress,total_capacity,warden_nm)values
('H101','Samras','Ahmedabad',200,'Archanaben'),
('H102','Navkar','Navrangpura',170,'Payalben'),
('H103','Gov.Girls Hostel','Gandhinagar',220,'Hansaben'),
('H104','Chanakya','Bopal',150,'Prakashbhai'),
('H105','Boyshostel','Shela',250,'Akshaybhai');

create table room
(
    hno varchar(10) not null,
    rno int not null,
    rtype varchar(20) not null,
    location varchar(25),
    no_of_students int,
    status varchar(20),
    primary key(hno,rno),
    foreign key(hno) references hostel(hno)
);

insert into room(hno,rno,rtype,location,no_of_students,status)values
('H101',201,'single','ground floor',1,'occupied'),
('H101',202,'double','ground floor',2,'occupied'),
('H101',203,'four','first floor',0,'vacant'),
('H102',201,'single','ground floor',0,'vacant'),
('H102',202,'double','first floor',2,'occupied'),
('H102',203,'four','first floor',3,'vacant'),
('H103',301,'double','ground floor',2,'occupied'),
('H103',302,'four','first floor',0,'vacant'),
('H104',401,'double','ground floor',2,'occupied'),
('H104',402,'single','first floor',0,'vacant'),
('H105',501,'four','ground floor',0,'vacant');


create table charges
(
    hno varchar(10) not null,
    rtype varchar(20) not null,
    charges decimal(10,2),
    primary key(hno,rtype),
    foreign key(hno) references hostel(hno)
);

insert into charges(hno,rtype,charges)values
('H101','single',5000),
('H101','double',7000),
('H101','four',9000),
('H102','single',5500),
('H102','double',7500),
('H103','double',7000),
('H103','four',9000),
('H104','single',6000),
('H104','double',8000),
('H105','four',9000);


create table student
(
    sid int primary key,
    sname varchar(15) not null,
    saddr varchar(25) not null,
    faculty varchar(10) not null,
    dept varchar(25) not null,
    class int,
    hno varchar(10) not null,
    rno int not null,
    foreign key(hno,rno) references room(hno,rno)
);

insert into student(sid,sname,saddr,faculty,dept,class,hno,rno)values
(101,'rahul','ahmedabad','science','computer science',3,'H101',202),
(102,'priya','vadodara','science','computer science',2,'H101',202),
(103,'neha','surat','science','medical',3,'H102',202),
(104,'amit','rajkot','science','medical',2,'H104',401),
(105,'karan','ahmedabad','science','computer science',3,'H104',401);

create table fees
(
    sid int,
    fdate date,
    famount decimal(10,2),
    primary key(sid,fdate),
    foreign key(sid) references student(sid)
);

insert into fees(sid,fdate,famount)values
(101,'2011-06-15',3500),
(101,'2011-11-15',3500),
(102,'2011-06-20',3500),
(103,'2011-07-10',7500),
(104,'2011-06-12',8000),
(104,'2011-11-12',8000),
(105,'2011-11-20',4000);


select count(*)from room where status='vacant';
select hno,sum(no_of_students)from room where rtype='double' group by hno;
select distinct h.warden_nm,h.haddress from hostel h,student s where h.hno=s.hno and s.dept='computer science';
select distinct h.* from hostel h, room r where h.hno = r.hno and (r.rtype = 'single' or r.rtype = 'four') and r.status = 'vacant';
select count(*) from student where dept='medical';
select s.* from student s,room r,hostel h where s.hno=r.hno and s.rno=r.rno and r.rtype='double' and h.hname='chanakya';
select r.hno,r.rtype,count(*) as total_students from student s,room r where s.hno=r.hno and s.rno=r.rno group by r.hno,r.rtype;
select s.* from student s,fees f where s.sid=f.sid and f.fdate like '2011-11%';


