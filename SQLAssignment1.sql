Create database employee
use employee

--1) Execute a literal select statement that returns your name. 

select 'Tejasvi' + '' + 'Panoli'

--2) Write the literal select statement that evaluates the product of 7 and 4. 

select 7*4

--3) Write the literal select statement that takes the difference of 7 and 4 then multiplies that difference by 8. 
select (7-4)*8

--4) Write a literal select statement that returns the phrase “Brewster’s SQL Training Class”. (Hint: note the single apostrophe in the string).

select 'Brewster''s' + ' ' + 'SQL' + ' ' + 'Training' + ' ' + 'Class'

--5) Execute a literal SELECT statement that returns the phrase “Day 1 of Training” in one column and the result of 5*3 in another column.   

select 'Day' +' ' + '1' + ' ' + 'Training' , 5*3 

--Insert/Update/Delete 
--1. Insert a new employee record with all details provided directly.

Create table employee
(EID INT,
Empname Varchar (20),
Department Varchar(30),
Salary Money)

select * from employee

Insert into employee values
(101,'Tejasvi','AI',80000),
(102,'Janvi','Cloud',50000),
(103,'Karima','Finance',50000),
(104,'Arshin','HR',45000),
(105,'Vanshika','HR',20000)

--2. Add multiple new team members to the HR department at once. 

Insert into employee (EID, Empname, Department, Salary)  values
(106,'Kar','HR',50000),
(107,'Ars','HR',45000)

--3. Register an employee who hasn't been assigned a salary yet. 
insert into employee (EID, Empname, Department) values
(108,'Kash','Finance')

--4. Update the salary to 85,000 for everyone working in the 'Cloud' department. 
update employee
Set Salary = 85000
Where Department = 'Cloud'

--5. Change both the department and salary for a specific employee by name. 
update employee
Set Salary = 90000 , Department = 'AI'
Where Empname = 'Tejasvi'

--6. Give a flat 10% appraisal boost to employee working in AI department. 
update employee
SET Salary = Salary*1.10
where Department =  'AI'


--7. Assign an initial entry-level salary of 30,000 to anyone whose salary column is completely blank (NULL).
update employee
SET Salary = 30000
where Salary is NULL

--8. Remove a specific employee from the system using their unique ID. 
delete from employee
where EID = 107

--9. Remove all records belonging to a department that has been completely shut down.
Insert into employee (EID, Empname, Department, Salary)  values
(111,'Karthik','BA',18000)

DELETE FROM employee
WHERE Department = 'BA';

--10. Drop records of any employee earning less than 20,000 in the Finance division. 
Insert into employee (EID, Empname, Department, Salary)  values
(109,'Kar','Finance',18000),
(110,'Ars','Finance',15000)

delete from employee
where Salary < 20000 AND Department = 'Finance'

select * from employee


