--Assignment 5

--1. Create a database for the college records. 

create database CollegeDB

use CollegeDB

--2. Create the Department table. 

create table Department
(
DepartmentID int,
DepartmentName Varchar(30)
)

--3. Create the Student table with all required columns. 

create table Student
(
RollNo int,
StudentName Varchar(30),
Course Varchar(30),
Marks int,
City Varchar(30),
Gender Char(1),
Age int,
AdmissionDate Date,
Fee Money,
DepartmentID int
)

--4. Add a new column to the Student table to store the student's email address. 

alter table Student
add Email Varchar(30)

--5. Modify the data type/size of the email column you just added. 

alter table Student
alter column Email Varchar(50)

--6. Rename the newly added email column to something more suitable. 

sp_rename 'Student.Email','StudentEmail'


--7. Drop the email column from the Student table. 

alter table Student
drop column StudentEmail


--8. Rename the Student table to StudentRecords and then rename it back to Student. 

sp_rename 'Student','StudentRecords'

select * from StudentRecords

sp_rename 'StudentRecords','Student'

select * from Student


--9. Write a query to view the complete structure of the Student table. 

sp_help 'Student'


--10. Write a query to view the complete structure of the Department table. 

sp_help 'Department'


--11. Truncate all the data from the Department table and recreate it. 

truncate table Department

drop table Department

create table Department
(
DepartmentID int,
DepartmentName Varchar(30)
)

--12. Drop the Department table and create it again with the same structure. 

drop table Department

create table Department
(
DepartmentID int,
DepartmentName Varchar(30)
)

--13. Set the primary key on the Department table.
alter table Department
alter column DepartmentID int NOT NULL

alter table Department
add constraint primary_key primary key(DepartmentID)

--14. Set the primary key on the Student table. 

alter table Student
alter column RollNo int NOT NULL

alter table Student
add constraint primary_key_student primary key(RollNo)


--15. Add a foreign key on the Student table that references the Department table. 

alter table Student
add constraint FK_Department foreign key (DepartmentID) references Department(DepartmentID)

--16. Try inserting a student record with a department value that does not exist in the Department table and observe the result. 

insert into Student values
(1,'Tejasvi','Computer Science',85,'Vadodara','F',21,'2026-01-10',25000,10)

--17. Apply a NOT NULL constraint on the student's name column. 

alter table Student
alter column StudentName Varchar(30) NOT NULL

--18. Apply a NOT NULL constraint on the course column. 

alter table Student
alter column Course Varchar(30) NOT NULL


--19. Apply a UNIQUE constraint on a column that stores each student's roll number. 


alter table Student
add constraint Unique_RollNo Unique(RollNo)

--20. Apply a UNIQUE constraint on the email column (add the column again if you had dropped it earlier).

alter table Student
add Email Varchar(50)

alter table Student
add constraint Unique_Email Unique(Email)


--21. Apply a DEFAULT constraint on the city column with a default value of your choice. 

alter table Student
add constraint Default_City Default 'Vadodara' for City


--22. Apply a DEFAULT constraint on the fee column with a default value. 


alter table Student
add constraint Default_Fee Default 20000 for Fee

--23. Apply a CHECK constraint on the marks column so that marks cannot be negative or greater than 100. 

alter table Student
add constraint check_marks CHECK(Marks between 0 and 100)

--24. Apply a CHECK constraint on the age column so that age must be greater than or equal to 15.

alter table Student
add constraint check_age CHECK(Age >= 15)


--25. Apply a CHECK constraint on the gender column so that only 'M' or 'F' can be entered. 

alter table Student
add constraint check_gender CHECK(Gender IN('M','F'))


--26. Remove the CHECK constraint applied on the age column. 

alter table Student
drop constraint check_age

--27. Remove the UNIQUE constraint applied on the roll number column. 

alter table Student
drop constraint Unique_RollNo


--28. Remove the DEFAULT constraint applied on the fee column. 


alter table Student
drop constraint Default_Fee


--29. Remove the foreign key constraint from the Student table. 

alter table Student
drop constraint FK_Department


--30. Add the foreign key constraint back to the Student table. 

alter table Student
add constraint FK_Department foreign key (DepartmentID) references Department(DepartmentID)

