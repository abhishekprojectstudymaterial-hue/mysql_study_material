#creating database
create database Qadbt;
#point to database  acts like pointer
use Qadbt;

#create table 
create table Employeeinfo(name varchar(20),id int, location varchar(20), age int);
describe Employeeinfo;

insert into Employeeinfo values('sam', 5, 'newjersey',21,"female");
insert into Employeeinfo values('nam', 2, 'newyork',22);
insert into Employeeinfo values('tam', 3, 'florida',23);
insert into Employeeinfo values('nam', 4, 'charlotte',24);
insert into Employeeinfo values('lam', 5, 'texas',25);

select name , id, location, age from Employeeinfo;
select name , age from Employeeinfo;

select * from Employeeinfo;

#altering table, update, drop , delete , alter using  modify or drop 
#ddl i.e. data defination language 
#command to add column to table use"alter"
alter table Employeeinfo add gender varchar(10);
select * from Employeeinfo;

describe Employeeinfo;
#command to alter modify column to update table
alter table Employeeinfo modify gender varchar(20);
describe Employeeinfo;

#delete column from table 
alter table Employeeinfo drop gender;
describe Employeeinfo;

# to update schema of table we need to use alter 
# to udpate date of table we need to use update
select * from Employeeinfo;
update Employeeinfo set gender="female" where name="sam";
update Employeeinfo set gender="male" where name="ram";
update Employeeinfo set gender="male" where name="tam";
update Employeeinfo set gender="male" where name="nam";

#delete  row in table 
delete from Employeeinfo where name='sam';

#delete complete table; 
drop table  Employeeinfo;

#delete complete database;
create database sample;
use sample; 
drop database sample; 

#sql logical operators to retrieve data



