use hr;

desc employees;
select * from employees;

-- Q.1
desc jobs;
select job_id from jobs where  max_salary<=20000;
select * from employees where salary>5000;

-- Q.2
select * from employees where DEPARTMENT_ID <> 90;

-- Q.3
select * from employees where salary<4000;

-- Q.4
select * from employees where COMMISSION_PCT is not null;
select * from employees where manager_id is null;

-- Q.5
select * from departments where department_id >50;

-- Q.6
select * from employees where DEPARTMENT_ID=90;

-- Q.7
select * from employees where department_id in(100,200,300);

-- Q.8
select * from jobs where max_salary >=10000;

-- Q.9
desc departments;
select * from departments where LOCATION_ID=1700;

-- Q.10
select * from countries where region_id >=2;

-- Q.11
select * from employees where manager_id<103;

-- Q,12
select * from employees where salary>=8000;

-- Q.13
desc departments;
select * from departments where DEPARTMENT_ID<=60;

-- Q.14
select * from employees where salary between 4000 and 8000;

-- Q.15
select * from jobs where MIN_SALARY>6000;

-- Q.16
select *from employees where salary <> 5000;

-- Q.17
select * from departments where manager_id <> 0;

-- Q.18
select * from countries where region_id <> 2;

-- Q.19
select * from employees where salary =6000;

-- Q.20
select * from employees where salary>10000 or DEPARTMENT_ID =60;

-- Q.21
select * from employees where salary<=3000;

-- Q.22
select * from employees where DEPARTMENT_ID=60 and MANAGER_ID=102;

-- Q.23
select * from employees where DEPARTMENT_ID=100 and salary>10000;

-- Q.24
select *from departments where department_id not in(60,70,80);

-- Q.25
select JOB_ID from jobs where not (MIN_SALARY <5000);

-- Q.26
select * from employees where department_id <> 100 or department_id <> 60;

-- Q.27
select * from employees where last_name like'%son';

-- Q.28
select * from employees where FIRST_NAME like 'J%';

-- Q.29
select * from employees where salary>8000 and DEPARTMENT_ID=90;

-- Q.30
select * from jobs where MIN_SALARY<5000 or MAX_SALARY>20000;

-- Q.31
select *from employees where salary >6000 and DEPARTMENT_ID = 50 or DEPARTMENT_ID=60;

-- Q.32
select * from countries where country_name like 'c%' and region_id>1;

-- Q.33
select * from employees where FIRST_NAME like'%an%' and salary>4000;

-- Q.34
select * from departments where LOCATION_ID in(1700,1800);

-- Q.35
select * from employees where FIRST_NAME like 'A%' and LAST_NAME like '%son%';

-- Q.36
select * from employees where salary>5000 or DEPARTMENT_ID =100;

-- Q.37
select * from countries where country_name not like 'A%' and region_id >1;

-- Q.38
select * from employees where DEPARTMENT_ID>50 and salary >7000;

-- Q.39
select *from employees where salary>10000 or salary <3000;

-- Q.40
select * from employees where salary>6000 and COMMISSION_PCT is null or COMMISSION_PCT<0.2;

-- Q.41
select * from employees where year(hire_date) between year(current_date())-10 and year(current_date());

-- Q.42
select * from employees e where DEPARTMENT_ID=50 or salary > (select avg(salary) from employees where DEPARTMENT_ID=e.DEPARTMENT_ID);
select * from employees;

-- Q.43
select * from countries where region_id >2 and region_id <> 4;

-- Q.44
select * from employees where salary not between 5000 and 10000;

-- Q.45
select * from employees where hire_date not between '1995-01-01' and '2005-12-31';

-- Q.46
select * from employees where SALARY>5000 and DEPARTMENT_ID <> 50;

-- Q.47
select * from employees where (salary>10000 or salary<3000) and salary <> 7000;

-- Q.48
select *from jobs where MIN_SALARY>5000 or MAX_SALARY<15000;

-- Q.49
select * from jobs where MIN_SALARY>=(MAX_SALARY*0.5);

-- Q.50
select * from employees where hire_date > '1990-01-01' and MANAGER_ID>100;

-- Q.51
select * from employees where salary>10000 and (job_id ='IT_PROG' or job_id ='ST_CLERK');