--31. Remove the primary key from the Department table and then reapply it. 

alter table Student
drop constraint FK_Department

alter table Department
drop constraint primary_key

alter table Department
alter column DepartmentID int NOT NULL

alter table Department
add constraint primary_key primary key(DepartmentID)

alter table Student
add constraint FK_Department foreign key (DepartmentID) references Department(DepartmentID)

--32. Try deleting a department from the Department table that is still referenced by a student and observe the result. 

delete from Department
where DepartmentID = 1

select * from student

--33. Insert 5 records into the Department table. 

insert into Department values
(1,'Computer Science'),
(2,'Commerce'),
(3,'Arts'),
(4,'Management'),
(5,'Engineering')

--34. Insert 20 records into the Student table with varied courses, cities, marks, and fees. 

insert into Student values
(101,'Tejasvi','Computer Science',99,'Vadodara','F',21,'2025-06-10',25000,1,'tejasvi@gmail.com'),
(102,'Rohan','Commerce',72,'Ahmedabad','M',19,'2025-06-12',18000,2,'rohan@gmail.com'),
(103,'Sneha','Arts',68,'Surat','F',20,'2025-06-15',15000,3,'sneha@gmail.com'),
(104,'Aman','Computer Science',91,'Rajkot','M',22,'2025-06-18',28000,1,'aman@gmail.com'),
(105,'Priya','Management',76,'Vadodara','F',19,'2025-06-20',22000,4,'priya@gmail.com'),
(106,'Karan','Engineering',88,'Ahmedabad','M',21,'2025-06-22',30000,5,'karan@gmail.com'),
(107,'Sanjay','Computer Science',95,'Delhi','M',20,'2025-06-24',27000,1,'sanjay@gmail.com'),
(108,'Neha','Commerce',63,'Jaipur','F',18,'2025-06-25',17000,2,'neha@gmail.com'),
(109,'Riya','Arts',55,'Mumbai','F',19,'2025-06-27',14000,3,'riya@gmail.com'),
(110,'Harsh','Engineering',82,'Pune','M',22,'2025-06-29',32000,5,'harsh@gmail.com'),
(111,'Sohan','Computer Science',74,'Delhi','M',20,'2025-07-01',26000,1,'sohan@gmail.com'),
(112,'Anjali','Management',81,'Ahmedabad','F',21,'2025-07-02',23000,4,'anjali@gmail.com'),
(113,'Mehul','Commerce',69,'Vadodara','M',18,'2025-07-03',19000,2,'mehul@gmail.com'),
(114,'Simran','Arts',92,'Jaipur','F',20,'2025-07-05',16000,3,'simran@gmail.com'),
(115,'Devi','Engineering',79,'Rajkot','M',21,'2025-07-06',31000,5,'devi@gmail.com'),
(116,'Nisha','Computer Science',86,'Surat','F',19,'2025-07-07',25500,1,'nisha@gmail.com'),
(117,'Rahul','Management',71,'Delhi','M',22,'2025-07-08',24000,4,'rahul@gmail.com'),
(118,'Pooja','Commerce',84,'Ahmedabad','F',20,'2025-07-09',21000,2,'pooja@gmail.com'),
(119,'Vivek','Engineering',67,'Vadodara','M',21,'2025-07-10',29500,5,'vivek@gmail.com'),
(120,'Shreya','Computer Science',98,'Mumbai','F',19,'2025-07-11',27500,1,'shreya@gmail.com')

--35. Insert a record into the Student table without providing a value for the city column,  to check the DEFAULT constraint.

insert into Student (RollNo,StudentName,Course,Marks,Gender,Age,AdmissionDate,Fee,DepartmentID,Email) values
(121,'Nitin','Commerce',75,'M',20,'2025-07-12',20000,2,'nitin@gmail.com')

--36. Insert a record into the Student table without providing a value for the fee column, to check the DEFAULT constraint. 

insert into Student (RollNo,StudentName,Course,Marks,City,Gender,Age,AdmissionDate,DepartmentID,Email) values
(122,'Rakesh','Engineering',80,'Surat','M',21,'2025-07-13',5,'rakesh@gmail.com')

