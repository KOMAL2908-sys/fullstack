create database hostel;
use hostel;
create table HOSTEL
(
   Hno int primary key,
   Hname varchar(20)not null,
   Haddress varchar(50),
   Total_Capacity int,
   Warden_Nm varchar(30)
);
insert into HOSTEL (Hno, Hname, Haddress,
Total_Capacity, Warden_Nm)
values
(1,'samars girls hostel','amdabad',100,'payalben'),
(2,'sc hostel','ranip',200,'geetaben'),
(3,'samars boys hostel','amdabad',300,'hitishaben');

   













HOSTEL (Hno, Hname, Haddress,
Total_Capacity, Warden_Nm)
ROOM (Hno, Rno, Rtype, Location, No_Of_Students,
Status)
CHARGES (Hno, Rtype, Charges)
STUDENT (Sid, Sname, Saddr, Faculty, Dept, Class, Hno,
Rno)
FEES (Sid, Fdate, Famount)
The STATUS field tells us whether the room is occupied or
vacant. The charges represent the term fees to be paid
half yearly. A student can pay either the annual fees at
one time or the half yearly fees twice a year.
Create the above five tables along with key constraints.
Write an Insert script for insertion of rows with substitution
variables and insert appropriate data.
Display the total number of rooms that are presently vacant.
Display the number of students who are staying in ‘double’
seated room for each hostel.
Display the warden’s name and hostel address of students of
‘Computer Science’ Department.
Display the hostel details where single seated or four-seated
rooms are vacant.
Count the total number of ‘medical’ students who live in the
hostel.
List details about students who are staying in the double-
seated rooms of “Chanakya” Hostel.
Display the total number of students staying in each room
type of each hostel.
. Display details about students who have paid the fees in the
month of November 2011.