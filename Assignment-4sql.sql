--Assignment 5

create database CompanyDB
use CompanyDB

create table Employee 
(EmpID int,
FirstName Varchar(20),
LastName Varchar(20),
Department Varchar(20),
Designation Varchar(20),
Salary Money,
City Varchar(20),
Gender Char(1),
JoiningDate DATE,
Age Int)

drop table employee
insert  into Employee values
(1,'Tejasvi','Panoli','IT','AIEnginer',100000,'Vadodara','F','2026-01-01',21),
(2,'asvi','Pandya','HR','Manager',80000,'Vadodara','F','2026-01-10',23)

--3. Add a new column Email to the Employee table.

 alter table Employee
 add Email Varchar(20) 

 --4. Modify the Email column to increase its size.
  
  alter table Employee 
  alter column Email Varchar(50)

--5. Rename the column City to Location.
 
 sp_rename 'Employee.City' , 'Location'


 --6. Rename the table Employee to EmployeeDetails and then rename it back to Employee.

 sp_rename 'Employee' , 'EmployeeDetails'

 select * from EmployeeDetails

 sp_rename 'EmployeeDetails' , 'Employee'

 select * from Employee

 --7. Drop the Email column from the Employee table.

 alter table Employee 
 drop column Email

   

 --8. Write a query to check the structure (columns and data types) of the Employee table.

 sp_help 'Employee'


 --9. Make EmpID column the Primary Key of the Employee table.


 alter table Employee 
 add constraint primary_key PRIMARY KEY(EmpID)  
  
   alter table Employee 
 alter column EMPID INT NOT NULL
 

 --10. Add a NOT NULL constraint on the FirstName column.

 alter table Employee
 alter column FirstName Varchar(20) NOT NULL


 --11. Add a UNIQUE constraint on the column to ensure no two employees have the same email (create a new column Email and apply the constraint).

 alter table Employee
 add Email Varchar(50) 

 alter table Employee 
 add constraint Unique_Email Unique(Email)

 update Employee 
 SET Email = 'tejasvipanoli@gmail.com'
 where EMPID = 1

 --12. Add a DEFAULT constraint on the Department column so that if no value is provided, it should be set as 'General'.

 Alter table Employee
 add constraint Default_DEPTT Default'General' for Department

 --13. Add a CHECK constraint on the Salary column so that salary cannot be less than 10,000.

 alter table Employee
 add constraint check_salary CHECK(Salary >= 10000)

 --14. Add a CHECK constraint on the Age column so that age must be between 18 and 60.

 alter table Employee 
 add constraint age_check CHECK(Age between 18 and 60)

 --15. Remove the CHECK constraint applied on the Salary column.

 alter table Employee 
 Drop Constraint check_salary

 --16. Add a FOREIGN KEY unrelated simple self-constraint task: add a Manager_EmpID column and apply a CHECK constraint so it cannot be equal to EmpID itself.

 alter table Employee
add Manager_EmpID INT

alter table Employee
add constraint FK_Manager
foreign key (Manager_EmpID)
references Employee(EmpID)

alter table Employee
add constraint CHK_Manager
check (Manager_EmpID <> EmpID OR Manager_EmpID IS NULL)

 --17. Insert 15 records into the Employee table with different departments, cities, and salaries.


 insert into Employee values 
 (3,'Rohit','Sharma','IT','Executive',60000,'Vadodara','M','2026-03-10',24,'rohit@gmail.com'),
 (4,'Mohit','Kumar','Sales','Manager',70000,'Vadodara','M','2026-02-1',25,'mohit@gmail.com'),
 (5,'Nisha','Patel','HR','Manager',80000,'Delhi','F','2026-03-10',30,'nisha@gmail.com'),
 (6,'Nandini','Mistry','Finance','Analyst',40000,'Vadodara','F','2026-01-01',20,'nandi@gmail.com'),
 (7,'Karima','Chauhan','IT','Manager',30000,'Delhi','F','2026-02-10',35,'karima@gmail.com'),
 (8,'Arshin','Chauhan','HR','Manager',120000,'Pune','F','2026-04-05',40,'arshin@gmail.com'),
 (9,'Vanshika','Salekar','Finance','Manager',20000,'Delhi','F','2026-01-09',45,'vans@gmail.com'),
 (10,'Izma','Shaikh','Finance','Manager',10000,'Mumbai','F','2026-03-05',40,'izma@gmail.com'),
 (11,'Sakshi','Nayak','HR','Manager',60000,'Mumbai','F','2026-05-09',30,'sakshi@gmail.com'),
 (12,'Vidhi','Patel','IT','Manager',70000,'Mumbai','F','2026-04-08',25,'vidhi@gmail.com'),
 (13,'Zeel','Patel','Sales','Manager',40000,'Mumbai','M','2026-04-01',24,'zeel@gmail.com'),
 (14,'Gracy','Chauhan','Finance','Manager',30000,'Delhi','F','2026-06-08',23,'gracy@gmail.com'),
 (15,'Miral','Rajput','Finance','Manager',80000,'Pune','F','2026-02-02',22,'miral@gmail.com'),
 (16,'Kunal','Singh','IT','Manager',10000,'Pune','M','2026-05-05',20,'kunal@gmail.com'),
 (17,'Nakul','Mahajan','Sales','Manager',50000,'Pune','M','2026-02-03',26,'nakul@gmail.com'),
 (18,'Vrunda','Mahajan','Sales','Manager',25000,'Vadodara','F','2026-01-05',30,'vrunda@gmail.com')

 select * from employee

 update Employee 
 SET Email = 'asvi@gmail.com'
 where EMPID = 2 

 --18. Insert a new employee record without specifying the Department (to check the DEFAULT constraint). 

 insert into Employee (EmpId,FirstName,LastName,Designation,Salary,Location,Gender,JoiningDate,Age,Email) values 
 (19,'Meet','Sharma','Executive',60000,'Vadodara','M','2026-03-10',24,'meet@gmail.com')

