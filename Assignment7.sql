--Assignment 7 

create database TrainReservationSystem

use TrainReservationSystem


CREATE TABLE Trains
(
    train_id INT PRIMARY KEY,
    train_name VARCHAR(50) NOT NULL,
    source VARCHAR(30) NOT NULL,
    destination VARCHAR(30) NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    distance_km INT CHECK(distance_km > 0)
)

CREATE TABLE Passengers
(
    passenger_id INT PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    age INT CHECK(age > 0),
    gender CHAR(1) CHECK(gender IN ('M','F')),
    city VARCHAR(30)
)

CREATE TABLE Reservations
(
    res_id INT PRIMARY KEY,
    passenger_id INT,
    train_id INT,
    travel_date DATE NOT NULL,
    class VARCHAR(20) CHECK(class IN ('Sleeper','AC1','AC2','AC3')),
    fare DECIMAL(10,2) CHECK(fare >= 0),
    status VARCHAR(20) CHECK(status IN ('Confirmed','Waiting','Cancelled')),

    CONSTRAINT FK_Passenger
        FOREIGN KEY(passenger_id)
        REFERENCES Passengers(passenger_id),

    CONSTRAINT FK_Train
        FOREIGN KEY(train_id)
        REFERENCES Trains(train_id)
)


INSERT INTO Trains VALUES
(101, 'Shatabdi Exp', 'Delhi', 'Bhopal', '06:00', '14:00', 700),
(102, 'Rajdhani Exp', 'Delhi', 'Mumbai', '16:00', '08:00', 1400),
(103, 'Duronto Exp', 'Mumbai', 'Chennai', '20:00', '10:00', 1300),
(104, 'Garib Rath', 'Kolkata', 'Delhi', '12:00', '06:00', 1500),
(105, 'Chennai Exp', 'Chennai', 'Delhi', '08:00', '22:00', 2200),
(106, 'Howrah Exp', 'Howrah', 'Mumbai', '10:00', '20:00', 1960),
(107, 'Nizamuddin Exp', 'Delhi', 'Hyderabad', '15:00', '05:00', 1675),
(108, 'Goa Exp', 'Mumbai', 'Goa', '07:00', '15:00', 589),
(109, 'Kashi Exp', 'Varanasi', 'Delhi', '05:30', '13:30', 820),
(110, 'Jammu Tawi Exp', 'Delhi', 'Jammu', '18:00', '07:00', 670),
(111, 'Karnataka Exp', 'Bangalore', 'Delhi', '21:00', '14:00', 2360),
(112, 'Kerala Exp', 'Trivandrum', 'Delhi', '11:00', '22:00', 3045),
(113, 'Punjab Mail', 'Mumbai', 'Firozpur', '19:00', '09:00', 1925),
(114, 'Tamil Nadu Exp', 'Chennai', 'Delhi', '06:30', '20:30', 2180),
(115, 'Andhra Exp', 'Hyderabad', 'Delhi', '06:00', '19:00', 1700),
(116, 'Odisha Sampark', 'Bhubaneswar', 'Delhi', '14:00', '08:00', 1725),
(117, 'Maharashtra Exp', 'Mumbai', 'Nagpur', '09:00', '18:00', 840),
(118, 'Saurashtra Exp', 'Rajkot', 'Mumbai', '06:00', '14:00', 730),
(119, 'Utkal Exp', 'Puri', 'Delhi', '20:00', '12:00', 1850),
(120, 'Konark Exp', 'Mumbai', 'Bhubaneswar', '22:00', '14:00', 1950),
(121, 'Kaveri Exp', 'Mysore', 'Chennai', '23:00', '07:00', 500),
(122, 'Malwa Exp', 'Indore', 'Delhi', '21:00', '08:00', 850),
(123, 'Netravati Exp', 'Mumbai', 'Mangalore', '11:00', '20:00', 720),
(124, 'Ganga Kaveri Exp', 'Chennai', 'Patna', '16:00', '08:00', 2000),
(125, 'Deccan Exp', 'Pune', 'Mumbai', '07:00', '12:00', 192),
(126, 'Shatabdi Kolkata', 'Kolkata', 'Patna', '05:00', '11:00', 535),
(127, 'Sealdah Exp', 'Sealdah', 'Delhi', '15:00', '09:00', 1460),
(128, 'Sundar Exp', 'Bangalore', 'Hyderabad', '18:00', '06:00', 650),
(129, 'Ajmer Exp', 'Ajmer', 'Delhi', '12:00', '21:00', 500)



