create database assignment;
use assignment;

drop table students;

-- Q.1
create table students(
	id int,
    name varchar(20) not null,
    age int default 18
);
-- Q.2
insert into students(id,name) value(1,null,20);-- This query will show an error as we declared name field as not null.

-- Q.3
insert into students(id,name) values (2,'Ravi');-- age will have value 18

-- Q.4
insert into students (id) values (3);-- error as we have not set name as not null 

-- Q.5
alter table students alter age set default 21;

-- Q.6
alter table students modify column name varchar(20);

select * from students;
desc students;

-- Q.7
create table department(
	dept_id int primary key,
    dept_name varchar(20)
);

-- Q.8
insert into department value(1,'IT');
insert into department value(1,'HR');-- error as we are entering duplicate values to dept_id field but we declared it as primary key
drop table department;
-- Q.9
create table employee(
    emp_name varchar(20) primary key,
    emp_contact int(10) primary key, -- error we cannot have two primary keys for table 
    emp_address varchar(100)
);

-- Q.10
create table enrollment (
	student_id int,
    course_id int,
    course_name varchar(10),
    primary key(student_id,course_id)
);

-- Q.11
insert into enrollment value(101,1,'DBMS');
insert into enrollment value(101,2,'DBMS');-- error as student_id is declared as primary key
select * from enrollemnt;

-- Q.12 
create table users(
	id int primary key auto_increment,
    email varchar(20) unique
);

-- Q.13 
insert into users values(1,'abc@mail.com');
insert into users(email) values ('abc@mail.com'); -- error as email field declared as unique

-- Q.14
insert into users(email) value(null);
insert into users(email) value(null);-- yes this query will work as unique can take null values

-- Q.15
create table products (
	sku varchar(10) unique,
    region varchar(20) unique
);

-- Q.16
insert into products value('A1','US');
insert into products value('A1','US');-- error as we declare sku and region fields as unique

-- Q.17
create table department(
	dept_id int primary key,
    dept_name varchar(10)
);

create table employee(
	emp_id int,
    name varchar(10),
	dept_int int,
	-- foreign key (dept_int) references department(dept_id)
    -- on delete cascade
    -- on delete set null
    constraint fk_emp_dept foreign key (dept_int) references department(dept_id)
    
);

-- Q.18
insert into employee values (1,'Asha',99);-- error as 99 value in not present in parent table 

-- Q.19
insert into department value(1,'IT');
insert into department value(2,'Finance');

insert into employee value(11,'ABC',1);
insert into employee value(11,'ABC',2);

delete from department where dept_id=1; -- error as we have not used cascade command and deleting primary key from parent table

-- Q.20
delete from department where dept_id=1; 

-- Q.21
delete from department where dept_id;
select * from employee; -- all dept_id set to null because of on delete set null

-- Q.22
alter table employee drop foreign key fk_emp_dept;
desc employee;

-- Q.23
alter table employee add column manager_id int;
alter table employee add primary key (emp_id);
alter table employee add constraint fk_manager foreign key (manager_id) references employee(emp_id);

-- Q.24
create table accounts(
id int,
balance int 
constraint check_balance check(balance>=0)
);

-- Q.25
insert into accounts value(1,-100);-- error voilation of check constraint

-- Q.26
alter table accounts drop check check_balance;
alter table accounts add constraint check_balance check(balance>=100 and balance<=1000000);

-- Q.27
insert into accounts value(2,50);-- Error Code: 3819. Check constraint 'check_balance' is violated.

-- Q.28
create table invoices(
	invoice_id int auto_increment primary key
);

insert into invoices value();
insert into invoices value();
insert into invoices value();
 
 select * from invoices;-- IDs will have incrementing vales by default starting with 1
 
 -- Q.29
 
 delete from invoices where invoice_id=3;
 insert into invoices value(); -- once the count is deleted in auto_increnment it will not be used again
 
 -- Q.30
 alter table invoices add column phone int;
 alter table invoices add constraint phone_unique unique(phone);

-- Q.31
create table library(
	book_id int,
    branch_id int,
    isbn varchar(10),
    primary key(book_id, branch_id),
    unique(isbn,branch_id)
);
drop table library;

-- Q.32
insert into library value(1,101,'A123');
insert into library value(1,101,'A123');-- Error Code: 1062. Duplicate entry '1-101' for key 'library.PRIMARY'

-- Q.33
insert into library value(1,102,'A123');-- Yes it works as we declared compisite keys and it will implement or opeartion between book_id and branch_id

-- Q.34
create table library(
	book_id int primary key,
    brach_id int unique,
    isbn int unique
);

desc library; -- yes we can have table with one primary key and multiple unique keys

-- Q.35
create table library(
	book_id int primary key,
    branch_id int unique
);
desc library;

-- Q.36
create table exam_results(
	student_id int,
    exam_id int,
    marks int check(marks>=0 and marks<=100),
    primary key(student_id,exam_id)
);
drop table exam_results;

-- Q.37
create table customers(
	customer_id int primary key
);
create table orders(
	customer_id int,
    foreign key (customer_id) references customers(customer_id)
    -- on update cascade
    
);

insert into customers value(1);
insert into orders value(1);

update customers set customer_id=10 where customer_id=1;-- as we update values in parent table it will update in child table only

select * from customers;
select * from orders;

-- Q.38
create table parent(
	id int primary key,
    name varchar(20)
);
insert into parent value(0,'abc');
create table child(
	id1 int primary key,
    parent_id int default 0,
    foreign key (parent_id) references parent(id)
    -- on delete set default -- it will not support on delete set default query 
);

-- Q.39
create table categories(
	parent_id int primary key,
    id int,
    foreign key (id) references categories(parent_id)
);

insert into categories values(2,null);
insert into categories values(3,2);
insert into categories values(4,2);

select * from categories;

-- Q.40
delete from categories where parent_id;-- Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`assignment`.`categories`, CONSTRAINT `categories_ibfk_1` FOREIGN KEY (`id`) REFERENCES `categories` (`parent_id`))

-- Q.41
create table parent1(
	id int primary key,
    name varchar(10)
);

create table child1(
	id int,
    foreign key (id) references parent1(id)
);

set foreign_key_checks=0;
insert into child1 value(1);

-- Q.42
set foreign_key_checks=1;

-- Q.43
-- Q.44
create table employees(
	emp_id int,
    salary int check(salary>20000)
);

-- Q.45
insert into employees value(1,15000); -- Error Code: 3819. Check constraint 'employees_chk_1' is violated.

-- Q.46
alter table employees add column gender char(1);
alter table employees add constraint check_gender check(gender='M'or gender='F');

-- Q.47
insert into employees value(1,250000,'X');-- Error Code: 3819. Check constraint 'check_gender' is violated.

-- Q.48
create table department(
	dept_id int primary key
);

alter table employees add column dept_id int;
alter table employees add constraint fk foreign key (dept_id) references department(dept_id);

-- Q.49
alter table library drop primary key;

-- Q.50
alter table employees drop foreign key fk;
alter table employees add constraint fk_employee_department foreign key(dept_id) references department(dept_id);