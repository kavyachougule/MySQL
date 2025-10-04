create database assignmnet2;
use assignmnet2;

-- Q.1
create table countries(
	country_id int not null default 'null',
    country_name varchar(20), 
    region_id int
);

-- Q.2
create table if not exists countries(
	country_id int,
    country_name varchar(20), 
    region_id int
);

-- Q.3
insert into countries value(1,'abc',12);
create table dup_countries like countries;
select * from dup_countries;

-- Q.4
create table dup_countries1 as select * from countries;
select * from dup_countries1;

-- Q.5
drop table countries;
create table countries(
	country_id int primary key,
    country_name varchar(20) null,
    region_id int null
);

-- Q.6
create table jobs(
	job_id int, 
    job_title varchar(10), 
    min_salary int, 
    max_salary int check(max_salary<=25000)
);
desc jobs;

-- Q.7
drop table countries;
create table countries(
	country_id int,
    country_name  enum('Italy', 'India', 'China'), 
    region_id int
);

-- Q.8***
create table job_histry(
	employee_id int, 
    start_date date, 
    end_date date, 
    job_id int, 
    department_id int
);

insert into job_histry value(1,'2025-08-25',str_to_date('31/08/2025','%d/%m/%Y'),123,12);
drop table job_histry;
select employee_id, start_date, date_format(end_date, '%d/%m/%Y') as end_date, job_id, department_id from job_histry;

-- Q.9
drop table countries;
create table countries(
	country_id int unique,
    country_name  varchar(20), 
    region_id int
);

-- Q.10
drop table jobs;
create table jobs(
	job_id int, 
    job_title varchar(10) default '', 
    min_salary int check(min_salary>8000), 
    max_salary int null
);

insert into jobs(job_id,min_salary) value(1,9000);
select * from jobs;

-- Q.11
drop table countries;
create table countries(
	country_id int primary key,
    country_name  varchar(20), 
    region_id int
);

-- Q.12
drop table countries;
create table countries(
	country_id int primary key auto_increment,
    country_name  varchar(20), 
    region_id int
);
desc countries;

-- Q.13
drop table countries;
create table countries(
	country_id int,
    country_name  varchar(20), 
    region_id int,
    primary key(country_id,region_id)
);

-- Q.14
drop table job_histry;
alter table jobs add primary key(job_id); 
create table job_histry(
	employee_id int primary key, 
    start_date date, 
    end_date date , 
    job_id int, 
    department_id int,
    foreign key (job_id) references jobs(job_id)
);
desc jobs;

-- Q.15
create table departments(
	department_id int,
    department_name varchar(30),
    manager_id decimal(6,0),
    location_id decimal(4,0),
    primary key(department_id, manager_id)
);
drop table employees;
create table employees(
	employee_id int primary key, 
    first_name varchar(10), 
    last_name varchar(10), 
    email varchar(20), 
    phone_number varchar(10), 
    hire_date date, 
    job_id int, 
    salary decimal(3,2), 
    commission varchar(10), 
    manager_id  decimal(6,0), 
    department_id int,
    foreign key (department_id, manager_id) references departments(department_id, manager_id)
);
desc departments;
desc employees;

-- Q.16
alter table jobs add primary key(job_id);
drop table employees;
create table employees(
	employee_id int primary key, 
    first_name varchar(10), 
    last_name varchar(10), 
    email varchar(20), 
    phone_number varchar(10), 
    hire_date date, 
    job_id int, 
    salary decimal(3,2), 
    commission varchar(10), 
    manager_id  decimal(6,0), 
    department_id int,
    foreign key (department_id) references departments(department_id),
    foreign key (job_id) references jobs(job_id)
)engine=InnoDB;-- MyISAM doesn't support foreign key where as InnoDB supports foreign key-- InnoDB is the default engine is used since MySQL 5.5

-- Q.17
CREATE TABLE IF NOT EXISTS jobs ( 
JOB_ID integer NOT NULL UNIQUE PRIMARY KEY, 
JOB_TITLE varchar(35) NOT NULL DEFAULT ' ', 
MIN_SALARY decimal(6,0) DEFAULT 8000, 
MAX_SALARY decimal(6,0) DEFAULT NULL
)ENGINE=InnoDB;

drop table employees;

create table employees(
	employee_id int primary key, 
    first_name varchar(10), 
    last_name varchar(10), 
    job_id int, 
    salary decimal(3,2),
    foreign key (job_id) references jobs(job_id)
    on update cascade
    on delete restrict
)engine=InnoDB;

-- Q.18
create table employees(
	employee_id int primary key, 
    first_name varchar(10), 
    last_name varchar(10), 
    job_id int, 
    salary decimal(3,2),
    foreign key (job_id) references jobs(job_id)
    on delete cascade
    on update restrict
)engine=InnoDB;

-- Q.19
create table employees(
	employee_id int primary key, 
    first_name varchar(10), 
    last_name varchar(10), 
    job_id int, 
    salary decimal(3,2),
    foreign key (job_id) references jobs(job_id)
    on delete set null
    on update set null
)engine=InnoDB;

-- Q.20
create table employees(
	employee_id int primary key, 
    first_name varchar(10), 
    last_name varchar(10), 
    job_id int, 
    salary decimal(3,2),
    foreign key (job_id) references jobs(job_id)
    on update no action
    on delete no action
)engine=InnoDB;