INSERT INTO Passengers VALUES
(1, 'Ramesh', 45, 'M', 'Delhi'),
(2, 'Sita', 32, 'F', 'Mumbai'),
(3, 'Arjun', 28, 'M', 'Bhopal'),
(4, 'Priya', 19, 'F', 'Chennai'),
(5, 'Anil', 52, 'M', 'Kolkata'),
(6, 'Neha', 27, 'F', 'Delhi'),
(7, 'Vikram', 34, 'M', 'Mumbai'),
(8, 'Sunita', 40, 'F', 'Kolkata'),
(9, 'Rajesh', 50, 'M', 'Chennai'),
(10, 'Meena', 22, 'F', 'Bangalore'),
(11, 'Arvind', 29, 'M', 'Hyderabad'),
(12, 'Kiran', 31, 'M', 'Pune'),
(13, 'Lakshmi', 36, 'F', 'Delhi'),
(14, 'Deepak', 48, 'M', 'Patna'),
(15, 'Swati', 25, 'F', 'Jaipur'),
(16, 'Harish', 55, 'M', 'Varanasi'),
(17, 'Rohit', 19, 'M', 'Lucknow'),
(18, 'Sneha', 23, 'F', 'Ahmedabad'),
(19, 'Manoj', 60, 'M', 'Nagpur'),
(20, 'Kavita', 33, 'F', 'Bhopal'),
(21, 'Ajay', 42, 'M', 'Indore'),
(22, 'Ritu', 28, 'F', 'Mysore'),
(23, 'Pankaj', 37, 'M', 'Goa'),
(24, 'Divya', 30, 'F', 'Surat'),
(25, 'Suresh', 44, 'M', 'Ranchi'),
(26, 'Pooja', 26, 'F', 'Bhubaneswar'),
(27, 'Nitin', 32, 'M', 'Kanpur'),
(28, 'Shalini', 39, 'F', 'Chandigarh'),
(29, 'Gaurav', 21, 'M', 'Shimla'),
(30, 'Anita', 47, 'F', 'Trivandrum')


INSERT INTO Reservations VALUES
(201, 1, 101, '2025-09-01', 'Sleeper', 500, 'Confirmed'),
(202, 2, 102, '2025-09-05', 'AC2', 1800, 'Confirmed'),
(203, 3, 101, '2025-09-01', 'Sleeper', 500, 'Waiting'),
(204, 4, 103, '2025-09-07', 'AC3', 1200, 'Confirmed'),
(205, 5, 104, '2025-09-10', 'Sleeper', 600, 'Cancelled'),
(206, 6, 105, '2025-09-12', 'AC1', 3500, 'Confirmed'),
(207, 7, 106, '2025-09-13', 'AC2', 2200, 'Waiting'),
(208, 8, 107, '2025-09-14', 'Sleeper', 950, 'Confirmed'),
(209, 9, 108, '2025-09-15', 'AC3', 1200, 'Cancelled'),
(210, 10, 109, '2025-09-16', 'AC2', 1400, 'Confirmed'),
(211, 11, 110, '2025-09-17', 'Sleeper', 600, 'Confirmed'),
(212, 12, 111, '2025-09-18', 'AC1', 3800, 'Confirmed'),
(213, 13, 112, '2025-09-19', 'AC3', 2800, 'Waiting'),
(214, 14, 113, '2025-09-20', 'AC2', 2100, 'Confirmed'),
(215, 15, 114, '2025-09-21', 'Sleeper', 950, 'Confirmed'),
(216, 16, 115, '2025-09-22', 'AC2', 1650, 'Cancelled'),
(217, 17, 116, '2025-09-23', 'Sleeper', 800, 'Confirmed'),
(218, 18, 117, '2025-09-24', 'AC3', 1200, 'Confirmed'),
(219, 19, 118, '2025-09-25', 'AC1', 2500, 'Confirmed'),
(220, 20, 119, '2025-09-26', 'Sleeper', 1100, 'Waiting'),
(221, 21, 120, '2025-09-27', 'AC2', 1900, 'Confirmed'),
(222, 22, 121, '2025-09-28', 'AC3', 750, 'Confirmed'),
(223, 23, 122, '2025-09-29', 'Sleeper', 670, 'Cancelled'),
(224, 24, 123, '2025-09-30', 'AC2', 1100, 'Confirmed'),
(225, 25, 124, '2025-10-01', 'AC1', 3100, 'Confirmed'),
(226, 26, 125, '2025-10-02', 'Sleeper', 250, 'Waiting'),
(227, 27, 126, '2025-10-03', 'AC3', 900, 'Confirmed'),
(228, 28, 127, '2025-10-04', 'AC2', 1750, 'Confirmed'),
(229, 29, 128, '2025-10-05', 'Sleeper', 500, 'Confirmed'),
(230, 30, 129, '2025-10-06', 'AC2', 800, 'Cancelled')



