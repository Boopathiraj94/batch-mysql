-- syntax create database
-- create database database_name
-- Example
create database krct_college;

-- drop database
-- syntax => drop database database_name
drop database krct_college;

-- select database
-- syntax => use database
use krct_college;
-- how to create the table?
-- row & column
-- syntax:
-- create table table_name (col1 datatype, col2 datatype,col3 datatype,......);
create table college_info(college_code int,
name varchar(100),
address text ,
phone varchar(20),
founder varchar(50),
created_at timestamp);
-- category => ug,pg , course , students 
-- describe the table
desc college_info;
/* -------------------------------*/

-- insert
-- syntax:
-- insert into table_name (col1,col2,col3,col4,....) values (value1,value2,value3,valu4,...)
insert into college_info (college_code,name,address,phone,founder,created_at)
values (5004,'KRC','Trichy','998956465','Ramakrishna','2025-10-08');

-- multiple rows
/* insert into table_name (col1,col2,col3,col4,....) values (value1,value2,value3,valu4,...),
(value1,value2,value3,valu4,...),
(value1,value2,value3,valu4,...) */

insert into college_info (college_code,name,address,phone,founder,created_at) values
(5005,'KRC1','Trichy','998956465','Ramakrishna','2025-10-08'),
(5006,'KRC2','Trichy','998956465','Ramakrishna','2025-10-08'),
(5007,'KRC3','Trichy','998956465','Ramakrishna','2025-10-08');

-- select 
-- select * from table_name;
select * from college_info;
-- select particular columns
-- select col1,col2,col3... from table_name;
select name,address,phone from college_info;

-- update query;
-- update table_name set col1= 'value1', col2 =value2,..... (update All)
-- update table_name set col1= 'value1', col2 =value2,..... where column(id) = value 
update college_info set phone='9994339588', name = 'KRCE' where college_code = 5005;
-- update college_info set address='chennai' 
-- delete query;
-- delete from table_name (delete all)
-- delete from table_name where col = value (particular)
delete	 from college_info where college_code = 5006;

 create table category(
  category_id int,
  category_name varchar(50)
 );
 
 drop table category;
 
 select * from college_info;
 -- TRUNCATE TABLE table_name;
 truncate table college_info;

-- ALTER TABLE table_name ADD column_name datatype;
 alter table college_info add university varchar(100);
  alter table college_info add email int;
desc college_info;

-- ALTER TABLE table_name DROP COLUMN column_name;
alter table college_info drop column email;
-- ALTER TABLE table_name MODIFY COLUMN column_name datatype;
alter table college_info modify column email varchar(100);
-- Alter table table_name change column old_name new_name datatype;

alter table college_info change column email email_id varchar(150);

create table students (
student_id int,
student_name varchar(100),
student_dob date,
student_class varchar(50),
student_section varchar(5),
student_fees double,
is_active tinyint,
created_at timestamp default current_timestamp()
)

select * from students;

insert	 into students 
(student_id,student_name,student_dob,student_class,student_section,is_active)
values 
(1,'Naveen1','2002-05-10','BE-IT','A',1),
(2,'Denish','2003-05-12','BE-IT','B',1),
(3,'surendhar','2002-04-09','BE-CSE','A',1),
(4,'Kabilesh','2004-07-01','BE-CSE','B',1),
(5,'Prajula','2005-05-10','BE-ECE','C',1);

update  students set student_fees = 5000;
select * from students where student_section = 'A';
select * from students where student_id <= 3;
select * from students where student_dob = '2002-05-10';
-- unique records (distinct)
select distinct student_class from students;
-- and , or , not
select * from students where student_class ='BE-IT' and student_section='C';

select * from students where student_class='BE-IT' and student_fees >4000 and student_section = 'a';

select * from students where (is_active = 1 or student_section='A') and student_class='BE-IT' ;

select * from students where not student_section = 'A';
select * from students where  student_section != 'A';

select * from students where student_class='BE-IT' or student_class = 'BE-CSE';

select * from students where student_class in ('BE-IT','BE-CSE');
select * from students where student_class not in ('BE-IT','BE-CSE') and student_section = 'B';
-- asc & desc
select * from students order by student_name asc;
select * from students order by student_name desc;
select * from students where student_class in ('BE-IT','BE-CSE')
 order by student_name asc,student_section desc;
-- limit
select * from students limit 3;
select * from students where student_class in ('BE-IT','BE-CSE') limit 2;
select * from students where student_class in ('BE-IT','BE-CSE')
 order by student_name asc,student_section desc limit 4;
 
-- null
select * from students where student_fees is null;
select * from students where student_fees is not null;

