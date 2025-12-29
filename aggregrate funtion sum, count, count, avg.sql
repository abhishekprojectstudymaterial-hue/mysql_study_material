create database Business;
use Business;
create table Transactions(Month varchar(50),Day int(50),Amount int(50),branch varchar(50));		
describe  transactions;
insert into Transactions values('feb', 13, 124,'banglore');
insert into Transactions values('feb', 17, 20400,"chicago");
insert into Transactions values('feb', 212, 320,"sydney");
insert into Transactions values('mar', 22, 9600,"banglore");
insert into Transactions values('mar', 16, 5200,"chicago");
insert into Transactions values('april', 12, 23,"sydney");
insert into Transactions values('Jan', 13, 666,"banglore");
insert into Transactions values('may', 2, 3111,"sydney");
insert into Transactions values('may', 1, 99999,"paris");
insert into Transactions values('Jan', 12, 2000,"paris");

select * from transactions;

#aggregrate functions used: sum , max , min , count, avg, count,
-- # having and where clause 
-- # use having when need to check details on aggregate funtion 
-- example :
--  select count(*) , month from transactions group by month having count(*)<2;

-- Get Total Sum of amount  generated for each month
 select sum(Amount) , Month from Transactions group by month;
 -- get total sum of amount generated for particular month
 select sum(Amount), Month from Transactions where month='Jan' Group By Month;
 
 #Get Maximum Transaction generated for each month
 select max(amount), Month from transactions group by month;
select max(amount), Month from transactions where month='feb' group by month; 

 #Get Manimum Transaction generated for each month and particular month
 select min(amount), month from transactions group by month;
 select min(amount), month from transactions where month='feb' group by month;
 
 select avg(amount), branch from transactions group by branch;
 Select Min(amount), branch from Transactions group by branch;
 Select Min(amount),Month,  branch from Transactions group by branch, month;
 
  #Get Average Amount generated for each month
  select avg(amount), month from transactions group by Month;
  
  #No of Transactions occurred for each month (i.e. no of records retreived for month)
  select count(*) , month from transactions group by month;
  
  #Get the Transactions which occurred less than 2 for any month
  select count(*) as count2 , month from transactions group by month having count2<2;
  select count(*) , month from transactions group by month having count(*)<2;
  
--   where clause is applied on tables 
--   having clause is applied on results i.e. use with aggregartors
  #Get Total Sum of amount  generated for each month only in Bangalore or Chicago branches
select sum(amount) , month from transactions where branch in ("banglore","chicago") group by month;
select sum(amount), month from transactions where branch='banglore' or branch='chicago' group by month;  
select sum(amount), month from transactions where branch='banglore' or branch='chicago' group by month having sum(amount)<20000;  
  
-- delete from transactions where branch="bangalore" and Month=""

-- sequence need to followed while constructing query
-- select 
-- where 
-- group 
-- having 



-- Get the month which has total sale amount lesss than 1000 when I combine both sydney and paris branches
  
  
  
   
  
  

 
 
 