--1. List all trains running from Delhi as source station.

Select *
From Trains
Where Source = 'Delhi'

--2. Find all passengers who are above 40 years of age.

Select *
From Passengers
Where Age > 40

--3. Get the total number of reservations made.

Select Count(*) As Total_Reservations
From Reservations

--4 • --Count how many reservations are in 'Confirmed' status. 

Select Count(*) As Confirmed_Reservations
From Reservations
Where Status = 'Confirmed'

--5 • --Show the average fare paid for each train. 

Select Train_id, Avg(Fare) As Average_Fare
From Reservations
Group By Train_id

-- 6 • --List reservations ordered by fare in descending order. 

Select *
From Reservations
Order By Fare Desc

--7• --Find passengers who booked AC classes (AC2, AC3). 
 
 Select  *
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Where Class In ('AC2','AC3')


--8  • --Get total revenue collected per train (only Confirmed reservations). 

Select Train_id, Sum(Fare) As Total_Revenue
From Reservations
Where Status = 'Confirmed'
Group By Train_id

--9 • --Find the train with the maximum distance_km. 

Select  Max(Distance_km)
From Trains


-- 10 • --Show number of male and female passengers. 

Select Gender, Count(*) As Total
From Passengers
Group By Gender

-- 11 • --Get the passenger names who have booked tickets in Sleeper class. 

select P.name 
from Passengers P
join Reservations R
on p.passenger_id = r.passenger_id
where class = 'Sleeper'

-- 12 • --Find total number of reservations made from each city (JOIN with Passengers). 

Select City, Count(*) As Total_Reservations
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Group By City

-- 13 --Show train name and total passengers booked for it, ordered by passenger count descending. 

Select Train_name, Count(*) As Total_Passengers
From Trains T
Join Reservations R
On T.Train_id = R.Train_id
Group By Train_name
Order By Total_Passengers Desc

-- 14 • --Find the average age of passengers who booked 'Confirmed' tickets. 
 
 Select Avg(Age) As Average_Age
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Where Status = 'Confirmed'

-- 15 • --Display travel_date and number of reservations made on that date. 

Select Travel_date, Count(*) As Total_Reservations
From Reservations
Group By Travel_date


-- 16 • Show all reservations where fare is greater than 1000. 

Select *
From Reservations
Where Fare > 1000

-- 17 • List all passengers who live in Delhi or Mumbai. 

Select *
From Passengers
Where City In ('Delhi','Mumbai')


--18 • Show all trains whose distance is more than 1200 km. 

Select *
From Trains
Where Distance_km > 1200

-- 19 • Find reservations which are not "Cancelled". 

Select *
From Reservations
Where Status <> 'Cancelled'


--20 • Show the details of trains that have "Exp" in their name. 

Select *
From Trains
Where Train_name Like '%Exp%'

--21 • List all passengers ordered by their age in descending order. 

Select *
From Passengers
Order By Age Desc

-- 22 • Display reservations sorted by travel_date (earliest first). 

Select *
From Reservations
Order By Travel_date

-- 23 • Find all trains ordered by distance (longest route first). 

Select *
From Trains
Order By Distance_km Desc


-- 24 • Show passengers ordered by name alphabetically. 

Select *
From Passengers
Order By Name

-- 25 • List reservations ordered by class and then by fare. 

Select *
From Reservations
Order By Class, Fare

-- 26  • Count how many passengers are from each city. 

Select City, Count(*) As Total_Passengers
From Passengers
Group By City

--27 • Find the total fare collected from all Confirmed reservations. 

Select Sum(Fare) As Total_Fare
From Reservations
Where Status = 'Confirmed'

--28 • Show the minimum, maximum, and average age of passengers. 

Select Min(Age) As Minimum_Age,
Max(Age) As Maximum_Age,
Avg(Age) As Average_Age
From Passengers

--29 • Find the highest fare paid in Sleeper class. 

Select Max(Fare) As Highest_Fare
From Reservations
Where Class = 'Sleeper'

