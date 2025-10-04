create database insert_assign;
use insert_assign;

-- Q.1
create table countries(
	country_id int default null,
    country_name varchar(40) default null,
    region_id decimal(10,0) default null
);
insert into demo value(1,'India',91);

-- Q.2
drop table countries;
create table countries(
	country_id int default null,
    country_name varchar(40) default null,
    region_id decimal(10,0) default null
);

insert into countries(country_id,country_name) value(2,'Brazil'); 

-- Q.3
create table country_new as select * from countries;

-- Q.4
insert into countries(region_id) value(default);

-- Q.5
insert into countries values
(3,'China',10),
(4,'Russia',11),
(5,'USA',12);

-- Q.6
insert into country_new values
(1,'India',1001),
(2,'USA',1007),
(3,'UK',1003);
insert into countries select * from country_new;

-- Q.7
create table jobs(
	job_id int primary key,
    job_name varchar(30)
);

insert into jobs value (1,'IT_MGR');

-- Q.8
-- insert into jobs value (1,'IT_MGR'); as duplicate value for job_id
insert into jobs value (2,'IT_MGR'); 

-- Q.9
create table countries(
	country_id int default null,
    country_name varchar(40) default null,
    region_id decimal(10,0) default null,
    unique(country_id,region_id)
);
insert into countries(country_id,region_id) value (1,2);

-- Q.10
drop table countries;
create table countries(
	country_id int unique auto_increment,
    country_name varchar(40) default null,
    region_id decimal(10,0) default null
);

insert into countries(country_name,region_id) value('India',12);

-- Q.11
drop table countries;
create table countries(
	country_id int unique auto_increment,
    country_name varchar(40) default 'N/A',
    region_id decimal(10,0) default null
);

insert into countries(region_id) value(12);

-- Q.12
create table job_history like jobs; 
drop table job_history;
insert into job_history(job_id) select job_id from jobs;
select * from job_history;
select * from jobs;

-- Q.13
create table src(
	department_id int,
    manager_id int,
    ename varchar(20)
);
insert into src value(1,2,'abc');

create table employees(
	department_id int,
    manager_id int,
    unique(department_id,manager_id)
);

create table departments(
	department_id int,
    manager_id int
);

insert into employees(department_id,manager_id) select src.department_id,src.manager_id from src where exists(select 1 from departments d where d.department_id=src.DEPARTMENT_ID and d.MANAGER_ID=src.MANAGER_ID);

-- Q.14
INSERT INTO employees (first_name, last_name, department_id, job_id, salary, hire_date)
SELECT 'John', 'Doe', d.department_id, j.job_id, 60000, CURDATE()
FROM departments d, jobs j
WHERE d.department_id = 10
  AND j.job_id = 'IT_PROG';
