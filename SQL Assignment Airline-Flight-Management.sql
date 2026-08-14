Create database AirlineFlightManagement

Use AirlineFlightManagement

Create table airports
(
airport_id Int Primary Key Identity(1,1),
airport_name Varchar(150) Not Null Unique,
airport_code Char(3) Not Null Unique,
city Varchar(100) Not Null,
country Varchar(100) Not Null,
timezone Varchar(50) Not Null
);

Create table airlines
(
airline_id Int Primary Key Identity(1,1),
airline_name Varchar(100) Not Null Unique,
iata_code Char(2) Not Null Unique,
country Varchar(100) Not Null,
contact_email Varchar(100) Not Null Unique,
status Varchar(20) Check(Status In('Active','Suspended'))
);

Create table aircrafts
(
aircraft_id Int Primary Key Identity(1,1),
aircraft_code Varchar(20) Not Null Unique,
model Varchar(100) Not Null,
airline_id Int,
total_seats Int Not Null,
manufacture_year int Not Null,
Foreign Key(airline_id) References airlines(airline_id)
);

Create table flights
(
flight_id Int Primary Key Identity(1,1),
flight_number Varchar(10) Not Null Unique,
airline_id Int,
aircraft_id Int,
origin_id Int,
destination_id Int,
departure_time DateTime Not Null,
arrival_time DateTime Not Null,
fare Decimal(8,2) Not Null,
status Varchar(20) Check(Status In('Scheduled','Delayed','Cancelled','Completed')),
Foreign Key(airline_id) References airlines(airline_id),
Foreign Key(aircraft_id) References aircrafts(aircraft_id),
Foreign Key(origin_id) References airports(airport_id),
Foreign Key(destination_id) References airports(airport_id)
);

Create table passengers
(
passenger_id Int Primary Key Identity(1,1),
full_name Varchar(100) Not Null,
email Varchar(100) Not Null Unique,
phone Varchar(15) Unique,
passport_no Varchar(20) Unique,
nationality Varchar(50) Not Null,
dob Date Not Null
);

Create table bookings
(
booking_id Int Primary Key Identity(1,1),
passenger_id Int,
flight_id Int,
booking_date Date Default(Current_Date),
seat_number Varchar(5) Not Null,
seat_class Varchar(20) Check(seat_class In('Economy','Business','First')),
amount_paid Decimal(8,2) Not Null,
booking_status Varchar(20) Check(booking_status In('Confirmed','Cancelled','Pending')),
Foreign Key(passenger_id) References passengers(passenger_id),
Foreign Key(flight_id) References flights(flight_id)
);

Insert Into airports Values
('Indira Gandhi International Airport','DEL','New Delhi','India','Asia/Kolkata'),
('Chhatrapati Shivaji Maharaj International Airport','BOM','Mumbai','India','Asia/Kolkata'),
('Kempegowda International Airport','BLR','Bangalore','India','Asia/Kolkata'),
('Chennai International Airport','MAA','Chennai','India','Asia/Kolkata'),
('Netaji Subhas Chandra Bose International Airport','CCU','Kolkata','India','Asia/Kolkata'),
('Rajiv Gandhi International Airport','HYD','Hyderabad','India','Asia/Kolkata'),
('Sardar Vallabhbhai Patel International Airport','AMD','Ahmedabad','India','Asia/Kolkata'),
('Dubai International Airport','DXB','Dubai','UAE','Asia/Dubai'),
('Heathrow Airport','LHR','London','United Kingdom','Europe/London'),
('John F. Kennedy International Airport','JFK','New York','USA','America/New_York'),
('Singapore Changi Airport','SIN','Singapore','Singapore','Asia/Singapore'),
('Sydney Kingsford Smith Airport','SYD','Sydney','Australia','Australia/Sydney'),
('Frankfurt Airport','FRA','Frankfurt','Germany','Europe/Berlin'),
('Bangkok Suvarnabhumi Airport','BKK','Bangkok','Thailand','Asia/Bangkok'),
('Kuala Lumpur International Airport','KUL','Kuala Lumpur','Malaysia','Asia/Kuala_Lumpur');