--30 • Get the average fare per travel_date. 

Select Travel_date,
Avg(Fare) As Average_Fare
From Reservations
Group By Travel_date

--31 • Show each class and the total number of reservations in it. 

Select Class, Count(*) As Total_Reservations
From Reservations
Group By Class


--32 • Find trains that have more than 1 reservation. 

Select Train_id, Count(*) As Total_Reservations
From Reservations
Group By Train_id
Having Count(*) > 1

--33 • List cities where more than 1 passenger lives. 

Select City, Count(*) As Total_Passengers
From Passengers
Group By City
Having Count(*) > 1

--34 • Show gender-wise average age of passengers. 

Select Gender, Avg(Age) As Average_Age
From Passengers
Group By Gender

--35 • Find passengers who booked more than 1 ticket. 

Select P.Passenger_id, Name, Count(*) As Total_Tickets
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Group By P.Passenger_id, Name
Having Count(*) > 1

--36. Show passenger name, train name, and fare for each reservation.

Select Name, Train_name, Fare
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Join Trains T
On R.Train_id = T.Train_id

--37. List all passengers and the train name they booked (if any).

Select Name, Train_name
From Passengers P
Left Join Reservations R
On P.Passenger_id = R.Passenger_id
Left Join Trains T
On R.Train_id = T.Train_id

--38. Show all trains and the number of passengers booked in each.

Select Train_name, Count(R.Passenger_id) As Total_Passengers
From Trains T
Left Join Reservations R
On T.Train_id = R.Train_id
Group By Train_name

--39. Find all passengers who booked Rajdhani Exp.

Select Name
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Join Trains T
On R.Train_id = T.Train_id
Where Train_name = 'Rajdhani Exp'

--40. List passenger names with their travel_date and status.

Select Name, Travel_date, Status
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id

--41. Find the top 2 highest fare reservations.

Select Top 2 *
From Reservations
Order By Fare Desc

--42. Find the train with the lowest average fare.

Select Top 1 Train_id, Avg(Fare) As Average_Fare
From Reservations
Group By Train_id
Order By Average_Fare

--43. Show the train(s) where total distance travelled by all passengers > 1000 km.

Select Train_name, Sum(Distance_km) As Total_Distance
From Trains T
Join Reservations R
On T.Train_id = R.Train_id
Group By Train_name
Having Sum(Distance_km) > 1000

--44. Find passengers whose reservation status is 'Waiting'.

Select Name
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Where Status = 'Waiting'

--46. Show all passengers whose age is between 20 and 40.

Select *
From Passengers
Where Age Between 20 And 40

--47. Find trains that start from Kolkata or Chennai.

Select *
From Trains
Where Source In ('Kolkata','Chennai')

--48. Show all reservations made after 2025-09-05.

Select *
From Reservations
Where Travel_date > '2025-09-05'

--49. Display passengers whose name starts with 'A'.

Select *
From Passengers
Where Name Like 'A%'

--50. List passengers whose city is NOT Delhi.

Select *
From Passengers
Where City <> 'Delhi'

--51. Show the 3 youngest passengers.

Select Top 3 *
From Passengers
Order By Age

--52. Show the 2 longest-distance trains.

Select Top 2 *
From Trains
Order By Distance_km Desc

--53. Display the 5 most expensive reservations (highest fare).

Select Top 5 *
From Reservations
Order By Fare Desc

--54. List trains in alphabetical order of train_name.

Select *
From Trains
Order By Train_name

--55. Show passengers sorted by age (youngest first).

Select *
From Passengers
Order By Age

--56. Find the average fare of all reservations.

Select Avg(Fare) As Average_Fare
From Reservations

--57. Count the total number of male passengers.

Select Count(*) As Total_Male
From Passengers
Where Gender = 'M'

--58. Show the maximum distance among all trains.

Select Max(Distance_km) As Maximum_Distance
From Trains

--59. Find the total number of Sleeper class reservations.

Select Count(*) As Total_Sleeper
From Reservations
Where Class = 'Sleeper'

--60. Find the total fare paid by passengers from Mumbai.

Select Sum(Fare) As Total_Fare
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Where City = 'Mumbai'

--61. Count the number of reservations per status (Confirmed/Waiting/Cancelled).

Select Status, Count(*) As Total_Reservations
From Reservations
Group By Status

--62. Find the total number of passengers per gender.

Select Gender, Count(*) As Total_Passengers
From Passengers
Group By Gender

