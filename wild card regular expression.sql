#%_  abcd   A5
-- _b%  return all word where second character is b
-- __C%  return all word where third character is c

-- print the names with 3 letters where 1st letter be d
-- d__

#we need to use like operator when ever we are using regular expression
use world;
select * from city;

#return name whose starting character of name starts with a
#they are also called as wild cards
select Name from city where name like 'A%';
#return name whose starting character of countryCode starts with a
select name from city where countrycode like 'A%';

select countrycode from city where countrycode like 'A%';
select countrycode from city where countrycode like '__T%';
select countrycode from city where countrycode like '_A%';
select countrycode from city where countrycode like '_A_%';
select countrycode from city where countrycode like 'K__%';

-- use case banking domain
-- if we need to fetch details of employee from florida whose country code maye start from f% -- 

