use hr;
select * from employees;
select * from countries;
select * from departments;
select * from jobs;
select * from locations;
select * from regions;

-- 1. Write a query to find the name (first_name, last_name) and the salary of the employees who have a higher salary than the employee whose last_name='Bull'. 
select concat(first_name,' ',last_name)as full_name,salary
from employees
where salary>(select salary from employees where last_name='Bull');

-- 2. Write a query to find the name (first_name, last_name) of all employees who works in the IT department.
select concat(first_name,' ',last_name)as full_name
from employees
where department_id in (select department_id from departments where department_name like '%IT%');
select * from jobs;

-- 3. Write a query to find the name (first_name, last_name) of the employees who have a manager and worked in a USA based department.
select concat(first_name,' ',last_name)as full_name
from employees
where manager_id <> 0  and department_id in 
(select department_id from departments where location_id in 
(select location_id from locations where COUNTRY_ID=
(select country_id from countries where country_name='United States of America')));
select * from employees;

-- 4. Write a query to find the name (first_name, last_name) of the employees who are managers. 
select concat(first_name,' ',last_name)as full_name
from employees
where job_id in(select job_id from jobs where job_title like '%Manager%');

-- 5. Write a query to find the name (first_name, last_name), and salary of the employees whose salary is greater than the average salary. 
select concat(first_name,' ',last_name)as full_name,salary
from employees
where salary>(select avg(salary) from employees);

-- 6. Write a query to find the name (first_name, last_name), and salary of the employees whose salary is equal to the minimum salary for their job grade.
select concat(first_name,' ',last_name)as full_name,salary,job_id
from employees e  
where salary =(select min(salary) from employees where job_id=e.job_id );
 
-- 7. Write a query to find the name (first_name, last_name), and salary of the employees who earns more than the average salary and works in any of the IT departments.
select concat(first_name,' ',last_name)as full_name,salary
from employees
where salary > (select avg(salary)from employees) 
and department_id =
(select department_id from departments where department_name='IT');
 
-- 8. Write a query to find the name (first_name, last_name), and salary of the employees who earns more than the earning of Mr. Bell.
select concat(first_name,' ',last_name)as full_name,salary
from employees
where salary >(select salary from employees where last_name='Bell');

-- 9. Write a query to find the name (first_name, last_name), and salary of the employees who earn the same salary as the minimum salary for all departments. 
select concat(first_name,' ',last_name)as full_name,salary,DEPARTMENT_ID
from employees 
where salary =(select min(salary) from employees where department_id =(select DEPARTMENT_ID from departments where department_id=employees.department_id));

-- 10. Write a query to find the name (first_name, last_name), and salary of the employees whose salary is greater than the average salary of all departments.
select concat(first_name,' ',last_name)as full_name,salary
from employees
where salary>(select avg(salary) from employees);
-- 11. Write a query to find the name (first_name, last_name) and salary of the employees who earn a salary that is higher than the salary of all the Shipping Clerk (JOB_ID = 'SH_CLERK'). Sort the results of the salary of the lowest to highest.
select concat(first_name,' ',last_name)as full_name,salary
from employees
where salary>all(select salary from employees where job_id='SH_CLERK')
order by salary;
 
-- 12. Write a query to find the name (first_name, last_name) of the employees who are not supervisors. 
select concat(first_name,' ',last_name)as full_name
from employees
where job_id not in (select job_id from jobs where JOB_TITLE like '%supervisor%');

-- 13. Write a query to display the employee ID, first name, last name, and department names of all employees. 
select employee_id,first_name,last_name,
(select department_name from departments where department_id=employees.department_id)as dept_name
from employees;

-- 14. Write a query to display the employee ID, first name, last name, salary of all employees whose salary is above average for their departments.
select employee_id,FIRST_NAME,LAST_NAME,salary
from employees
where salary > (select avg(salary) from employees where department_id=(select department_id from departments where department_id=employees.department_id));

