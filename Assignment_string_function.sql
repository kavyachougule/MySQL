use hr;
select * from employees;
-- Q.1
select first_name,last_name,concat(first_name,' ',last_name) as full_name from employees; 

-- Q.2
select lower(first_name),upper(last_name) from employees;

-- Q.3
select upper(country_name) from countries;

-- Q.4
select first_name,length(first_name) as length_of_name from employees;

-- Q.5
select email,length(email) as length_of_email from employees where length(email)>10;

-- Q.6
select substring(first_name,1,3) as sub_string from employees;

-- Q.7
select substring(phone_number,-4) as last_numbers from employees;

-- Q.8
select last_name,locate('a',last_name)as position_of_a from employees;

-- Q.9
select job_id,locate('IT',job_id) as position_of from employees;

-- Q.10
select first_name,replace(first_name,'a','X')as replace_char from employees;

-- Q.11
select region_name,replace(region_name,'Europe','EU') as replace_mat from regions;

-- Q.12
-- select ltrim(first_name), rtrim(first_name) from employees;
select trim(first_name) as cleaned_up from employees;

-- Q.13
select * from locations;
select rtrim(city) as cleaned from locations;

-- Q.14
select email, left(email,5)as nick from employees;

-- Q.15
select country_name,right(country_name,3)as nick from countries;

-- Q.16
INSERT INTO `employees` (`EMPLOYEE_ID`, `FIRST_NAME`, `LAST_NAME`, `EMAIL`, `PHONE_NUMBER`, `HIRE_DATE`, `JOB_ID`, `SALARY`, `COMMISSION_PCT`, `MANAGER_ID`, `DEPARTMENT_ID`) VALUE
('1000', 'Steven', 'King', 'SKING@gamil.com', '515.123.4567', '1987-06-17', 'AD_PRES', '24000.00', '0.00', '0', '90');
select employee_id,email,substring(email,locate('@',email)) from employees;

-- Q.17
select phone_number,substring(phone_number,1,locate('.',phone_number)-1)from employees;

-- Q.18
select first_name,last_name,if(first_name=last_name,0,1) as result from employees;

-- Q.19
select region_name,if(replace(region_name,'\r','')='Asia',0,1) as result from regions;

-- Q.20
select concat(first_name,'-',last_name,'-',job_id)as concatenation from employees;

-- Q.21
select employee_id,concat(first_name,' ',substring(email,1,locate('@',email)-1)) from employees;

-- Q.22
select last_name,replace(last_name,'e','E') from employees where last_name like '%e%';

-- Q.23
select first_name, locate('o',first_name) from employees;

-- Q.24
select city,trim(substring(city,1,3)) as cleaned_up from locations;

-- Q.25
select last_name,locate('n',last_name) from employees where last_name like '%n%';

-- Q.26
select first_name,locate('a',first_name)as cleaned_up from employees;

-- Q.27
select * from jobs;
select job_title,locate('e',job_title) as loc from jobs where locate('e',job_title)>5;

-- Q.28
select first_name,last_name from employees where substring(first_name,1,1)<substring(last_name,1,1);

-- Q.29
select department_name from departments where find_in_set(department_name,'IT,HR');

-- Q.30
select first_name, length(first_name) from employees where length(first_name)>6;

-- Q.31
select * from countries where country_name in ('China','India','Japan');

-- Q.32
select * from employees where department_id in(50,60,70);

-- Q.33
select country_name, substring(country_name,1,2) as first_name,substring(country_name,-2) as last_name from countries;

-- Q.34
select last_name from employees where locate('o',last_name)>(length(last_name)*0.5);

-- Q.35
select first_name, locate('a',first_name), locate('e',first_name) from employees where first_name like '%a%' and first_name like '%e%';

-- Q.36
select employee_id,email,substring(email,locate('@',email)+1,length(email))as domain from employees;

-- Q.37
select count(department_id) as numbers from employees where department_id in (50,60,70);

-- Q.38
select country_name from countries where region_id in(1,3);

-- Q.39
select * from employees where department_id in (50,60,70) or salary>10000;

-- Q.40
select * from employees where department_id in(50,60) and manager_id in(103,108);

-- Q.41
select e.first_name, e.last_name,c.country_name from employees e join countries c;

-- Q.42
select first_name, last_name,salary,
case 
	when salary>8000 then upper(first_name)
    when salary<8000 then lower(last_name)
end as name_display
from employees;
