use qadbt;
select * from employeeinfo;
select age,gender from employeeinfo;

#fetch unique name in entire table 
select distinct name from employeeinfo;

#get the employees name of neyork;
select name from employeeinfo where location="newyork";
insert into Employeeinfo values('abhi', 7, 'newjersey',21,"female");

#and, or , in 
#get the employees name of newyork where there age should be more than 23;
select name from employeeinfo where location="newyork" and  age>"22";

#get the employeees name of florida where ethere age should be less than 23 or location is from charlotte
select name from employeeinfo where (location="florida" and age<22) or (location="charlotte");
select name from employeeinfo where (location="florida" and age<22) or (location="charlotte") or (location="newjersey");

select name from employeeinfo where id=1 or location="florida";

#Print the employnames whose age should be between 23 and 25 
#for in operator it will treat each value as condition i.e. 23 or 25
select name from employeeinfo where age in (23,25);
select name from employeeinfo where age in (23,24,25);
select name from employeeinfo where location in ("florida","newyork","newjersey");

# between operator
#print the employee names whose id lies between 1 and 1000 
select name from employeeinfo where id between 1 and 2;

# print the templyeenames less than 25 
# age<25 
# in(1,2,....25)
#between 0 and 25 
select name from employeeinfo where age not between 25 and 100;

#interview question should not return value from 25 to 100; 
select name from employeeinfo where id not between 25 and 100;











 
