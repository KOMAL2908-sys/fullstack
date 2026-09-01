create database ques2;
use ques2;

create table student
(
rollno int primary key,
    name varchar(15) not null,
    class int not null,
    birth_date date
);

insert into student(rollno, name, class, birth_date)
values
(101, 'Aarav', 12, '1980-05-15'),
(102, 'Priya', 12, '1982-08-20'),
(103, 'Rahul', 11, '1985-03-10'),
(104, 'Neha', 12, '1982-11-25'),
(105, 'Parth', 11, '1987-07-18');

create table course
(
courseno int primary key,
    coursename varchar(50) not null,
    max_marks int not null check(max_marks >0),
    pass_marks int not null,
    check(pass_marks >0 and pass_marks <= max_marks)
);

insert into course(courseno, coursename, max_marks, pass_marks)
values
(201, 'Database Management System', 100, 40),
(202, 'Java Programming', 100, 35),
(203, 'Python Programming', 100, 30),
(204, 'Computer Networks', 100, 45),
(205, 'Data Structures', 100, 50);

create table sc
(
rollno int,
    courseno int,
    marks int not null check(marks>0 and marks<100),
    primary key(rollno,courseno),
    foreign key(rollno) references student(rollno),
    foreign key(courseno) references course(courseno)
);

insert into sc(rollno, courseno, marks)
VALUES
(101, 201, 85),
(101, 202, 78),
(102, 201, 72),
(102, 203, 88),
(103, 202, 65),
(103, 204, 74),
(104, 201, 91),
(104, 205, 83),
(105, 203, 69),
(105, 205, 76);

select s.rollno,s.name,s.class,s.birth_date from student s,course c,sc k where k.rollno=s.rollno and k.courseno=c.courseno and c.coursename='Database Management System';

SELECT s.rollno, s.name, AVG(sc.marks) AS average FROM student s, sc WHERE s.rollno = sc.rollno GROUP BY s.rollno, s.name;

SELECT * FROM course WHERE pass_marks > 30 * (SELECT AVG(max_marks) FROM course) / 100;

select * from student where birth_date like '1980%' or birth_date like '1982%';

CREATE VIEW student_course_marks AS SELECT rollno, courseno, marks FROM sc;
SELECT * FROM student_course_marks;