--19. Update the salary of all employees working in the IT department by increasing it by 10%.

update Employee 
SET Salary = Salary* 1.10
where department = 'IT'

--20. Update the Designation of an employee whose EmpID is 5 to 'Senior Executive'.

update employee 
set Designation = 'Senior Executive'
where empid = '5'

 select * from employee

 --21. Delete the record of an employee whose EmpID is 10. 

 delete  from employee 
 where empid = 10

 --22. Delete all employees whose Salary is less than 15,000. 

 delete from employee 
 where salary <15000

 --23. Update the City of all employees from 'Mumbai' to 'Pune'.

 update employee 
 set Location = 'Pune' 
 where Location = 'Mumbai'

 select * from employee

 --24. Insert a record and intentionally leave FirstName blank to check if the NOT NULL constraint blocks it.

 insert into Employee (EmpId,LastName,Department,Designation,Salary,Location,Gender,JoiningDate,Age,Email) values 
 (20,'Sharma','HR','Manager',60000,'Vadodara','M','2026-03-10',24,'user@gmail.com')

 --Msg 515, Level 16, State 2, Line 178 Cannot insert the value NULL into column 'FirstName', table 'CompanyDB.dbo.Employee'; column does not allow nulls. INSERT fails.

 --25. Write a query to display all the records from the Employee table. 

 select * from employee

 --26. Write a query to display FirstName, LastName, and Salary of all employees. 

 select FirstName,LastName,Salary from employee

 --27. Write a query to display the details of employees working in the 'HR' department. 

 select * from employee 
 where department = 'HR'

 --28. Write a query to display all distinct Department names from the table.

 select DISTINCT Department from employee

 --29. Write a query to display the total number of employees in the table. 

 select count(empid) from employee

 --30. Write a query to display FirstName and Salary and rename the Salary column as MonthlySalary using an alias. 

 select FirstName, Salary as MonthlySalary from employee

 --31. Write a query to display all employee details whose Gender is 'F'. 

 select * from employee 
 where Gender = 'F'

 --32. Write a query to display the top 5 highest paid employees. 

SELECT TOP 5 *
FROM Employee
ORDER BY Salary DESC


 --33. Display all employees whose Salary is greater than 30,000 (comparison operator). 
  
  select * from employee 
  where salary >30000

  --34. Display all employees whose Department is 'IT' AND Salary is greater than 25,000 (logical operator).
  
  Select * from employee 
  where department = 'IT' AND Salary >25000

  --35. Display all employees whose Department is 'HR' OR 'Finance'. 

 select * from employee 
 where department = 'HR' OR Department= 'Finance'

 --36. Display all employees whose Salary is BETWEEN 20,000 and 40,000.
 
 select * from employee
 where salary between 20000 AND 40000

 --37. Display all employees whose City IN ('Delhi', 'Mumbai', 'Pune'). 

 SELECT * FROM  EMPLOYEE 
 where Location IN('Delhi','Mumbai','Pune')

 --38. Display all employees whose FirstName LIKE starts with 'A'. 

 select FirstName from employee 
 where FirstName LIKE 'A%'

 --39. Display all employees whose FirstName LIKE ends with 'a'. 

 select FirstName from employee
 where FirstName LIKE '%a'


 --40. Display all employees whose Department is NOT 'Sales' (NOT operator). 

 select * from employee 
 where NOT  department= 'Sales'

 --41. Display the total number of employees in each department. 
 
 select Department, count(empid) as no_of_emp from employee 
 group by department

 --42. Display the average salary of employees department-wise. 
 
 select Department, avg(salary) as avg_salary from employee 
 group by department

 --43. Display the maximum salary in each department. 
  
  select Department, max(salary) as max_salary from employee 
 group by department


 --44. Display the minimum salary city-wise. 

 select location, min(salary) as min_salary from employee 
 group by location

 --45. Display the total salary paid, grouped by Designation. 

  SELECT Designation, sum(Salary) AS total_salary
from Employee
group by Designation

--46. Display departments having more than 3 employees. 
 
 SELECT Department , Count(EmpID) as emp
FROM Employee
GROUP BY Department
HAVING COUNT(EmpID) > 3

--47. Display departments whose average salary is greater than 30,000. 
 

 select department, avg(salary) as avg_salary from employee 
 group by department 
 having avg(salary) > 30000 


 --48. Display cities having a total employee count greater than 2. 

 select location,count(empid) as no_of_emp 
 from employee 
 group by location 
 having count(empid) > 2

 --49. Display all employee records sorted by Salary in descending order. 
 
 select *from Employee
order by Salary DESC

--50. Display all employee records sorted by Department (ascending) and then by Salary (descending).

SELECT *
FROM Employee
ORDER BY Department ASC 

SELECT *
FROM Employee
ORDER BY Salary DESC