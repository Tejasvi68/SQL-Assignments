--Assignment 6 

use assignment

create table emp_5
(emp_id int,
emp_name varchar(20),
department_id int,
designation varchar(20),
salary decimal(8,2),
join_date date,
manager_id int,)

create table department
(department_id int,
department_name varchar(20),
location varchar(20),
budget decimal(8,2))

INSERT INTO Department VALUES
(7,'cloud','vadodara',15000)
(1,'HR','Vadodara',15000),
(2,'IT','Ahmedabad',35000),
(3,'Finance','Surat',25000),
(4,'Sales','Rajkot',18000),
(5,'Marketing','Mumbai',40000),
(6,'Operations','Pune',22000)

INSERT INTO Emp_5 VALUES
(101,'Tejasvi',2,'Developer',8000,'2024-01-15',201),
(102,'Janvi',2,'Cloud Engineer',8500,'2023-10-20',201),
(103,'Karima',3,'Accountant',6000,'2022-05-12',202),
(104,'Arshin',1,'HR Executive',4500,'2024-02-01',203),
(105,'Vanshika',NULL,'Intern',2500,'2025-01-10',204),
(106,'Rahul',4,'Sales Executive',5000,'2023-07-08',205),
(107,'Priya',NULL,'Trainee',3000,'2025-03-15',204),
(108,'Amit',5,'Marketing Manager',9000,'2021-08-19',206),
(109,'Neha',6,'Operations Manager',7000,'2022-11-25',207),
(110,'Rohan',3,'Financial Analyst',6500,'2023-04-10',202)

--1. Display the employee name along with the name of the department they belong to. 

select* from emp_5
select*from department

select e.emp_name,d.department_name 
from emp_5 E
inner join department D
on e.department_id = d.department_id

--2. List all employees along with their department, including employees who are not currently assigned to any department.

select e.emp_name,d.department_name 
from emp_5 E
left join department D
on e.department_id = d.department_id

--3. Show all department names along with the names of employees working in them, including departments that currently have no employees. 

select d.department_name,e.emp_name 
from  department D
left join emp_5 E
on d.department_id = e.department_id

--4. Display emp_name, designation, and department_name for employees who are assigned to a valid department.

SELECT e.emp_name, e.designation, d.department_name
FROM emp_5 e
INNER JOIN Department d
ON e.department_id = d.department_id

--5. Show the department_name, location, and emp_name for every department, even if no employee currently works there. 

select d.department_name,d.location,e.emp_name 
from emp_5 e
right join department d
on d.department_id = e.department_id


--6. Display emp_name and department_name for every employee, even those without a department (show department as blank/null in that case). 

select e.emp_name,d.department_name 
from emp_5 e
left join department d
on d.department_id = e.department_id

--7. List emp_name, salary, and department_name only for employees whose department actually exists in the Departments table. 

select e.emp_name, e.salary,d.department_name 
from emp_5 e
inner join department d
on d.department_id = e.department_id

--8. Show department_name and budget along with emp_name and salary, ensuring all departments are shown even the ones without staff. 

select d.department_name, d.budget, e.emp_name,e.salary
from emp_5 e
left join department d
on d.department_id = e.department_id

--9. Display the full list of employees with their department_name, making sure no employee is left out of the result even without a department. 

select e.emp_name , d.department_name 
from emp_5 e
left join department d 
on e.department_id = d.department_id

--10. List emp_name, designation, and location of the department for employees who have a department assigned. 

select e.emp_name, e.designation,d.location 
from emp_5 e
inner join department d
on d.department_id = e.department_id

--11. Show all departments and the count-relevant employee names in them, keeping every department visible even if empty. 

select d.department_name,e.emp_name 
from emp_5 e
right join department d
on d.department_id = e.department_id

--12. Display emp_name, join_date, and department_name for employees who joined a department. 

select e.emp_name, e.join_date,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id


--13. List every department along with emp_name and salary, ensuring departments with zero employees still appear with blank employee details.

select  d.department_name,e.emp_name, e.salary
from emp_5 e
right join department d
on d.department_id = e.department_id

--14. Show emp_name and department_name for employees, and make sure every employee appears in the output regardless of department status.

select  e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id

--15. Display emp_name, department_name, and budget for employees working in departments with a budget greater than 2,000,000. 

select e.emp_name,d.department_name, d.budget
from emp_5 e
inner join department d
on d.department_id = e.department_id
where d.budget> 2000000

--16. List department_name and location for every department, along with emp_name of employees there, keeping all departments visible. 

select  d.department_name, d.location,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id


--17. Show emp_name, designation, and department_name for employees, excluding those without an assigned department. 

select e.emp_name, e.designation,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--18. Display all employees and their respective department location, including employees without a department. 