Insert Into airlines Values
('Air India','AI','India','support@airindia.in','Active'),
('IndiGo','6E','India','care@goindigo.in','Active'),
('SpiceJet','SG','India','support@spicejet.com','Active'),
('Vistara','UK','India','customercare@airvistara.com','Active'),
('Emirates','EK','UAE','support@emirates.com','Active'),
('British Airways','BA','United Kingdom','help@britishairways.com','Active'),
('Singapore Airlines','SQ','Singapore','customercare@singaporeair.com','Active'),
('AirAsia','AK','Malaysia','support@airasia.com','Suspended');

Insert Into aircrafts Values
('VT-PPB','Boeing 787-8 Dreamliner',1,256,2015),
('VT-IGL','Airbus A320neo',2,186,2018),
('VT-IGM','Airbus A320neo',2,186,2019),
('VT-SGF','Boeing 737-800',3,189,2016),
('VT-SGG','Boeing 737-800',3,189,2017),
('VT-TTB','Airbus A320',4,158,2020),
('VT-TTC','Boeing 787-9 Dreamliner',4,268,2021),
('A6-ENA','Boeing 777-300ER',5,354,2014),
('A6-ENB','Airbus A380-800',5,489,2013),
('G-XWBA','Airbus A350-1000',6,331,2019),
('9V-SKA','Boeing 777-300ER',7,299,2016),
('9M-AQA','Airbus A320',8,180,2017);

Insert Into flights Values
('AI-101',1,1,1,2,'2024-03-01 06:00:00','2024-03-01 08:10:00',4500,'Completed'),
('AI-202',1,1,2,9,'2024-03-02 22:00:00','2024-03-03 04:30:00',32000,'Completed'),
('6E-301',2,2,1,3,'2024-03-03 07:30:00','2024-03-03 09:45:00',3200,'Completed'),
('6E-402',2,3,3,6,'2024-03-04 11:00:00','2024-03-04 12:30:00',2800,'Completed'),
('SG-501',3,4,1,4,'2024-03-05 08:00:00','2024-03-05 10:15:00',3500,'Completed'),
('SG-602',3,5,4,7,'2024-03-06 14:00:00','2024-03-06 15:45:00',2600,'Delayed'),
('UK-701',4,6,1,5,'2024-03-07 09:30:00','2024-03-07 13:00:00',5200,'Scheduled'),
('UK-802',4,7,2,8,'2024-03-08 18:00:00','2024-03-08 21:30:00',18000,'Scheduled'),
('EK-901',5,8,8,10,'2024-03-09 02:00:00','2024-03-09 14:00:00',55000,'Completed'),
('EK-1002',5,9,8,9,'2024-03-10 08:30:00','2024-03-10 13:00:00',42000,'Completed'),
('BA-201',6,10,9,1,'2024-03-11 10:00:00','2024-03-11 23:30:00',48000,'Completed'),
('BA-302',6,10,9,13,'2024-03-12 12:00:00','2024-03-12 14:30:00',22000,'Cancelled'),
('SQ-401',7,11,11,1,'2024-03-13 00:30:00','2024-03-13 05:00:00',36000,'Completed'),
('SQ-502',7,11,11,12,'2024-03-14 09:00:00','2024-03-14 18:30:00',41000,'Scheduled'),
('AI-303',1,1,2,4,'2024-03-15 07:00:00','2024-03-15 09:30:00',3800,'Completed'),
('6E-503',2,2,1,2,'2024-03-16 06:30:00','2024-03-16 08:40:00',3100,'Scheduled'),
('SG-703',3,4,4,1,'2024-03-17 16:00:00','2024-03-17 18:15:00',3300,'Delayed'),
('UK-903',4,6,1,3,'2024-03-18 13:00:00','2024-03-18 15:10:00',4100,'Scheduled'),
('EK-1103',5,8,8,14,'2024-03-19 03:00:00','2024-03-19 07:30:00',28000,'Completed'),
('AK-101',8,12,15,11,'2024-03-20 10:00:00','2024-03-20 12:00:00',8500,'Cancelled');