update students set student_fees= 6000 where student_id = 1;
update students set student_fees= 6500 where student_id = 2;
update students set student_fees= 7000 where student_id = 3;
update students set student_fees= 4000 where student_id = 4;
update students set student_fees= 8000 where student_id = 5;

-- 5000 to 8000

select * from students where student_fees >=5000 and student_fees <=8000;
select * from students where (student_dob >='2003-01-01' and student_dob <= '2005-12-31')
and student_section = 'B';
-- SELECT column_name(s) FROM table_name WHERE column_name BETWEEN value1 AND value2;

select * from students where student_fees between 5000 and 8000;
select * from students where student_dob between '2003-01-01' and '2005-12-31';

-- alias - as temp change the column and table name
select student_name as name , student_dob as dob , student_class as classname,
student_section as section
from students;
select student_name , concat(student_class,'  ',student_section) as class_section from students;

update students set student_fees = student_fees + 500;
select * from students;
select student_name , concat(student_class,'  ',student_section) as class_section,
 (student_fees+500) as fees from students;
 
use krct_college;
select * from students where student_name like 'n%';
select * from students where student_name like '%h';
select * from students where student_name like 'den%';
select * from students where student_name like '%ula';
select * from students where student_name like '%i%';
select * from students where student_name like 'N_v%';
select * from students where student_name like '__v%';
select * from students where student_name like '%s_';
select sum(student_fees) as total_fees , 
min(student_fees) as min_fees,
max(student_fees) as max_fees,
count(student_fees) as count_of_students
from students ;
select student_class, sum(student_fees),
 count(student_fees),
 min(student_fees),
 max(student_fees),
 avg(student_fees)
 from 
students group by student_class;
select student_class, count(student_fees) from 
students group by student_class;
 select student_class , count(student_class) from students where 
 student_class in('BE-IT','BE-CSE') group by student_class 
 having student_class = 'BE-IT';
 
 select student_class , count(student_class) from students where 
 student_class in('BE-IT','BE-CSE') group by student_class having
 count(student_class) >2
;
 select student_class , count(student_class) from students where 
 student_class in('BE-IT','BE-CSE','BE-ECE') group by student_class
 having count(student_class) >=1
 order by 
count(student_class) desc limit 2
;

create table staffs(staff_id int ,staff_name varchar(100) not null,
dob date not null,
age int not null,
district varchar(200) default 'Trichy',
created_at timestamp default current_timestamp()
);



drop table staffs;
select * from staffs;
insert into staffs(staff_id,staff_name,dob,age) values(1,'-','2000-10-20',0);
desc staffs;

create table salary(
salary_id int primary key auto_increment,
employee_name varchar(200),
amount double default 0,
created_at timestamp default current_timestamp()
);

create table salary(
salary_id int  auto_increment,
employee_name varchar(200),
amount double default 0,
created_at timestamp default current_timestamp(),
primary key(salary_id)
);

create table salary(
salary_id int  auto_increment,
employee_name varchar(200),
amount double default 0,
created_at timestamp default current_timestamp(),
constraint pk_salary_id  primary key(salary_id)
);

create table salary(
salary_id int ,
employee_name varchar(200),
amount double default 0,
created_at timestamp default current_timestamp()
);
desc salary;

alter table salary add primary key(salary_id);
alter table salary add constraint pk_salary_id primary key(salary_id);


create table books(
book_id int primary key auto_increment,
book_name varchar(200) not null,
serial_no varchar(100) unique key,
email varchar(100) unique key,
created_at timestamp default current_timestamp()
);

desc books;
insert into books(book_name,serial_no)
 values("Java","java1234555");
 select * from books;
 
drop table salary;
insert into salary(employee_name,amount,email) values("naveen",5000);
select * from salary;

create table persons(
person_id int primary key	auto_increment,
person_name varchar(100),
person_age int check(person_age >=18),
created_at timestamp default current_timestamp()
);
create table persons(
person_id int primary key	auto_increment,
person_name varchar(100),
person_age int,
address varchar(100),
created_at timestamp default current_timestamp(),
constraint ck_age check(person_age>18),
constraint ck_address check(address='Trichy')
);

drop table persons;
desc persons;
insert into persons (person_name,person_age,address) values("Kabilesh",19,'Trichy');
insert into persons (person_name,person_age,address) values("Kabilesh",20,'chennai');
select * from persons;

use krct_college;
create table employees(
employee_id int primary key	auto_increment,
name varchar(200) not null,
designation varchar(500) not null,
phone varchar(20) not null,
address text,
created_at timestamp default current_timestamp()
);

CREATE INDEX idx_name
ON employees (name);
desc employees;
create table salaries(
salary_id int primary key auto_increment,
emp_id int not null,
salary_amount double not null,
created_at timestamp default current_timestamp(),
foreign key(emp_id) references employees(employee_id)
);