--37. Update the marks of a student whose roll number is a specific value, increasing it by 5. 

update Student
set Marks = Marks + 5
where RollNo = 119

--38. Update the fee amount of all students belonging to a particular course. 

update Student
set Fee = Fee + 2000
where Course = 'Computer Science'

--39. Update the city of a student from one city to another. 

update Student
set City = 'Surat'
where RollNo = 102

--40. Update the department of a student to a different valid department. 

update Student
set DepartmentID = 4
where RollNo = 103

--41. Delete the record of a student with a specific roll number. 

delete from Student
where RollNo = 120

--42. Delete all students whose marks are less than 35. 

delete from Student
where Marks < 35

--43. Delete all students belonging to a particular city. 

delete from Student
where City = 'Delhi'

--44. Insert a record leaving the student name blank and check whether the NOT NULL constraint blocks it. 

insert into Student (RollNo,Course,Marks,City,Gender,Age,AdmissionDate,Fee,DepartmentID,Email) values
(123,'Arts',70,'Vadodara','F',20,'2025-07-14',15000,3,'blank@gmail.com')

--45. Insert a record with a duplicate roll number and check whether the UNIQUE constraint blocks it.

insert into Student values
(101,'Ajay','Commerce',75,'Surat','M',20,'2025-07-15',18000,2,'ajay@gmail.com')

--46. Insert a record with age less than the allowed minimum and check whether the CHECK constraint blocks it. 

insert into Student values
(124,'Ravi','Engineering',72,'Ahmedabad','M',14,'2025-07-16',25000,5,'ravi@gmail.com')

--47. Update the marks of a student to a value greater than 100 and check whether the CHECK constraint blocks it.

update Student
set Marks = 110
where RollNo = 101

--48. Display all students whose marks are greater than 75. 

select *from Student
where Marks > 75

--49. Display all students whose fee is less than or equal to 20,000. 


select *from Student
where Fee <= 20000

--50. Display all students whose age is not equal to 18. 

select * from Student
where Age <> 18

--51. Display all students belonging to the 'Computer Science' course AND having marks greater than 60. 

select * from Student
where Course = 'Computer Science'and Marks > 60

--52. Display all students belonging to the 'Computer Science' course OR the 'Commerce' course. 

select *from Student
where Course = 'Computer Science'or Course = 'Commerce'

--53. Display all students whose marks are BETWEEN 50 and 90. 

select * from Student
where Marks between 50 and 90

--54. Display all students whose fee is BETWEEN 10,000 and 30,000. 

select * from Student
where Fee between 10000 and 30000

--55. Display all students whose city is IN ('Delhi', 'Jaipur', 'Ahmedabad'). 

select * from Student
where City IN('Delhi','Jaipur','Ahmedabad')

--56. Display all students whose course is NOT IN ('Arts', 'Commerce'). 

select * from Student
where Course NOT IN('Arts','Commerce')

--57. Display all students whose name starts with the letter 'S' using the LIKE operator. 

select * from Student
where StudentName LIKE 'S%'

--58. Display all students whose name ends with the letter 'n' using the LIKE operator. 

select * from Student
where StudentName LIKE '%n'

--59. Display all students whose name contains the substring 'an' anywhere in it. 

select * from Student
where StudentName LIKE '%an%'

--60. Display all students whose gender is 'F' and marks are greater than 80. 

select * from Student
where Gender = 'F' and Marks > 80

--61. Display all students whose department value IS NULL (if any).

select * from Student
where DepartmentID IS NULL

--62. Display all students whose department value IS NOT NULL. 
 
 select * from Student
where DepartmentID IS NOT NULL

--63. Find the total number of students using COUNT. 

select COUNT(*) as Total_Students
from Student

--64. Find the total number of students who belong to the 'Computer Science' course. 

select COUNT(*) as Total_Students from Student
where Course = 'Computer Science'

--65. Find the total fee collected from all students using SUM. 

select SUM(Fee) as Total_Fee
from Student


--66. Find the total fee collected from students of a specific course. 

select SUM(Fee) as Total_Fee from Student
where Course = 'Computer Science'

--67. Find the average marks of all students using AVG. 

select AVG(Marks) as Average_Marks from Student