Insert Into passengers Values
('Aarav Sharma','aarav.sharma@gmail.com','9876543210','P1234567','Indian','1990-04-15'),
('Priya Mehta','priya.mehta@yahoo.com','9823456781','P2345678','Indian','1992-07-22'),
('Rahul Verma','rahul.verma@outlook.com','9712345682','P3456789','Indian','1988-11-05'),
('Sneha Patel','sneha.patel@gmail.com','9634567893','P4567890','Indian','1995-02-18'),
('Vikram Singh','vikram.singh@hotmail.com','9545678904','P5678901','Indian','1985-09-30'),
('Ananya Iyer','ananya.iyer@gmail.com','9456789015','P6789012','Indian','1998-06-12'),
('Karan Kapoor','karan.kapoor@gmail.com','9367890126','P7890123','Indian','1993-03-25'),
('Divya Nair','divya.nair@rediffmail.com','9278901237','P8901234','Indian','1991-12-08'),
('Mohammed Al Farsi','mohammed.alfarsi@email.ae','0551234568','UAE123456','Emirati','1987-08-14'),
('Sarah Johnson','sarah.j@gmail.com','07911123459','GB123456','British','1989-05-20'),
('Liu Wei','liu.wei@163.com','13812345670','CN123456','Chinese','1994-01-17'),
('Emily Watson','emily.watson@yahoo.com','21298765431','US123456','American','1996-10-03'),
('Rohan Desai','rohan.desai@gmail.com','9189012342','P9012345','Indian','1990-07-29'),
('Meera Krishnan','meera.k@gmail.com','9090123453','P0123456','Indian','1997-04-11'),
('Arjun Reddy','arjun.reddy@gmail.com','9901234564','P1122334','Indian','1986-02-28'),
('Fatima Sheikh','fatima.sheikh@email.ae','0559876545','UAE654321','Emirati','1993-09-19'),
('James Miller','james.miller@gmail.com','07922334456','GB654321','British','1984-12-31'),
('Nisha Agarwal','nisha.agarwal@gmail.com','9812345677','P2233445','Indian','1999-08-05'),
('Chen Jing','chen.jing@qq.com','13987654328','CN654321','Chinese','1991-03-16'),
('Siddharth Joshi','siddharth.j@gmail.com','9723456789','P3344556','Indian','1988-06-22');

Insert Into bookings Values
(1,1,'2024-02-15','12A','Economy',4500,'Confirmed'),
(2,1,'2024-02-16','14B','Economy',4500,'Confirmed'),
(3,2,'2024-02-10','3A','Business',64000,'Confirmed'),
(4,3,'2024-02-20','22C','Economy',3200,'Confirmed'),
(5,4,'2024-02-22','8D','Economy',2800,'Confirmed'),
(6,5,'2024-02-25','18E','Economy',3500,'Confirmed'),
(7,6,'2024-02-26','5A','Business',7800,'Confirmed'),
(8,7,'2024-02-28','11B','Economy',5200,'Pending'),
(9,9,'2024-02-05','2A','First',110000,'Confirmed'),
(10,10,'2024-02-08','1B','First',84000,'Confirmed'),
(11,13,'2024-02-12','20C','Economy',36000,'Confirmed'),
(12,11,'2024-02-14','4A','Business',96000,'Confirmed'),
(13,15,'2024-03-01','9C','Economy',3800,'Confirmed'),
(14,3,'2024-02-21','25D','Economy',3200,'Confirmed'),
(15,4,'2024-02-23','7E','Business',8400,'Confirmed'),
(16,8,'2024-02-27','6B','Business',36000,'Pending'),
(17,10,'2024-02-09','10A','Economy',42000,'Confirmed'),
(18,16,'2024-03-05','30F','Economy',3100,'Confirmed'),
(19,14,'2024-03-02','15C','Economy',41000,'Pending'),
(20,7,'2024-02-28','2B','Business',15600,'Confirmed'),
(1,15,'2024-03-03','19A','Economy',3800,'Confirmed'),
(2,5,'2024-02-24','13B','Economy',3500,'Cancelled'),
(3,9,'2024-02-06','1A','First',110000,'Confirmed'),
(5,11,'2024-02-13','22D','Economy',48000,'Confirmed'),
(6,19,'2024-03-08','17E','Economy',28000,'Confirmed'),
(7,13,'2024-02-11','5C','Business',72000,'Confirmed'),
(8,16,'2024-03-06','28F','Economy',3100,'Cancelled'),
(10,2,'2024-02-11','6A','Economy',32000,'Confirmed'),
(13,17,'2024-03-10','14D','Economy',3300,'Pending'),
(15,19,'2024-03-09','3B','Business',56000,'Confirmed');


--5. Change the status of all flights operated by airline_id = 3 from Scheduled to Cancelled

Update flights
Set status = 'Cancelled'
Where airline_id = 3
And status = 'Scheduled';