insert into employees (name,designation,phone,address) 
values('Naveen','DEV','9994464654','Trichy'),
('denish','DESIGN','995544112','Trichy'),
('kabilesh','DEV','5623656546','Trichy');

select * from employees;

insert into salaries(emp_id,salary_amount)
values(2,20000),(1,40000),(3,50000);

insert into salaries(emp_id,salary_amount)
values(5,20000);

select * from salaries;
-- joins
-- select * from table1 join table2 on table1.column = table2.column
/* 
select t1.col1,t1.col2,t2.col4,t2.col5
 from table1 as t1 join table2 as t2 on t1.column = t2.column
 
 */
 
 select * from 
 employees join salaries 
 on employees.employee_id = salaries.emp_id;
 
  select e.employee_id,e.name,e.phone,e.address,s.salary_amount,s.created_at from 
 employees as e join salaries  as s
 on e.employee_id = s.emp_id;
 
delete from salaries where salary_id = 3;
select * from employees;
desc salaries;
alter table salaries drop  FOREIGN KEY  salaries_ibfk_1;

select * from salaries;

select e.employee_id,e.name,e.phone,e.address,s.salary_amount,s.created_at
from  employees as e left join salaries  as s
 on e.employee_id = s.emp_id;
 
 select e.employee_id,e.name,e.phone,e.address,s.salary_amount,s.created_at
from  employees as e right join salaries  as s
 on e.employee_id = s.emp_id;
 
 create table products(
 id int primary key auto_increment,
 product_name varchar(100) not null
 );
 
 insert into products(product_name) values('Pant');
 select * from products;
 create table sizes(
 size_id int primary key auto_increment,
 size_name varchar(50) not null
 );
 
 insert into sizes(size_name) values('S') ,('M'),('XL'),('XXL');
 select * from sizes;
 select p.product_name,s.size_name from products as p cross join sizes as s
 order by p.product_name asc;
 
 select e.employee_id,e.name,e.phone,e.address,s.salary_amount,s.created_at
from  employees as e left join salaries  as s
 on e.employee_id = s.emp_id
 union
 select e.employee_id,e.name,e.phone,e.address,s.salary_amount,s.created_at
from  employees as e right join salaries  as s
 on e.employee_id = s.emp_id;
 /* set autocommit = 0;
 use krct_college;
 select * from persons;
 START TRANSACTION;
 update persons set person_age = person_age+1; */
 
 rollback;
 
 create table category(id int primary key auto_increment ,
 category_name varchar(100) not null,
 parent_id int 
 );
 
 insert into category (category_name) values("Juice");
 
 insert into category (category_name,parent_id) values
 ("apple juice",3),('Lemon Tea',1),('black coffee',2),('cold coffee',2);
 
  
  select t1.id , t1.category_name,
  t2.category_name  as "sub category"
  from category as t1 ,category as t2 where t1.id = t2.parent_id ;
  
  update category set parent_id = 7 where id = 8;
   select * from category;
 set autocommit = 0;
 
 start transaction;
 insert into category (category_name) values("Candy");
  start transaction;
  update category set parent_id = 2 where id= 8;
  commit;
  
 rollback;
 
 select curdate();
 select current_time();
 select current_timestamp();
 
 select current_user();
 
 select current_date();
 
 select adddate('2023-10-26',3);
 select * from employees where date_format(created_at, '%Y-%m-%d') = '2025-11-16';
 select date_format(created_at, '%d-%m-%Y') from employees;
 
 -- SELECT DATE_FORMAT(NOW(), '%W, %M %D, %Y %h:%i:%s %p') AS formatted_date; 
 
 select DAYOFMONTH(now());
 select DAYOFWEEK(now());
 select DAYOFYEAR(now());
 /*
 subquery 
=========
A subquery in MySQL is a SELECT statement nested within another SQL statement. 

It is enclosed in parentheses and executed first, with its result then used by the outer query.

Subqueries are used to perform complex data filtering, aggregation, and manipulation.

Syntax
select * from table where col = (select name from table2) 1
 
 */
 use krct_college;
 select * from salaries;
 --  those whose are get the salary above avg salary ?
 -- we will go to the subquery
 select * from employees;
 -- ===========================
 select * from salaries 
 where salary_amount < (select avg(salary_amount) from salaries);
 
select e.name,e.designation,e.address,s.salary_amount
from salaries  as s inner join employees as e
on s.emp_id = e.employee_id
where s.salary_amount > (select avg(salary_amount) from salaries);

select e.employee_id,e.name,e.designation,e.address,s.salary_amount
from salaries  as s inner join employees as e
on s.emp_id = e.employee_id
where s.salary_amount in (select emp_id from salaries where emp_id=2);