--68. Find the average fee paid by students belonging to a specific city. 

select AVG(Fee) as Average_Fee from Student
where City = 'Vadodara'


--69. Find the highest marks scored by any student using MAX. 

select MAX(Marks) as Highest_Marks
from Student

--70. Find the lowest marks scored by any student using MIN. 

select MIN(Marks) as Lowest_Marks
from Student

--71. Find the highest fee paid by any student. 

select MAX(Fee) as Highest_Fee
from Student

--72. Find the lowest fee paid by any student. 

select MIN(Fee) as Lowest_Fee
from Student

--73. Find the average age of all students. 

select AVG(Age) as Average_Age
from Student

--74. Find the total number of distinct courses offered, using COUNT with DISTINCT. 

select COUNT(DISTINCT Course) as Total_Courses
from Student

--75. Find the total number of distinct cities the students belong to. 

select COUNT(DISTINCT City) as Total_Cities
from Student

--76. Find the maximum age among all students. 

select MAX(Age) as Maximum_Age
from Student

--77. Find the minimum age among all students. 

select MIN(Age) as Minimum_Age
from Student

--78. Find the sum of marks of all students combined. 

select SUM(Marks) as Total_Marks
from Student

--79. Find the average marks of only the female students. 

select AVG(Marks) as Average_Marks
from Student
where Gender = 'F'

--80. Find the count of students who scored more than 90 marks. 

select COUNT(*) as Total_Students
from Student
where Marks > 90

--81. Display the total number of students in each course, using GROUP BY. 

select Course, COUNT(*) as Total_Students
from Student
group by Course

--82. Display the average marks of students, grouped by course. 

select Course, AVG(Marks) as Average_Marks
from Student
group by Course

--83. Display the total fee collected, grouped by department. 

select DepartmentID, SUM(Fee) as Total_Fee
from Student
group by DepartmentID

--84. Display the maximum marks scored, grouped by city. 

select City, MAX(Marks) as Highest_Marks
from Student
group by City

--85. Display the minimum age, grouped by gender. 

select Gender, MIN(Age) as Minimum_Age
from Student
group by Gender

--86. Display the count of students, grouped by city. 
 
 select City, COUNT(*) as Total_Students
from Student
group by City

--87. Display the average fee, grouped by course and city together. 

select Course, City, AVG(Fee) as Average_Fee
from Student
group by Course, City

--88. Display the sum of marks, grouped by department. 

select DepartmentID, SUM(Marks) as Total_Marks
from Student
group by DepartmentID

--89. Display courses having more than 5 students enrolled, using HAVING. 

select Course,COUNT(*)
from Student
group by Course
having COUNT(*) > 5

--90. Display cities having an average fee greater than 15,000, using HAVING. 

select City,AVG(Fee)
from Student
group by City
having AVG(Fee) > 15000

--91. Display departments having a total student count greater than 3, using HAVING. 

select DepartmentID,COUNT(*)
from Student
group by DepartmentID
having COUNT(*) > 3

--92. Display courses having an average marks greater than 70, using HAVING. 

select Course,AVG(Marks)
from Student
group by Course
having AVG(Marks) > 70

--93. Display genders having a maximum marks value greater than 95, using HAVING. 

select Gender,MAX(Marks)
from Student
group by Gender
having MAX(Marks) > 95

--94. Display all student records sorted by marks in descending order, using ORDER BY. 

select * from Student
order by Marks DESC

--95. Display all student records sorted by fee in ascending order. 

select * from Student
order by Fee ASC

--96. Display all student records sorted by course (ascending) and then marks (descending).

select * from Student
order by Course ASC, Marks DESC

--97. Display all student records sorted by admission date, showing the most recently  admitted students first.

select * from Student
order by AdmissionDate DESC

--98. Display the top 10 students with the highest marks, using ORDER BY along with a row-limiting clause. 

select TOP 10 * from Student
order by Marks DESC

--99. Display all distinct courses sorted alphabetically. 

select DISTINCT Course from Student
order by Course ASC

--100. Display department-wise student count sorted from highest to lowest count, combining GROUP BY and ORDER BY. 

select DepartmentID, COUNT(*) as Total_Students
from Student
group by DepartmentID
order by Total_Students DESC