--63. Show the average fare for each class.

Select Class, Avg(Fare) As Average_Fare
From Reservations
Group By Class

--64. Display the number of trains starting from each source city.

Select Source, Count(*) As Total_Trains
From Trains
Group By Source

--65. Show total reservations grouped by travel_date.

Select Travel_date, Count(*) As Total_Reservations
From Reservations
Group By Travel_date

--66. Show passenger name, city, and train_name they booked.

Select Name, City, Train_name
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Join Trains T
On R.Train_id = T.Train_id

--67. List all reservations with passenger name and status.

Select Name, Status
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id

--68. Show train_name and number of confirmed passengers on it.

Select Train_name, Count(*) As Total_Confirmed
From Trains T
Join Reservations R
On T.Train_id = R.Train_id
Where Status = 'Confirmed'
Group By Train_name

--69. Display all passengers with train_name (if booked, else show NULL).

Select Name, Train_name
From Passengers P
Left Join Reservations R
On P.Passenger_id = R.Passenger_id
Left Join Trains T
On R.Train_id = T.Train_id

--70. Find which passengers booked Garib Rath train.

Select Name
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Join Trains T
On R.Train_id = T.Train_id
Where Train_name = 'Garib Rath'


--71. Show train_id and total fare collected, but only where fare > 1000.

Select Train_id, Sum(Fare) As Total_Fare
From Reservations
Where Fare > 1000
Group By Train_id

--72. List source cities that have more than 1 train.

Select Source, Count(*) As Total_Trains
From Trains
Group By Source
Having Count(*) > 1

--73. Find passengers grouped by city where count > 1.

Select City, Count(*) As Total_Passengers
From Passengers
Group By City
Having Count(*) > 1

--74. Show classes that earned more than 2000 fare in total.

Select Class, Sum(Fare) As Total_Fare
From Reservations
Group By Class
Having Sum(Fare) > 2000

--75. List trains that have at least 2 passengers booked.

Select Train_name, Count(*) As Total_Passengers
From Trains T
Join Reservations R
On T.Train_id = R.Train_id
Group By Train_name
Having Count(*) >= 2


--76. Find the passenger(s) with the highest age.

Select Max(Age)
From Passengers

--77. Show the train(s) with the shortest distance.


Select Min(Distance_km)
From Trains


--78. Find the reservation(s) with the lowest fare.


Select Min(Fare)
From Reservations

--79. List passengers who paid above the average fare.

Select Name, Fare
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Where Fare >
(
Select Avg(Fare)
From Reservations
)

--80. Find trains whose distance is above the average train distance.

Select *
From Trains
Where Distance_km >
(
Select Avg(Distance_km)
From Trains
)

--81. Show all reservations in September 2025.

Select *
From Reservations
Where Travel_date Between '2025-09-01' And '2025-09-30'

--82. Find the earliest travel_date booked.

Select Min(Travel_date) As Earliest_Travel_Date
From Reservations

--83. Find the latest travel_date booked.

Select Max(Travel_date) As Latest_Travel_Date
From Reservations

--84. Count how many reservations are made per day.

Select Travel_date, Count(*) As Total_Reservations
From Reservations
Group By Travel_date

--85. List passengers who booked tickets on the same date.

Select P.Name, R.Travel_date
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Where R.Travel_date In
(
Select Travel_date
From Reservations
Group By Travel_date
Having Count(*) > 1
)
Order By R.Travel_date

--86. Show passenger name, train_name, and distance travelled.

Select Name, Train_name, Distance_km
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Join Trains T
On R.Train_id = T.Train_id

--87. Find the city that contributed the highest number of passengers.

Select Top 1 City, Count(*) As Total_Passengers
From Passengers
Group By City
Order By Total_Passengers Desc

--88. Display each train and its average fare (Confirmed only).

Select Train_name, Avg(Fare) As Average_Fare
From Trains T
Join Reservations R
On T.Train_id = R.Train_id
Where Status = 'Confirmed'
Group By Train_name

--89. Show passengers who booked tickets in more than one class.

Select Name,Count(class)
From Passengers P
Join Reservations R
On P.Passenger_id = R.Passenger_id
Group By Name
Having Count(class) > 1

--90. Find train_name with maximum number of reservations.

Select  Train_name, Count(*) As Total_Reservations
From Trains T
Join Reservations R
On T.Train_id = R.Train_id
Group By Train_name
Order By Total_Reservations Desc