--6. Delete all booking records where booking_status = Cancelled and booking_date is older than 2023-06-01

Delete From bookings
Where booking_status = 'Cancelled'
And booking_date < '2023-06-01'

--7. Add a CHECK constraint on the fare column of the flights table to ensure fare is always greater than 0

Alter Table flights
Add Constraint Check_Fare
Check(fare > 0)


--8. Add a UNIQUE constraint on the passport_no column of the passengers table using ALTER TABLE

Alter Table passengers
Add Constraint Unique_Passport
Unique(passport_no)


--9. Attempt to insert a duplicate iata_code into the airlines table

-- This will be rejected because iata_code has a UNIQUE constraint

Insert Into airlines
(airline_name,iata_code,country,contact_email,status)
Values
('Test Airline','AI','India','test@airline.com','Active')


--10. Add a NOT NULL constraint to the seat_number column in the bookings table using ALTER TABLE

Alter Table bookings
alter column seat_number Varchar(5) Not Null


--11. Set a DEFAULT value of Scheduled for the status column of the flights table

Alter Table flights
Add Constraint DF_Flights_Status
Default 'Scheduled' For status


--12. Drop the existing CHECK constraint on booking_status and re-add it to also allow Waitlisted

ALTER TABLE bookings
DROP CONSTRAINT CK__bookings__bookin__787EE5A0

Alter Table bookings
Add Constraint Booking_Status_Check
Check(booking_status In('Confirmed','Cancelled','Pending','Waitlisted'))


--13. List all flights along with the name of the operating airline
-- INNER JOIN

Select f.flight_number, a.airline_name, f.departure_time, f.status
From flights f
Inner Join airlines a
On f.airline_id = a.airline_id


--14. Display all bookings with passenger full names and their corresponding flight numbers
-- INNER JOIN

Select p.full_name, f.flight_number, b.seat_class, b.amount_paid
From bookings b
Inner Join passengers p
On b.passenger_id = p.passenger_id
Inner Join flights f
On b.flight_id = f.flight_id


--15. Show each flight's origin and destination city names
-- INNER JOIN

Select f.flight_number,
o.city As origin_city,
d.city As destination_city
From flights f
Inner Join airports o
On f.origin_id = o.airport_id
Inner Join airports d
On f.destination_id = d.airport_id


--16. List all passengers who have made at least one booking, along with the flight they booked and the fare paid
-- INNER JOIN

Select p.full_name, f.flight_number, b.amount_paid
From passengers p
Inner Join bookings b
On p.passenger_id = b.passenger_id
Inner Join flights f
On b.flight_id = f.flight_id


--17. Display aircraft details for every scheduled flight
-- INNER JOIN

Select f.flight_number,
a.model,
a.total_seats,
f.departure_time
From flights f
Inner Join aircrafts a
On f.aircraft_id = a.aircraft_id
Where f.status = 'Scheduled'


--18. Join airlines and aircrafts to list each aircraft along with its airline name, aircraft model, and manufacture year
-- INNER JOIN

Select a.airline_name,
ac.model,
ac.manufacture_year
From airlines a
Inner Join aircrafts ac
On a.airline_id = ac.airline_id


--19. Find all passengers who have NOT made any booking yet
-- LEFT JOIN

Select p.full_name, p.email
From passengers p
Left Join bookings b
On p.passenger_id = b.passenger_id
Where b.booking_id Is Null


--20. List all flights along with their total booking count, including flights with zero bookings
-- LEFT JOIN

Select f.flight_number,
Count(b.booking_id) As total_bookings
From flights f
Left Join bookings b
On f.flight_id = b.flight_id
Group By f.flight_number


--21. Find all airlines that currently have NO aircrafts registered under them
-- LEFT JOIN

Select a.airline_name
From airlines a
Left Join aircrafts ac
On a.airline_id = ac.airline_id
Where ac.aircraft_id Is Null


--22. Display all airports along with the number of flights departing from each airport
-- LEFT JOIN

Select a.airport_name,
Count(f.flight_id) As total_flights
From airports a
Left Join flights f
On a.airport_id = f.origin_id
Group By a.airport_name


--23. List all aircrafts with their assigned flights, including aircrafts that have not been assigned to any flight yet
-- LEFT JOIN

Select ac.aircraft_code,
ac.model,
f.flight_number
From aircrafts ac
Left Join flights f
On ac.aircraft_id = f.aircraft_id