select  e.emp_name,d.location
from emp_5 e
left join department d
on d.department_id = e.department_id

--19. List department_name for all departments and emp_name of employees, ensuring unmatched departments (no staff) are still shown. 

select  d.department_name,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id

--20. Show emp_name and salary for employees along with their department_name, only where a genuine department match exists. 

select e.emp_name, e.salary,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--21. Display emp_name, manager_id, and department_name for employees who belong to some department. 


select e.emp_name, e.manager_id,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--22. List all departments with their budget and emp_name of any employees, keeping departments with no staff visible in the result. 

select  d.department_name,d.budget,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id

--23. Show emp_name for every employee together with department_name, ensuring the full employee list is retained even without a department match. 

select  e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id


--24. Display department_name, location, and emp_name only where the employee record is properly linked to a department. 

select d.department_name, d.location,e.emp_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--25. List every department along with emp_name and designation, so that departments without employees still show up with empty employee fields. 

select d.department_name, e.emp_name,e.designation
from emp_5 e
left join department d
on d.department_id = e.department_id


--26. Show emp_name, department_name, and join_date only for employees who have valid department information. 

select e.emp_name, d.department_name,e.join_date
from emp_5 e
inner join department d
on d.department_id = e.department_id

--27. Display all employees with department_name, and ensure employees having a NULL department are still part of the result. 

select  e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id

--28. List department_name and budget for all departments and the emp_name working there, making sure departments without employees are not excluded.

select  d.department_name,d.budget,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id


--29. Show emp_name and salary for employees who are linked to a department that has a budget above 3,000,000. 

select e.emp_name,e.salary
from emp_5 e
inner join department d
on d.department_id = e.department_id
where d.budget> 3000000

--30. Display the full employee list along with department_name, location, so no employee is missing from the output.


select *,d.department_name,d.location
from emp_5 e
left join department d
on d.department_id = e.department_id


--31. List all departments and emp_name of staff, ensuring departments like ones with no current employees still show in the result.

select d.department_name,e.emp_name
from emp_5 e
left join department d
on d.department_id = e.department_id


--32. Show emp_name, designation, and department_name where the department information genuinely matches between both tables. 


select e.emp_name,e.designation,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id


--33. Display department_name, budget, and emp_name for departments, keeping every department in the output even without matching employees. 


select d.department_name,d.budget,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id


--34. List emp_name and department_name for employees, retaining every single employee row even if their department is missing. 

select e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id

--35. Show emp_name, salary, and department_name only for employees whose department_id correctly matches a department record. 

select e.emp_name,e.salary,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--36. Display all department details along with any assigned employees, so unmatched departments (no employees) still appear. 

select *,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id

--37. List emp_name and department_name for employees who have a proper, existing department assigned to them.


select e.emp_name,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--38. Show every employee's emp_name and department_name, ensuring the complete employee list shows up regardless of department availability. 

select e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id

--39. Display department_name, location, and emp_name, keeping all departments in the result even those without any employee.


select d.department_name,d.location,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id

--40. List emp_name, designation, and department_name for employees, only including cases with a genuine department match. 


select e.emp_name,e.designation,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--41. Show all employees with emp_name and department_name, including those employees whose department_id is missing. 

select e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id

--42. Display department_name and emp_name for all departments, retaining every department row even if there's no employee to match. 

select d.department_name,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id

--43. List emp_name, salary, and department_name for employees, only when both employee and department data align. 

select e.emp_name,e.salary,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id

--44. Show the complete list of employees along with department_name, so that unmatched employees (no department) are not dropped. 

select e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id


--45. Display all departments along with emp_name, location, and budget, ensuring departments with no employees are still listed. 

select d.department_name,e.emp_name,d.location,d.budget
from emp_5 e
right join department d
on d.department_id = e.department_id

--46. List emp_name and department_name only for employees who are properly linked to an existing department record.

select e.emp_name,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id


--47. Show emp_name, designation, and department_name for every employee, keeping the full employee list intact even without department data. 
select e.emp_name,e.designation,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id

--48. Display department_name, budget, and emp_name for every department, making sure departments without any employee still appear in the output. 


select d.department_name,d.budget,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id

--49. List emp_name and department_name for employees where the department match is valid on both sides. 

select e.emp_name,d.department_name
from emp_5 e
inner join department d
on d.department_id = e.department_id


--50. Show all employees and all departments together with emp_name and 
--department_name, keeping every department visible even without staff, and every 
--employee visible even without a department (attempt this with two separate queries: one 
--keeping all employees, another keeping all departments).

select e.emp_name,d.department_name
from emp_5 e
left join department d
on d.department_id = e.department_id


select d.department_name,e.emp_name
from emp_5 e
right join department d
on d.department_id = e.department_id