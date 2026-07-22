--SQL Assignment 3

use employee

insert into employee values
(109,'Sakshi','AI',75000),
(110,'Vidhi','Health',60000)

select*from employee

--1. Write a query to display each Department and the total number of employees working in that department from the Employee table.

select department, count(EID) as number_employees from employee 
group by department

--2. Write a query to find the Department, the highest salary (MAX), and the average salary (AVG) for each department.

select department, max(salary) as highest_salary, avg(salary) as avg_salary from employee 
group by department
 
 --3. Write a query to count how many employees are in each Department.

 select department, count(EID) as no_of_employees from employee
 group by department

 --4. Write a query to find the minimum salary in each Department

 select department, min(salary) as min_salary from employee 
 group by department

 --5. Write a query to show departments that have more than 2 employees
 
 select department, count(EID) as more_than_2_emp from employee 
 group by department 
 having count(EID) > 2

 --6. Write a query to show departments where the total salary payout is greater than 100,000

 select department,max(salary) as highest_salary from employee 
 group by department 
 having max(salary) > 100000

 --7. Write a query to find departments where the average salary is above 60,000

 select department, avg(salary) as avg_salary from employee 
 group by department 
 having avg(salary) > 60000

 --8. Write a query to show departments that have exactly 1 employee

 select department, count(EID) as no_of_emp from employee 
 group by department 
 having count(EID) = 1

 --9. Write a query to list all employees sorted by Salary from highest to lowest
 
 select Empname,salary as highest_lowest_salary
 from employee  
 order by salary DESC

 --10.Write a query to list all employees sorted by Ename in alphabetical order
   
   select Empname 
   from employee
   order by Empname 

   --11.Write a query to list all employees sorted by Department alphabetically, and then by Ename alphabetically
   
   SELECT Department
FROM employee 
ORDER BY Department

 SELECT Empname 
FROM employee 
ORDER BY Empname 