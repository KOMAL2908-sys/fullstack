create database qu6;
use qu6;
Create table PUBLISHER (
    publ_id int primary key,
    publ_name varchar(50),
    contact_person varchar(50),
    contact_addr varchar(100),
    contact_phone varchar(15)
);

insert into PUBLISHER values
(1, 'Pearson', 'Ramesh Patel', 'Ahmedabad', '9876543210'),
(2, 'McGraw Hill', 'Suresh Shah', 'Mumbai', '9876543211'),
(3, 'Oxford', 'Amit Joshi', 'Delhi', '9876543212'),
(4, 'Wiley', 'Priya Mehta', 'Pune', '9876543213');

create table CATEGORY (
    cat_id int primary key,
    cat_details varchar(50),
    max_books int,
    duration int
);

insert into CATEGORY values
(1, 'Student', 3, 2),
(2, 'Faculty', 5, 5),
(3, 'Researcher', 10, 3);

create table BOOK_MASTER (
    book_id int primary key,
    bname varchar(100),
    isbn_no varchar(20),
    total_copies int,
    publ_id int,
    foreign key (publ_id)references PUBLISHER(publ_id)
);

insert into BOOK_MASTER values
(101, 'Database Management System', 'ISBN101', 5, 1),
(102, 'Data Structures', 'ISBN102', 3, 1),
(103, 'Operating System', 'ISBN103', 4, 2),
(104, 'Computer Networks', 'ISBN104', 2, 3),
(105, 'Advanced Data Analytics', 'ISBN105', 2, 1),
(106, 'Java Programming', 'ISBN106', 3, 4);

create table MEMBER (
    member_id int primary key,
    mname varchar(50),
    cat_id int,
    mem_ship_dt date,
    foreign key(cat_id)references CATEGORY(cat_id)
);

insert into  MEMBER values
(1, 'Komal', 1, '2010-01-10'),
(2, 'Rahul', 1, '2011-02-15'),
(3, 'Priya', 2, '2011-03-20'),
(4, 'Hitiksha', 2, '2011-05-12'),
(5, 'Nehal', 3, '2011-07-18');

create table ISSUE (
    ISSUE_id int primary key,
    member_id int,
    book_id int,
    ISSUE_RET char(1),
    ISSUE_RET_DT date,
	foreign key (member_id)references MEMBER(member_id),
	foreign key (book_id)references BOOK_MASTER(book_id)
);

insert  into ISSUE values
(1, 1, 101, 'I', '2011-01-10'),
(2, 2, 102, 'I', '2011-02-15'),
(3, 1, 102, 'R', '2011-03-10'),
(4, 3, 103, 'I', '2011-04-20'),
(5, 4, 105, 'I', '2011-06-15'),
(6, 5, 106, 'I', '2011-08-10'),
(7, 2, 101, 'R', '2011-09-15'),
(8, 3, 102, 'I', '2011-10-05'),
(9, 4, 105, 'R', '2011-11-20');

insert  into ISSUE values
(10, 1, 104, 'I', '2011-11-20'),
(11, 3, 104, 'I', '2011-11-20'),
(12, 2, 105, 'I', '2011-11-20'),
(13, 4, 105, 'I', '2011-11-20'),
(14, 5, 106, 'I', '2011-11-20'),
(15, 4, 106, 'I', '2011-11-20'),
(16, 4, 106, 'I', '2011-11-20');

Alter table ISSUE Add CONSTRAINT chk_issue_ret CHECK (ISSUE_RET IN ('I', 'R'));

Alter table MEMBER Add Address varchar(100);

update MEMBER SET Address = 'Kalol' where member_id = 1;

update MEMBER SET Address = 'Kadi' where member_id = 2;

update MEMBER SET Address = 'Jaipur' where member_id = 3;

update MEMBER SET Address = 'Dhabhad' where member_id = 4;

update MEMBER SET Address = 'Ramnagar' WHERE member_id = 5;

create table LIBRARY_USERS as SELECT * FROM MEMBER where  1 = 0;

SELECT DISTINCT M.* FROM MEMBER M join ISSUE I on M.member_id = I.member_id join BOOK_MASTER B
on I.book_id = B.book_id where B.bname like '%DATA%' and I.ISSUE_RET = 'I';

SELECT B.book_id,B.bname,COUNT(I.ISSUE_id) as Number_Of_Times_Issued FROM BOOK_MASTER B join ISSUE I
on B.book_id = I.book_id where I.ISSUE_RET = 'I'and YEAR(I.ISSUE_RET_DT) = 2011 GROUP BY B.book_id, B.bname having COUNT(I.ISSUE_id) <= 3;

SELECT DISTINCT B.* FROM BOOK_MASTER B join PUBLISHER P on B.publ_id = P.publ_id join  ISSUE I
on  B.book_id = I.book_id where P.publ_name = 'Pearson' and I.ISSUE_RET = 'I';

SELECT B.* FROM BOOK_MASTER B where B.total_copies=(select count(*)from ISSUE I where I.book_id=B.book_id and I.ISSUE_RET = 'I');