--24. Using RIGHT JOIN, display all flights with their booking records, showing flights that have no bookings
-- RIGHT JOIN

Select f.flight_number,
b.booking_id,
b.booking_status
From bookings b
Right Join flights f
On b.flight_id = f.flight_id


--25. Write a query joining passengers, bookings, and flights to display: full
-- INNER JOIN

Select p.full_name,
f.flight_number,
b.seat_class,
f.departure_time,
b.booking_status
From passengers p
Inner Join bookings b
On p.passenger_id = b.passenger_id
Inner Join flights f
On b.flight_id = f.flight_id


--26. Show complete flight route details for each booking
-- INNER JOIN

Select p.full_name,
f.flight_number,
o.city As origin_city,
d.city As destination_city,
b.amount_paid
From bookings b
Inner Join passengers p
On b.passenger_id = p.passenger_id
Inner Join flights f
On b.flight_id = f.flight_id
Inner Join airports o
On f.origin_id = o.airport_id
Inner Join airports d
On f.destination_id = d.airport_id


--27. Generate a full flight manifest using all 6 tables
-- INNER JOIN

Select p.full_name,
p.passport_no,
f.flight_number,
al.airline_name,
b.seat_number,
b.seat_class,
f.departure_time
From bookings b
Inner Join passengers p
On b.passenger_id = p.passenger_id
Inner Join flights f
On b.flight_id = f.flight_id
Inner Join airlines al
On f.airline_id = al.airline_id
Inner Join aircrafts ac
On f.aircraft_id = ac.aircraft_id
Inner Join airports ap
On f.origin_id = ap.airport_id


--28. List all passengers who travelled in Business or First class, along with the airline name and aircraft model of their flight
-- INNER JOIN

Select p.full_name,
al.airline_name,
ac.model
From passengers p
Inner Join bookings b
On p.passenger_id = b.passenger_id
Inner Join flights f
On b.flight_id = f.flight_id
Inner Join airlines al
On f.airline_id = al.airline_id
Inner Join aircrafts ac
On f.aircraft_id = ac.aircraft_id
Where b.seat_class In('Business','First')


--29. Find all flights that are Delayed and display flight number, airline name, aircraft model, origin city and destination city
-- INNER JOIN

Select f.flight_number,
al.airline_name,
ac.model,
o.city As origin_city,
d.city As destination_city
From flights f
Inner Join airlines al
On f.airline_id = al.airline_id
Inner Join aircrafts ac
On f.aircraft_id = ac.aircraft_id
Inner Join airports o
On f.origin_id = o.airport_id
Inner Join airports d
On f.destination_id = d.airport_id
Where f.status = 'Delayed'


--30. Find the airport from which the highest number of passenger bookings have originated
-- INNER JOIN

Select Top 1
a.airport_name,
Count(b.booking_id) As total_bookings
From airports a
Inner Join flights f
On a.airport_id = f.origin_id
Inner Join bookings b
On f.flight_id = b.flight_id
Group By a.airport_name
Order By total_bookings Desc


--31. Find pairs of passengers who share the same nationality
-- SELF JOIN

Select p1.full_name As passenger1_name,
p2.full_name As passenger2_name,
p1.nationality
From passengers p1
Inner Join passengers p2
On p1.nationality = p2.nationality
And p1.passenger_id < p2.passenger_id


--32. Find pairs of flights that share the same origin airport and same destination airport
-- SELF JOIN

Select f1.flight_number As flight1,
f2.flight_number As flight2,
f1.origin_id,
f1.destination_id
From flights f1
Inner Join flights f2
On f1.origin_id = f2.origin_id
And f1.destination_id = f2.destination_id
And f1.flight_id < f2.flight_id


--33. Write a FULL OUTER JOIN between passengers and bookings to display all passengers and all bookings
-- FULL OUTER JOIN

Select p.passenger_id,
p.full_name,
b.booking_id,
b.flight_id
From passengers p
Full Outer Join bookings b
On p.passenger_id = b.passenger_id


--34. Write a CROSS JOIN between airlines and seat classes
-- CROSS JOIN

Select a.airline_name,s.seat_class
From airlines a
Cross Join
(Select 'Economy' As seat_class
Union All
Select 'Business'
Union All
Select 'First'
)s 

--35. Count the total number of flights operated by each airline
-- INNER JOIN

