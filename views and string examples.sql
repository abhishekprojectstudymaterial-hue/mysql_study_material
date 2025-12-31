use business;

select * from company;

create view google_infoNamegoogle_info as 
select * from company where name="google";

select * from google_info;

create view Avg_company as
select name, employees, branch from company group by name, employees, branch having employees < (select avg(employees) from company);
-- or
select name, employees, branch from company where employees < (select avg(employees) from company) group by name, employees, branch;

select * from Avg_company;


-- concat
select concat(Name,Branch) as Branches from company;


-- substring i.e. print all letter from 7 letter onward
select substr(Name, 7) as Branches from company;
select substr(Name, 8) from company where name="qaclickacademy";
-- substring  i.e. print substring with starting index and ending index
select substr(Name, 7,5) from company where name="qaclickacademy";

-- replace the value passed as second argument with value passed as third argument
select replace(Name, 'Aca', 'c') from company where name="qaclickacademy";

-- return the length of the word in particular row
select length(Name) from company; 
select length(Name) from company  where name="qaclickacademy";

-- trim i.e. will trim the white space before start and end of string
Select  trim('         king   ');

-- how to get the firt three or four value of column 
select Name from company limit 3;