select e.employee_id,e.name,e.designation,e.address,s.salary_amount
from salaries  as s inner join employees as e
on s.emp_id = e.employee_id
where e.employee_id =  any (select emp_id from salaries);

 --  any <=> multiple and / in ()
 --  all <=> multiple not in ()
 
 select e.employee_id,e.name,e.designation,e.address,s.salary_amount,
 (select avg(salary_amount) from salaries) as "AVG SALARY",
 (select min(salary_amount) from salaries) as "min salary",
 (select max(salary_amount) from salaries) as "max salary"
from salaries  as s inner join employees as e
on s.emp_id = e.employee_id ;
select * from salaries;
 select * from employees;
 -- drawbacks => slow
 
 -- case when
 use krct_college;
 select * from students;
 --  () ? true : false
 select student_name ,student_fees,
 (case 
	 when (student_fees = 6500) then "equal to the  6500 fees"
     when (student_fees > 6500) then "greater than to the 6500 fees"
     when (student_fees < 6500) then "less than to th 6500 fees"
     end) as "fees"
from students;

select * from students;
 
 select student_name,
 (case 
	when (student_class = 'BE-IT') then concat(student_class," - ",student_section)
    when (student_class = 'BE-CSE') then concat(student_class," - ",student_section)
    when (student_class = 'BE-ECE') then concat(student_class," - ",student_section)
    else "" 
end) as "Student class with section"
from students;

select 
(case when student_class='BE-IT' then student_name end) as 'BE-IT',
(case when student_class='BE-CSE' then student_name end) as 'BE-CSE',
 (case when student_class='BE-ECE' then student_name end) as 'BE-ECE'
 from students;
 
 -- trigger
 select * from employees;
 select * from employees_audit;
 create table employees_audit(
    employee_id int primary key auto_increment,
    name varchar(200),
    designation varchar(200),
    phone varchar(20),
    address text,
    created_at timestamp default current_timestamp()
 );
 alter table employees_audit add new_emp_id int; 
 alter table employees_audit add action_types varchar(100);
 desc employees_audit;
 DELIMITER //
  create trigger employee_audit_tigger_after
  after insert on employees
  for Each row
  begin
	insert into employees_audit(new_emp_id,action_types) values(NEW.employee_id,"INSERT");
  end
  //
 DELIMITER ;
 
 DELIMITER //
  create trigger employee_audit_tigger_before_delete
  before delete on employees
  for Each row
  begin
	insert into employees_audit(name,designation,
    phone,address,
    new_emp_id,action_types)
    values(OLD.name,OLD.designation,OLD.phone,OLD.address,OLD.employee_id,"DELETE");
  end
  //
 DELIMITER ;
 
 insert into employees(name, designation, phone,address)
 values ('raja','Tester','5454654','Trichy');
 select * from employees_audit;
 select * from employees;
 update employees set name='raja K' , designation='DEVELOPER',
 phone='9994339155', address ='Chennai' where employee_id =4;
 
 delete from employees where employee_id =4;
 select * from books;
 
 delimiter //
 create procedure simple_pro()
 begin
 select * from books;
 end
 //
 delimiter ;
 call simple_pro();
 select * from students;
 
 delimiter $$
  create procedure filter_class_wise(
  in depart varchar(100)
  )
  begin
    select * from students where student_class = depart;
  end
 $$
 delimiter ;
 
 call filter_class_wise('BE-DDD');
 
 delimiter $$
 create procedure ss(
 in givenby int,
 inout finalval int 
 )
 begin
	set finalval = finalval + givenby;
 end
 $$
 delimiter ;
 drop procedure ss;
 set @jj = 2;
 call ss(10,@jj);
 select @jj;
 
 
  delimiter $$
  create procedure curd_op(
  in s_id int ,
  in s_name varchar(100),
  in action_type varchar(50)
  )
  begin
    if action_type = 'INSERT' then
      insert into sizes(size_name) values(s_name);
    elseif action_type = 'UPDATE' then
     update sizes set size_name=s_name where size_id = s_id;
	elseif action_type = 'delete' then
     delete from sizes where size_id = s_id;
	elseif action_type ='selectall' then
	 select * from sizes;
     elseif action_type = 'filter_id' then
     select * from sizes where size_id = s_id;
	end if;
  end 
  $$
  delimiter ;
 
 drop procedure curd_op;
call curd_op(NULL ,"xl size" , "INSERT");
call curd_op(5 ,"XL-SIZE" , "update");
call curd_op(5 ,"XL-SIZE" , "delete");
call curd_op(5 ,"XL-SIZE" , "selectall");
call curd_op(1 ,"XL-SIZE" , "filter_id");
 select * from sizes;
 
 -- mysql end
 
 
 
 
 
 