--SQL JOINS ASSIGNMENT - 6.2

create table EMP_NEW
(EID INT,
Ename varchar(20),
Esalary decimal(8,2),
DID int,
MID int)


insert into emp_new values
(109,'Rashi',15000,9,9)
(108,'Vrunda',10000,10,7)
(101,'Suresh',20000,1,1),
(102,'Ramesh',10000,2,2),
(103,'Jayesh',25000,3,3),
(104,'Piyush',15000,1,1),
(105,'sakshi',30000,4,4),
(106,'sakshi',30000,10,7),
(107,'sakshi',30000,9,8)



create table Manager
(MID INT,
Mname varchar(20),
DID int)

insert into Manager values
(9,'Rakhi',9)
(7,'Nakul',10)
(1,'Alice',1),
(2,'Akansha',2),
(3,'Vidhi',3),
(4,'Karthik',4),
(5,'Rohit',5),
(6,'Kunal',6)


create taBLE Department
(DID INT,
Dname varchar(20))

insert into department values
(9,'Finance')
(10,'Support')
(1,'IT'),
(2,'HR'),
(3,'Management'),
(4,'Cloud'),
(5,'AI'),
(6,'Devops'),
(7,'Marketing'),
(8,'Webdev')

create table project
(PID int,
Pname varchar(20),
EID int)

insert into project values
(10,'Cloud Migration',101),
(1,'flightmanage',101),
(2,'Data Migration',102),
(3,'Gen AI',101),
(4,'Data analysis',103),
(5,'Web development',104),
(6,'App',105),
(7,'Ecommerce',106),
(8,'Travel Booking',107),
(9,'Auto Booking',108)

select * from emp_new

select * from manager

select * from department


select * from project

--1. Display each employee's name and their corresponding department name. 

select e.ename,d.dname
from emp_new e
inner join department d
on e.did = d.did

--2. List all projects along with the name of the employee assigned to them. 

select e.ename,p.pname
from emp_new e
inner join project p
on e.eid = p.eid

--3. Show the names of employees and the names of their managers. 

select e.ename,m.mname 
from emp_new e
inner join manager m 
on e.mid = m.mid

--4. Display the Project ID and the Department ID for every project. 

select p.pid,d.did
from project p 
inner join emp_new e
on p.eid= e.eid
inner join department d
on e.did = d.did

--5. List employees who work in the 'IT' department. 

select e.ename 
from emp_new e 
inner join department d 
on e.did = d.did 
where dname = 'IT'

--6. Display employee names and their manager names for all employees in department 10. 

select e.ename,m.mname
from emp_new e 
inner join manager m 
on e.mid = m.mid
where m.did = 10

--7. Show all projects handled by ‘Suresh’. 

select p.pname 
from project p 
inner join emp_new e
on p.eid = e.eid 
where e.ename = 'Suresh'

--8. Find the department name associated with Project ID 101. 
select d.dname 
from department d 
inner join emp_new e
on d.did = e.did 
inner join project p 
on p.eid = e.eid
where p.pid = 1

--9. List all employees whose manager's name is 'Suresh'. 

select e.ename 
from emp_new e 
inner join manager m 
on e.mid = m.mid 
where m.mname = 'karthik'

--10. Display the count of employees in each department name. 


select d.dname,count(e.eid) as no_of_emp
from emp_new e
inner join department d
on e.did = d.did
group by d.dname


--11. List all departments and the employees working in them (including departments with no employees). 

select d.dname,e.ename 
from department d 
left join emp_new e 
on d.did = e.did

--12. Display all employees and the projects they are assigned to (including those with no projects). 

select e.ename , p.pname 
from emp_new e
left join project p 
on e.eid = p.eid

--13. Show the names of employees, their department names, and their manager names in one result. 

select e.ename,d.dname,m.mname 
from emp_new e 
join department d 
on e.did=d.did 
join manager m 
on d.did = m.mid


--14. Find all projects and the department name they belong to. 

select p.pname,d.dname 
from project p
inner join emp_new e
on e.eid = p.eid
inner join department d
on e.did = d.did

--15. List all managers and the names of employees reporting to them (including managers with no reporters). 

select m.mname,e.ename 
from emp_new e 
inner join manager m 
on e.mid = m.mid

--16. Find employees who are NOT assigned to any project. 

select e.ename, p.pname
from emp_new e
left join project p
on e.eid = p.eid
where p.eid is null


--17. Display the names of all employees and the names of projects, but only for those in the ‘IT’ department. 

select e.ename,p.pname 
from emp_new e 
inner join project p 
on e.eid = p.eid 
inner join department d 
on e.did = d.did
where d.dname = 'IT'

--18. Show the names of managers who are managing employees in the 'Finance' department. 

select e.ename ,m.mname
from emp_new e 
inner join manager m
on e.did = m.did 
inner join department d 
on e.did = d.did
where d.dname = 'Finance'

--19. Display Department Name, Employee Name, and Project Name for all matches. 


select d.dname,e.ename,p.pname 
from emp_new e 
inner join department d 
on e.did = d.did 
inner join project p 
on p.eid = e.eid

--20. List all projects and the manager's name responsible for the employee assigned to that project. 

select p.pname,m.mname,e.ename
from emp_new e 
inner join project p
on e.eid = p.eid 
inner join manager m
on m.did = e.did

