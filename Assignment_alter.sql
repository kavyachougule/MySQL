create database assignment1;
use assignment1;


-- Create 'customers' table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    address VARCHAR(100)
);

-- Create 'employees' table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age VARCHAR(10),  -- This will be modified later to INT
    salary DECIMAL(10, 2),
    department_id INT
);

-- Create 'contacts' table
CREATE TABLE contacts (
    contact_id INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100)  -- This will be renamed later to 'home_address'
);

-- Create 'departments' table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

-- Create 'students' table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);

-- Create 'users' table
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100)  -- This will have a unique constraint added later
);

-- Create 'inventory' table
CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INT  -- Default value will be set later
);

-- Create 'products' table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    price DECIMAL(10, 2)
);

-- Create 'locations' table
CREATE TABLE locations (
    location_id INT,
    street_address VARCHAR(100),
    postal_code VARCHAR(20),
    city VARCHAR(50),
    state_province VARCHAR(50),  -- This will be renamed to 'state' later
    country_id VARCHAR(2),
    PRIMARY KEY (location_id)
);

-- Create 'job_history' table
CREATE TABLE job_history (
    employee_id INT,
    job_id VARCHAR(10),
    department_id INT,
    start_date DATE,
    end_date DATE
);

-- Create 'jobs' table
CREATE TABLE jobs (
    job_id VARCHAR(10) PRIMARY KEY,
    job_title VARCHAR(50),
    min_salary DECIMAL(10, 2),
    max_salary DECIMAL(10, 2)
);

-- Q.1
alter table customers add column phone_number varchar(20);

-- Q.2
alter table employees modify age int;

-- Q.3
alter table contacts rename column address to home_address;
-- alter table contacts change column address home_address varchar(20);

-- Q.4
alter table employees add constraint fk_department foreign key (department_id) references departments(department_id);

-- Q.5
alter table students drop primary key;

-- Q.6
alter table users add constraint uc_mail unique(email);

-- Q.7
alter table inventory modify column quantity int default '0';

-- Q.8
alter table customers modify column last_name VARCHAR(50) first;
select * from customers;
-- alter table customers modify column last_name VARCHAR(50) after customer_id;

-- Q.9
alter table products modify column product_id int auto_increment, auto_increment=1001;
desc products;

-- Q.10
alter table employees add constraint chk_salary check(salary>=2000);

-- HR DATABASE
use hr;

-- Q.1
rename table countries to country_new;

-- Q.2
alter table locations add column region_id int;

-- Q.3
alter table locations add column id int first;
select * from locations;

-- Q.4
alter table locations add column region_id1 int after state_province;

-- Q.5
alter table locations modify column country_id int; -- error as locations table already has data in that
desc locations;

-- Q.6
alter table locations drop column city;

-- Q.7
alter table locations change column STATE_PROVINCE state varchar(20);

-- Q.8
desc locations;
alter table locations add primary key(location_id);

-- Q.9
alter table locations add primary key(location_id,country_id);

-- Q.10 
alter table locations drop primary key;
desc locations;

-- Q.11
alter table job_history add foreign key (job_id) references jobs(job_id);

-- Q.12
alter table job_history add constraint fk_job_id foreign key (job_id) references jobs(job_id);
desc job_history;

-- Q.13
alter table job_history drop foreign key fk_job_id;

-- Q.14
alter table job_history add index indx_job_id (job_id);
select * from job_history;
show create table job_history;

-- Q.15
alter table job_history drop index indx_job_id;

-- Q.16
use assignment1;
alter table customers modify column email varchar(150);

-- Q.17
alter table employees add column status varchar(10) default 'active';

-- Q.18
alter table customers drop column phone_number;

-- Q.19
alter table departments modify DEPARTMENT_NAME varchar(20) not null;

-- Q.20
alter table users modify column email varchar(10);
desc users;

-- Q.21
rename table inventory to product_inventory;
show tables;

-- Q.22
alter table job_history add foreign key (employee_id) references employees(employee_id) on delete cascade;

-- Q.23
alter table employees modify column status varchar(20) default 'inactive';

-- Q.24
alter table employees drop foreign key fk_department;

-- Q.25
desc employees;
alter table employees modify column salary decimal(8,2) after last_name;

-- Q.26
alter table employees modify column status varchar(20);
desc employees;

-- Q.27
desc users;
alter table users add constraint unique_email_constraint unique(email);
-- Q.28
set foreign_key_checks=0;-- disabled

set foreign_key_checks=1;-- enabled

-- Q.29
desc employees;
alter table employees modify column age smallint null;

