use Business;
create table citizenloc(Name varchar(20), Location varchar(20));
insert into citizenloc values('rahul','california');
insert into citizenloc values('george','california');
insert into citizenloc values('flex','texas');
insert into citizenloc values('steve','california');
insert into citizenloc values('husain','california');
insert into citizenloc values('alex','chicage');

Select * from citizenloc;

create table citizens(Name varchar(20),age int(50), exp int(50));
insert into citizens values('rahul',34, 6);
insert into citizens values('subash',34, 6);
insert into citizens values('george',41, 10);
insert into citizens values('flex',23, 15);
insert into citizens values('husian',10, 0);
insert into citizens values('steve',24, 7);
insert into citizens values('alex',60, 30);
Select * from citizens;

-- subqueries
-- what is the age of the people located in texas:
select age from citizens where name =(select name from citizenloc where location="texas");
select * from citizens where name =(select name from citizenloc where location="chicage");
select age, exp  from citizens where name =(select name from citizenloc where location="chicage");

-- Experience of the people located in chicago 
select name, exp  from citizens where name =(select name from citizenloc where location="chicage");
select name, exp  from citizens where name in (select name from citizenloc where location="california");

-- note: equal can only be use when only one row or name will be returned in case there are multiple entires returned will have to use "in" operator 

-- Name and location of the person whose age is 41 ?
select name, Location from citizenloc where name=(select name from citizens where age="41");

-- joins
-- What is a JOIN?
-- A JOIN combines rows from two or more tables side by side based on a related column.

-- Summary Table
-- JOIN Type	Description
-- INNER JOIN	Only matching rows
-- LEFT JOIN	All left + matching right
-- RIGHT JOIN	All right + matching left
-- FULL JOIN	All rows from both tables
-- CROSS JOIN	Every combination
-- SELF JOIN	Table joined to itself
-- NATURAL JOIN	Auto-match by column names


-- join works better than subqueries , used while sql tunning
select c.name, cl.location, c.age from citizens as c join citizenloc as cl on c.name=cl.name;
-- using join with where clause-- 
select c.name, cl.location, c.age from citizens as c join citizenloc as cl on c.name=cl.name where location="california";

-- subqueries and joins
-- need total employees count of a company which is established in a year 1990
-- select c.name ,sum(c.employees), c.branch, e.year from company as c join Established as e on c.Name=e.Name group by c.Name having e.year ="1990";
-- select c.name ,e.year, sum(c.employees) from company as c join Established as e on c.Name=e.Name group by c.Name having e.year ='1990';
-- need toatl employees count of a acompany which is established in a year 1990
select c.name ,sum(c.employees) from company as c join Established as e on c.Name=e.Name where c.name="google" group by c.name;
-- min employeees preset in a branch for all companies established afer 1990
select c.name ,min(c.employees) from company as c join Established as e on c.Name=e.Name where e.year>1990 group by c.name;
-- having name = ( select name from established where year ="1990");

select c.name , e.year , min(c.employees) from company as c join established as e on c.name=e.name group by c.name having e.year>1990;

-- inner join [only match is found]
select s.name, s.id, s.gender , s.age, g.grade from student s inner join grades g  on s.id= g.id;

-- right join [return all right table rows and give null if no map found in left table ]
select s.name, s.id, s.gender , s.age, g.grade from student s right join grades g  on s.id= g.id;

-- left join [ return all left table rows and give null , if no map found in right table ]
select s.name, s.id, s.gender , s.age, g.grade from student s left join grades g  on s.id= g.id;



create table company(Name varchar(20), Branch varchar(20), employees int(50));
insert into company values('QAClickAcademy','US', 20);
insert into company values('Google','Us',500);
insert into company values('Yahoo','Canda',250);
insert into company values('Google','India',400);
insert into company values('QAClickAcademy','India',75);
insert into company values('QAClickAcademy','UK',10);
insert into company values('QAClickAcademy','Canada',30);
insert into company values('Yahoo','US',200);
insert into company values('Yahoo','India',150);
insert into company values('Facebook','US',50);
Select * from company;

create table Established(Name varchar(20), year int(50));
insert into Established values('QAClickAcademy',2010);
insert into Established values('Google',1990);
insert into Established values('Yahoo',1992);
insert into Established values('Facebook',1992);
Select * from Established;
Select * from company;



