create table product 
(PID INT,
Pname varchar(30),
city varchar(30),
quantity int,
salesunit int)

INSERT INTO Product (PID, Pname, city, quantity, salesunit) VALUES
(114,'Smart Phone','Vadodara',0,0),
(113,'Smart Phone','Vadodara',25,15)
(101, 'Laptop', 'Mumbai', 25, 15),
(102, 'Mouse', 'Delhi', 100, 75),
(103, 'Keyboard', 'Ahmedabad', 80, 50),
(104, 'Monitor', 'Bengaluru', 40, 28),
(105, 'Printer', 'Chennai', 20, 12),
(106, 'Scanner', 'Pune', 18, 10),
(107, 'Webcam', 'Hyderabad', 60, 35),
(108, 'Speaker', 'Surat', 45, 30),
(109, 'Headphones', 'Vadodara', 70, 55),
(110, 'USB Drive', 'Jaipur', 150, 120),
(111, 'External HDD', 'Kolkata', 30, 18),
(112, 'Projector', 'Indore', 15, 8)

select * from product 

--1. Find all products that have a Quantity greater than the average quantity of allproducts

select * from product 
where quantity >
(select avg(quantity) from product)

--2. Display the ProductName of products sold in the same city as 'Laptop'.

select pname from product 
where city = 
(select city from product 
where pname = 'laptop')

--3. Find the details of the products with the maximum Quantity.

select * from product 
where quantity = 
(select max(quantity) from product)

--4. List products whose salesUnit is higher than the salesUnit of ProductID 5.

select * from product 
where salesunit > 
(select salesunit from product where pid = '105')

--5. Find products that have a lower Quantity than the minimum Quantity found in'Vadodara'.

select * from product
where quantity < 
(select min(quantity) from product where city = 'vadodara')


--6. Display products whose salesUnit is greater than the average salesUnit of productsin 'Mumbai'

select * from product
where salesunit >
(select avg(salesunit) from product where city = 'mumbai')


--7. Find the product name with the lowest salesUnit.


select pname from product 
where salesunit = 
(select min(salesunit) from product)

--8. List all products sold in cities that have more than 50 total Quantity across all theirproducts.

select * from product 
where city in 
(select city from product group by city  having sum( quantity) > 50 )

--9. Show products whose Quantity is exactly equal to the salesUnit of 'Smartphone'.


select * from product 
where quantity = 
(select salesunit from product where pname = 'smart phone')

--10. Find the city which has the product with the highest salesUnit.


select city from product 
where salesunit = 
(select max(salesunit) from product ) 

--11. Find all products sold in cities where at least one product has a Quantity of zero. 

select * from product
where city IN 
(select city  from product where quantity = 0 )




--12. List products whose salesUnit is greater than the salesUnit of all products in 'Surat'. 

select  * from product 
where salesunit > All
(select salesunit from product where city = 'SURAT')

--13. Find products that belong to cities where the average salesUnit is greater than 10. 

select * from product 
where city in
(select city from product 
group by city 
having avg(sale
sunit)>10)

--14. Display products that have a Quantity greater than any product's Quantity in 'Pune'. 

select * from product
where quantity > any
(select quantity from product where city ='Pune')


--15. Find all products whose ProductName is the same as any product sold in 'Ahmedabad'. 

select * from product 
where pname = any
(select pname from product where city ='Ahmedabad') 

--16. Select products where the Quantity is greater than the average Quantity of their own city. 

select * from product P1
where quantity  >
(select  avg(quantity) from product p2 where p1.city=p2.city)

--17. Find cities where the total salesUnit is higher than the total salesUnit of 'Vadodara'. 

select city from product group by city
having sum(salesunit) > 
(select sum(salesunit) from product where city = 'Vadodara')



--18. List products that are sold in the city that has the maximum variety (count) of products.


select * from product
where city = 
(select top 1 city from product 
group by city 
order by count( *) desc)



--19. Find the second highest Quantity from the Product table using a subquery. 

select max(quantity) from product 
where quantity < 
(select max(quantity) from product)


--20. Display the ProductName and a calculated column showing the difference between 
--its Quantity and the global average Quantity.

select pname, quantity ,
quantity -  
(select avg(quantity) from product) as difference  from product 








