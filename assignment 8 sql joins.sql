create database Practice

use practice

CREATE TABLE Department
(
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
)

CREATE TABLE Employee
(
    EID INT PRIMARY KEY,
    EName VARCHAR(50),
    DOJ DATE,
    DeptID INT,
    ManagerID INT,

    FOREIGN KEY (DeptID) REFERENCES Department(DeptID),
    FOREIGN KEY (ManagerID) REFERENCES Employee(EID)
)

CREATE TABLE Salary
(
    SalaryID INT PRIMARY KEY,
    EID INT,
    BasicSalary DECIMAL(10,2),
    Bonus DECIMAL(10,2),
    FOREIGN KEY (EID) REFERENCES Employee(EID)
)

INSERT INTO Department VALUES
(101, 'HR', 'Vadodara'),
(102, 'IT', 'Mumbai'),
(103, 'Sales', 'Ahmedabad'),
(104, 'Finance', 'Vadodara'),
(105, 'Marketing', 'Pune'),
(106, 'Operations', 'Surat'),
(107, 'Support', 'Mumbai'),
(108, 'Research', 'Delhi')

INSERT INTO Employee VALUES
(1, 'Amit', '2020-01-15', 101, NULL),
(2, 'Neha', '2021-03-20', 102, 1),
(3, 'Rahul', '2019-07-10', 102, 1),
(4, 'Priya', '2022-05-18', 103, 3),
(5, 'Karan', '2020-09-25', 104, 1),
(6, 'Sneha', '2023-01-12', 104, 5),
(7, 'Rohit', '2018-11-30', 105, 1),
(8, 'Pooja', '2021-08-14', NULL, 1),
(9, 'Vikas', '2022-12-05', 102, 2),
(10, 'Anjali', '2020-06-22', 101, 1),
(11, 'Manish', '2019-02-28', 107, 1),
(12, 'Komal', '2023-04-10', NULL, NULL)

INSERT INTO Salary VALUES
(1001, 1, 70000, 10000),
(1002, 2, 55000, 5000),
(1003, 3, 65000, 8000),
(1004, 4, 38000, 2000),
(1005, 5, 60000, 7000),
(1006, 6, 45000, 3000),
(1007, 7, 52000, 4000),
(1008, 9, 75000, 12000),
(1009, 10, 48000, 5000),
(1010, 11, 42000, 3500)

select * from department
select * from employee 
select * from salary 

-- 1 Write a query to calculate the total compensation paid (BasicSalary + Bonus) across all
--payouts for each department. Display the DeptName, Location, and the total expenditure
--aliased as TotalExpenditure.

select d.DeptName, d.Location,sum(s.BasicSalary + s.Bonus) as TotalExpenditure
from Department d
inner join Employee e
 on d.DeptID = e.DeptID
inner join Salary s
on e.EID = s.EID
group by  d.DeptName, d.Location


--Question 2 Write a query to display all employee names (EName), their date of joining (DOJ), and their
-- DeptName. Ensure that employees who are not assigned to any department are included in
--the result, displaying 'Unassigned' for their department name.

select e.ename,e.doj,isnull(d.deptname,'unassigned') as deptname 
from employee e 
left join department d 
on e.deptid = d.deptid 


-- 3 Write a query to display every employee's name (EmployeeName), their assigned
--department's name (DeptName), and their manager's name (ManagerName). Exclude
--employees who do not have a manager.

select e.ename as employeename,d.deptname,m.ename as managername 
from employee e 
inner join department d 
on e.deptid = d.deptid 
inner join employee m 
on e.managerid = m.eid 


-- 4 Find all departments where the average total compensation (BasicSalary + Bonus) exceeds
--₹60,000. Display DeptName, Location

select d.deptname,d.location  from department d 
inner join employee e 
on d.deptid = e.deptid 
inner join salary s 
on e.eid = s.eid 
group by d.deptname,d.location 
having avg(s.basicsalary + s.bonus) > 60000


-- 5 Write a query to display the DeptID, DeptName, and Location of all departments that
--currently have no employees assigned to them. 

select d.deptid,d.deptname,d.location 
from department d 
left join employee e 
on d.deptid = e.deptid 
where e.eid is null 


-- 6 Retrieve the EName, DeptName, BasicSalary, and Bonus of all employees whose
--department is located in either 'Vadodara' or 'Mumbai' and whose BasicSalary is greater
--than ₹40,000. Sort the results by BasicSalary in descending order.

select e.ename,d.deptname,s.basicsalary,s.bonus 
from employee e 
inner join department d 
on e.deptid = d.deptid 
inner join salary s 
on e.eid = s.eid 
where d.location in ('Vadodara','Mumbai')
and s.basicsalary > 40000
order by s.basicsalary desc 

-- 7 Find all pairs of employees who belong to the exact same department. Display DeptName,
--Employee_1, and Employee_2. Ensure an employee is not paired with themselves and
--eliminate duplicate reverse pairs 

select d.deptname,e1.ename as employee_1, e2.ename as employee_2 
from employee e1 
inner join employee e2 
on e1.deptid = e2.deptid 
and e1.eid < e2.eid 
inner join department d 
on e1.deptid = d.deptid 


--Write a query using a full reconciliation approach to list all EName, DeptName, and
--BasicSalary. The output must include employees without departments, departments
--without employees, and employees without salary records.

select e.ename,d.deptname,s.basicsalary 
from employee e 
full outer join department d 
on e.deptid = d.deptid 
full outer join salary s 
on e.eid = s.eid 

-- 9 Write a query to find all employees who earn a higher BasicSalary than the average
--BasicSalary of their own department. Display EName, DeptName, and BasicSalary.

select e.ename,d.deptname,s.basicsalary 
from employee e 
inner join department d 
on e.deptid = d.deptid 
inner join salary s 
on e.eid = s.eid 
where s.basicsalary >
(select avg(s2.basicsalary)
from employee e2 
inner join salary s2 
on e2.eid = s2.eid 
where e2.deptid = e.deptid) 