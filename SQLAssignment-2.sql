create database Assignment

use Assignment

create table Employee
(EmployeeID int,
Name Varchar(25),
Department Varchar(30),
Salary Money,
Bonus Money,
Experience int,
City varchar(30))


insert into Employee values
(101, 'Mohit','IT', 45000,5000,4,'Mumbai'),
(102, 'Rohit','IT', 40000,2000,3,'Mumbai'),
(103, 'Nandini','Finance', 5000,5000,1,'Delhi'),
(104, 'Nandi','HR', 45000,3000,3,'Ahmedabad'),
(105, 'Rakhi','IT', 80000,5000,6,'Mumbai'),
(106, 'Nisha','IT', 45000,5000,4,'Delhi')

--1. Write a query to display all employees whose salary is greater than 50,000. 

select * from Employee
where Salary > 50000

--2. Retrieve employees who work in the IT department and have more than 5 years of experience. 

select * from Employee 
where Department = 'IT' AND Experience > 5

--3. Write a query to display employees whose salary is between 45,000 and 60,000. 

select * from Employee 
where Salary between 45000 AND 60000

--4. Display employees whose city is either Mumbai or Delhi.

select * from Employee 
where city = 'Mumbai' or city = 'Delhi'

--5. Write a query to display employee name along with their annual income 
 
 select name, (Salary+Bonus) as AnnualIncome from employee 
  
--6. Find employees whose name starts with the letter 'A'.

insert into Employee values
(107, 'Arshin','HR', 55000,2000,3,'Vadodara')

 Select * from employee
 where name like 'A%'
  
--7. Find the highest salary among all employees.

select Max(Salary) from Employee

--8. Find the total bonus paid to employees in the IT department.

 select sum(bonus) 
 from Employee
 where Department = 'IT' 

 --9. Display the minimum and maximum experience of employees. 

 select Min(Experience) as MinimumExperience,
 max(Experience) as MaximumExperience
 from employee
 
 --10. Count the number of employees in each department.
 
  select department, Count(EmployeeID) from Employee
  group by department

  --11. Find the total bonus paid to employees in the IT department. 
   select sum(bonus) 
 from Employee
 where Department = 'IT'

 --12. Write an SQL statement to add a new column named Email of type VARCHAR(100) to the Employees table. 

 alter table employee 
 add Email varchar(100)

 --13. Write an SQL statement to modify the Salary column so that it becomes DECIMAL(10,2). 

 Alter table employee
alter column Salary decimal(10,2)

--14. Write an SQL statement to drop the Bonus column from the Employees table. 

ALter table employee
drop column Bonus