Select a.airline_name,
Count(f.flight_id) As total_flights
From airlines a
Inner Join flights f
On a.airline_id = f.airline_id
Group By a.airline_name
Order By total_flights Desc


--36. Find the total revenue collected per flight
-- INNER JOIN

Select f.flight_number,
Sum(b.amount_paid) As total_revenue
From flights f
Inner Join bookings b
On f.flight_id = b.flight_id
Group By f.flight_number
Order By total_revenue Desc


--37. Group bookings by seat_class and count how many bookings exist in each class

Select seat_class,
Count(*) As booking_count
From bookings
Group By seat_class


--38. Find all destination airports that have received more than 10 arriving flights

Select destination_id,
Count(*) As total_flights
From flights
Group By destination_id
Having Count(*) > 10


--39. List airlines that have more than 5 aircrafts registered
-- INNER JOIN

Select a.airline_name,
Count(ac.aircraft_id) As aircraft_count
From airlines a
Inner Join aircrafts ac
On a.airline_id = ac.airline_id
Group By a.airline_name
Having Count(ac.aircraft_id) > 5


--40. Display the number of bookings made each month

Select Year(booking_date) As booking_year,
Month(booking_date) As booking_month,
Count(*) As total_bookings
From bookings
Group By Year(booking_date), Month(booking_date)
Order By booking_year, booking_month


--41. Find passengers who have made more than 3 bookings

Select p.full_name,
Count(b.booking_id) As total_bookings
From passengers p
Inner Join bookings b
On p.passenger_id = b.passenger_id
Group By p.full_name
Having Count(b.booking_id) > 3
Order By total_bookings Desc


--42. Group all flights by status and count how many flights exist in each status category

Select status,
Count(*) As flight_count
From flights
Group By status


--43. Find the average amount paid per seat_class across all bookings

Select seat_class,
Round(Avg(amount_paid),2) As avg_amount
From bookings
Group By seat_class


--44. List all routes and how many flights operate on each route
-- INNER JOIN

Select o.airport_code As origin_airport_code,
d.airport_code As destination_airport_code,
Count(f.flight_id) As route_count
From flights f
Inner Join airports o
On f.origin_id = o.airport_id
Inner Join airports d
On f.destination_id = d.airport_id
Group By o.airport_code, d.airport_code
Having Count(f.flight_id) > 2

--45. Find the highest, lowest, and average fare across all flights

Select Max(fare) As highest_fare,
Min(fare) As lowest_fare,
Avg(fare) As average_fare
From flights


--46. Calculate the total revenue generated by each airline
-- INNER JOIN

Select a.airline_name,
Sum(b.amount_paid) As total_revenue
From airlines a
Inner Join flights f
On a.airline_id = f.airline_id
Inner Join bookings b
On f.flight_id = b.flight_id
Group By a.airline_name


--47. Count the total number of confirmed bookings per passenger nationality
-- INNER JOIN

Select p.nationality,
Count(b.booking_id) As confirmed_bookings
From passengers p
Inner Join bookings b
On p.passenger_id = b.passenger_id
Where b.booking_status = 'Confirmed'
Group By p.nationality


--48. Find the passenger who has spent the most total amount across all their bookings
-- INNER JOIN

Select Top 1
p.full_name,
Sum(b.amount_paid) As total_amount
From passengers p
Inner Join bookings b
On p.passenger_id = b.passenger_id
Group By p.full_name
Order By total_amount Desc


--49. Find the aircraft model that has been used for the most number of flights
-- INNER JOIN

Select Top 1
ac.model,
Count(f.flight_id) As total_flights
From aircrafts ac
Inner Join flights f
On ac.aircraft_id = f.aircraft_id
Group By ac.model
Order By total_flights Desc


--50. Write a comprehensive summary query displaying airline_name, total_flights, total_passengers, total_revenue, avg_fare and max_fare
-- LEFT JOIN

Select a.airline_name,
Count(Distinct f.flight_id) As total_flights,
Count(b.booking_id) As total_passengers,
Sum(b.amount_paid) As total_revenue,
Avg(f.fare) As avg_fare,
Max(f.fare) As max_fare
From airlines a
Left Join flights f
On a.airline_id = f.airline_id
Left Join bookings b
On f.flight_id = b.flight_id
Group By a.airline_name
Order By total_revenue Desc


