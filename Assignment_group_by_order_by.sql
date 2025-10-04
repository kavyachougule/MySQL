use hr;

-- Q.1
select * from employees;
select year(hire_date),count(employee_id)as no_of_employees from employees group by year(hire_date);

-- Q.2
select department_id,count(employee_id)as no_of_employees from employees group by department_id;

-- Q.3
select department_id,sum(salary)as highest_salary from employees group by department_id order by highest_salary desc limit 1;

-- Q.4
select job_id,count(distinct job_id)as no_of_jobs from employees group by job_id;

-- Q.5
select sum(salary)as total_salary from employees;

-- Q.6
select min(salary) from employees;

-- Q.7
select max(salary)as max_salary,job_id from employees where job_id='IT_PROG';

-- Q.8
select department_id,avg(salary)as average,count(employee_id)as no_of_employees from employees where department_id=90 group by department_id;

-- Q.9
select max(salary),min(salary),sum(salary),avg(salary) from employees;

-- Q.10
select job_id,count(employee_id) from employees group by job_id;

-- Q.11
select max(salary)-min(salary)as diff from employees;

-- Q.12
select manager_id,min(salary) from employees group by manager_id;

-- Q.13
select department_id,sum(salary) from employees group by department_id;

-- Q.14
select job_id,avg(salary) from employees where job_id <> 'IT_PROG' group by job_id; 

-- Q.15
select job_id, max(salary),min(salary),sum(salary),avg(salary) from employees where department_id=90 group by job_id;

-- Q.16
select job_id,max(salary)as max_salary from employees group by job_id having max_salary>=4000;

-- Q.17
select department_id,avg(salary)as average,count(employee_id)as no_of_employees from employees group by department_id having no_of_employees>10;