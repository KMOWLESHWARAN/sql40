create database employee;
use employee;

create table employee(
	employee_id int,
    first_name varchar(40),
    last_name varchar(43),
    salary long,
    joining_data varchar(50),
    department varchar(50),
    primary key (employee_id)
);
drop table employee;
select *from employee;

insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(1,'Venkatesh ','S',100000,'08/28/2015','BANKING');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(2,'Ragavi  ','p',75000,'08/28/2015','BUSINESS');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(3,'Gopinath','c',50000,'03/02/2016','PHARMA');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(4,'Dinesh','G',50000,'03/02/2016','INSURANCE');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(5,'Saibabu','E',40000,'07/08/2017','SOFTWARE');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(6,'Hasan','S',29000,'07/08/2017','MANUFACTURING');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(7,'Divya','P',33000,'07/08/2017','HEALTHCARE');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(8,'Aravindan','R',40000,'07/08/2017','HEALTHCARE');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(9,'Sathish','MD',45000,'03/02/2016','AUTOMOBILE');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(10,'Prasanth','PKP',34000,'03/02/2016','INSURANCE');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(11,'Vijay','R',25684,'03/02/2016','BUSINESS');
insert into employee (employee_id,first_name,last_name,salary,joining_data,department) values(12,'Sivakumar','K',54789,'03/02/2016','SOFTWARE');

create table incentives(
	employee_ref_id int,
    incentive_date varchar(40),
    incentive_amount int,
    foreign key(employee_ref_id) references employee(employee_id)
);

insert into incentives (employee_ref_id,incentive_date,incentive_amount) values (1,'01-FEB-16',5000);
insert into incentives (employee_ref_id,incentive_date,incentive_amount) values (2,'01-FEB-16',3000);
insert into incentives (employee_ref_id,incentive_date,incentive_amount) values (3,'01-FEB-17',4000);
insert into incentives (employee_ref_id,incentive_date,incentive_amount) values (1,'01-JAN-17',4500);
insert into incentives (employee_ref_id,incentive_date,incentive_amount) values (2,'01-JAN-17',3500);

drop table incentives;
select *from incentives;

-- employee table = ET
-- Get all employee details from the employee table
		select *from employee;

-- Get First_name,Last_name from employee table
		select first_name,last_name from employee;

-- Get First_name from employee table using alias name " Employee name" 
		select first_name as fs from employee ;
        
-- Get First_name from employee table in upper case
		select UPPER(first_name) from employee;
        
-- Get First_name from employee table in lower case
		select LOWER(first_name) from employee;
        
-- Get unique department from employee table
		select distinct department from employee;
        
-- Select first 3 characters of First_name from employee
		select substring(first_name,1,3) from employee;
        
-- get position of 'a' in name ragavi from employee table
		select position('a' in first_name) from employee where first_name='ragavi';

-- get first_name from employee table after removing white space from rigth side
		select rtrim(first_name) from employee;

-- get first_name from employee table after removing white space from left side
		select ltrim(first_name) from employee;
        
-- get length of first name from employee table
		select length(first_name) from employee;
        
-- get first name from ET after replace a with $
		select replace(first_name,'a','$') from employee;
        
-- get f_n and l_n as a single s=column from ET seperayed by a'_'
		SELECT concat(first_name,'_',last_name) as fullname FROM employee e;
        
-- get firstname,joining year,joining month,joining date from ET
		select first_name,joining_data from employee;

-- get all employee details from ET order by f_n assending
		select *from employee order by first_name;
		select *from employee order by first_name;
        
-- get all employee details from ET order by f_n desc
		select *from employee order by first_name desc;
        
-- -- get all employee details from ET order by f_n assending and salary in descending
		select *from employee order by first_name asc,salary desc;
        
-- get employee detail from employee table where name is dniesh
		select *from employee where first_name='Dinesh';


-- get employee detail from employee table where name is dniesh and roy
		select *from employee where first_name='Dinesh'and 'Roy';

-- get employee detail from employee table where name not is dniesh and roy
		select *from employee where first_name<>'Dinesh' and 'Roy';

-- get ED from ET whose f_n with 's'
		select *from employee where first_name like 'S%';
        
-- get ED from ET whose f_n with 's'
		select *from employee where first_name like 'V%';
        
-- get ED from ET where salary is >60000
  select *from employee where salary>60000;
  
-- get ED from ET where salary is <80000
  select *from employee where salary<80000;

-- get ED from ET where first_name ends with n and name contains 4 letters
		select *from employee where first_name like '___n';
        
-- get ED from ET where first_name srts with j and name contains 4 letters
		select *from employee where first_name like 'j___';
        
-- get the ED from ET where salary between 50000 to 80000
		select *from employee where salary between 50000 and 80000;
        
-- get the ED from ET where name is ragavi and venkatesh
		select *from employee where first_name='Venkatesh' or first_name='Ragavi';
        
-- get l_n from ET after replacing special characters with white space
		select replace(last_name,'%',' ') from employee;
        
-- get department,total salary with respect to a department from ET
		select department,sum(employee.salary) total from employee group by department;
        
-- get department,total salary with respect to a department from ET order by total salary desc
		select department,sum(employee.salary) total from employee group by department order by total desc;
        
-- get department,total salary ,total no of employee in a department with respect to a department from ET order by total salary desc
		select department,sum(employee.salary) total,count(department) from employee group by department order by total desc;
        
-- get department wise avg salary in a asc order
		SELECT department,AVG(salary) AS avgg FROM employee GROUP BY department order by avgg;
        
-- get department and max salary
		SELECT department,max(salary) AS max FROM employee GROUP BY department order by max asc;
        
-- get department and min salary
		SELECT department,min(salary) AS min FROM employee GROUP BY department order by min asc;
        
-- 48
			select department,sum(employee.salary) as total from employee where salary>800000 group by department order by total asc;
            
-- 47
		select 
        substring_index(joining_data, '/',-1) as join_year,
        substring_index(joining_data, '/',1) as join_month,
        count(*) as employee_count 
        from employee
        group by  
        join_year, join_month
        order by 
        join_year, join_month;
        
-- 49
		select e.first_name,
        i.incentive_amount
        from 
        employee e
        join incentives i
        on e.employee_id = i.employee_ref_id;
        
-- 50
		select e.first_name,
        i.incentive_amount
        from 
        employee e
        join incentives i
        on e.employee_id = i.employee_ref_id
        where i.incentive_amount>3000;
        
-- 51
		select e.first_name,
        i.incentive_amount
        from 
        employee e
        left join 
        incentives i
        on
        e.employee_id = i.employee_ref_id;
        
-- 52
		select 
        e.first_name,
        ifnull(i.incentive_amount,0) as incentive_amount
        from 
        employee e
        left join 
        incentives i
        on
        e.employee_id = i.employee_ref_id;
        
-- 53
		select 
			e.first_name,
            i.incentive_amount
		from
			employee e
		left join
			incentives i
		on
			e.employee_id = i.employee_ref_id
		where
			i.incentive_amount is not null;
            
-- 54
		SELECT 
			e.first_name,
            (
				select max(i.incentive_amount)
                from incentives i
                where i.employee_ref_id = e.employee_id
            ) as max_incentive
            from employee e;
            
-- 55
		select salary
        from employee
        order by salary desc
        limit 2;
        
-- 56
		select salary 
        from employee order by salary desc 
	    fetch first n rows only;
        
-- 57
		select salary from employee where salary=(select max(salary) from employee WHERE salary < (SELECT MAX(salary) FROM employee)  );
-- 58
		select distinct salary
        from employee
    employee    order by salary desc 
        limit 1 offset 2;