-- 15. Write a query to fetch even numbered records from the employees table.
select * from employees
where employee_id in (select employee_id from employees where employee_id %2=0);

-- 16. Write a query to find the 5th maximum salary in the employees table. 
select max(salary)
from employees
where salary < (select max(salary) from employees where salary<(select max(salary) from employees where salary <(select max(salary) from employees where salary<(select max(salary) from employees ))));
-- or
select *
from employees
where salary in (select max(salary) from employees where salary<(select max(salary) from employees where salary <(select max(salary) from employees where salary<(select max(salary) from employees ))));

select * from employees order by salary desc;


-- 17. Write a query to find the 4th minimum salary in the employees table.
select min(salary)
from employees
where salary > (select min(salary) from employees where salary> (select min(salary) from employees where salary>(select min(salary) from employees)));

-- 18. Write a query to select the last 10 records from a table. 
select * from employees where employee_id in(select employee_id from (select employee_id from employees order by employee_id desc limit 10) as temp) order by employee_id;

select * from employees order by employee_id desc limit 10;

-- 19. Write a query to list the department ID and name of all the departments where no employee is working. 
select department_id,department_name from departments where department_id not in (select department_id from employees);

-- 20. Write a query to get 3 maximum salaries.
select *
from employees 
where salary in (select salary from (select salary from employees order by salary desc limit 3)as temp) order by salary desc;

select * from employees order by salary desc limit 3;
 
-- 21. Write a query to get 3 minimum salaries. 
select * 
from employees 
where salary in(select salary from (select salary from employees order by salary limit 3)as temp)order by salary;

-- 22. Write a query to get nth max salaries of employees.
 
-- 23 Write a query that returns all employees who have a salary greater than the average salary of their department.
select * from employees e where salary>(select avg(salary) from employees where department_id= e.department_id);

-- 24 Write a query that returns the names of all departments that have more than 10 employees.
select department_name,(select count(employee_id) 
from employees e 
where e.department_id=d.department_id)as temp_val 
from departments d where (select count(employee_id) from employees e where e.department_id=d.department_id)>10;

-- 25 Write a query that returns the names of all employees who work in departments that have a total salary greater than $1,000,000.
select first_name,last_name 
from employees
where department_id in(select department_id from employees group by department_id having sum(salary)>1000000); 

select department_id,sum(salary) from employees group by department_id having sum(salary)>1000000;

-- 26 Write a query that returns the average salary of all employees who have been with the company for less than 3 years.**
select avg(salary) from employees group by employee_id having (select timestampdiff(year,hire_date,curdate())from employees)>3;

-- 27 Write a query that returns the names of all employees who have the same manager as the employee with ID 123.
select first_name 
from employees
where manager_id=(select manager_id from employees where employee_id=123);

-- 28 Write a query that returns the department name and average salary of the department with the highest average salary.
select department_name, (select avg(salary) from employees e where e.department_id=d.department_id)as avg_sal 
from departments d 
where department_id=(select department_id from employees group by department_id order by avg(salary) desc limit 1);

-- 29 Write a query that returns the names of all employees who have a salary greater than the highest salary in the sales department.
select first_name from employees 
where salary>(select max(salary) from employees where department_id in (select department_id from departments where department_name like '%Sales%'));

-- 30 Write a query that returns the names of all employees who have a manager with a salary greater than $100,000.
select first_name from employees 
where employee_id in (select employee_id from employees where manager_id in (select manager_id from employees where salary>100000));

-- 31 Write a query that returns the names of all departments that have at least one employee who has been with the company for more than 5 years
select department_name from departments
where department_id in (select department_id from employees where timestampdiff(year,hire_date,curdate())>5);

-- 32 Write a query that returns the name and salary of the employee with the second-highest salary in the company.
select first_name,salary
from employees
where salary in (select max(salary) from employees where salary <(select max(salary) from employees));

