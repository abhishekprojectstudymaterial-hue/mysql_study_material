-- union  - will club the duplicate into one single entry
create table college
(id int(50), name varchar(50));

insert into college values(53,'tim');
insert into college values(643,'ben');
insert into college values(223,'tam');
insert into college values(574,'sam');
insert into college values (422, 'ram');
select * from college;

select * from results;

create table results
(id int(50), name varchar(50));
insert into results values(53,'tim');
insert into results values(643,'ben');
insert into results values(223,'tam');
insert into results values(574,'sam');
insert into results values (422, 'ram');
insert into results values (24, 'harsh');
insert into results values (9803, 'joepp');
select * from college union (select * from results);

-- union all - will club as is i.e. even if there are duplicate values it will display after clubing two table
select * from college union all (select * from results);

-- intersect ---
select * from college where id in (select id from results);


-- exists 
-- first query 2 will be executed if the query two returns true only then query one will be triggered 
-- they want details of complete college              if the person belongs to specific college
select * from college where exists (select * from results where name="ram");

-- case 
create table marks
(score int(50), name varchar(50));

insert into marks values(45,'tina');
insert into marks values(23,'tim');
insert into marks values(64,'harsh');
insert into marks values(65,'tam');
insert into marks values(98,'sam');
insert into marks values (34, 'jack');
select * from marks;

drop table  marks;

select score,case name 
when 'tim' then score*2
when 'sam' then score-25
when 'tina' then score*3
else score
end
'New score', name from marks;

-- constraints Not null
create table constab(flightname varchar(20), flightid integer not null);
describe constab;
insert into constab values("indigo",null);

-- contrainsts default
create table constab2(name varchar(20), age int default 25);
describe constab2;
insert into constab2 (name) values ("jack");
select * from constab2;

-- contrainsts Unique
create table constab3(name varchar(20), age int unique);
describe constab3;
insert into constab3 values ("jill", 23);
insert into constab3 values ("jill", 23);
select * from constab3; 

-- not working need to check what is the problem also have tried auto_increment for empid key but still the error exists
create table constab4(  empid INT AUTO_INCREMENT,name varchar(30), branch varchar(20),primary key (empid));
insert into constab4 values ("john", "ulwe");
describe constab4;
select * from constab4; 

