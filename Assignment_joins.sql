use hr;

select * from employees;
select * from countries;
select * from departments;
select * from jobs;
select * from locations;
select * from regions;
select * from job_history;

-- Q.1 Write a query to find the addresses (location_id, street_address, city, state_province, country_name) of all the departments.
select location_id,street_address,city,state_province,c.country_name
from locations l 
left join countries c 
on l.country_id=c.country_id;

-- Q.2 Write a query to find the name (first_name, last name), department ID and name of all the employees
select first_name,last_name,department_id,concat(first_name,' ',last_name)as full_name 
from employees e;

-- Q.3 Write a query to find the name (first_name, last_name), job, department ID and name of the employees who works in London.
select first_name,last_name,job_id,d.department_id,concat(first_name,' ',last_name),l.city
from employees e 
join departments d 
on e.department_id=d.department_id
join locations l
on l.location_id=d.location_id
where l.city='London';

-- Q.4 Write a query to find the employee id, name (last_name) along with their manager_id and name (last_name). 
select employee_id,first_name,d.manager_id,last_name
from employees e 
join departments d
on e.department_id=d.department_id;

-- Q.5. Write a query to find the name (first_name, last_name) and hire date of the employees who was hired after 'Jones'.
select concat(e.first_name,' ',e.last_name)as full_name,e.hire_date
from employees e 
join employees m 
on m.last_name='Jones'
where e.hire_date>m.hire_date
order by e.hire_date;

-- 6. Write a query to get the department name and number of employees in the department.
select d.department_name,count(employee_id)
from employees e 
join departments d 
on e.department_id=d.department_id
group by d.department_name;

-- 7. Write a query to find the employee ID, job title, number of days between ending date and starting date for all jobs in department 90.
select e.employee_id,j.job_title,timestampdiff(day,js.start_date,js.end_date)as day_diff
from employees e 
join jobs j 
on e.job_id=j.job_id
join job_history js
on e.department_id=js.department_id
where e.department_id=90;

-- 8. Write a query to display the department ID and name and first name of manager.
select e.department_id,d.department_name,e.first_name,job_id
from employees e
join departments d 
on e.department_id=d.department_id
where e.job_id in (select e.job_id from employees e 
join jobs j on e.job_id=j.job_id 
where j.job_title like '%Manager');

-- 9. Write a query to display the department name, manager name, and city.
select d.department_name,e.first_name,l.city,concat(e.first_name,' ',e.last_name)as full_name,e.job_id
from employees e
join departments d
on e.department_id=d.department_id
join locations l 
on d.location_id=l.location_id
where e.job_id in (select e.job_id from employees e 
join jobs j on e.job_id=j.job_id 
where j.job_title like '%Manager');

-- 10. Write a query to display the job title and average salary of employees.
select j.job_title,avg(e.salary)
from employees e
join jobs j 
on e.job_id=j.job_id
group by j.job_title;

-- 11. Write a query to display job title, employee name, and the difference between salary of the employee and minimum salary for the job.

select j.job_title,e.first_name,(e.salary-j.min_salary)as diff
from employees e 
join jobs j
on e.job_id=j.job_id;


-- 12. Write a query to display the job history that were done by any employee who is currently drawing more than 10000 of salary.
select * from job_history;
select jh.start_date,jh.end_date,jh.job_id,e.salary
from job_history jh
join employees e 
on e.job_id=jh.job_id
where e.salary>10000;

-- 13. Write a query to display department name, name (first_name, last_name), hire date, salary of the manager for all managers whose experience is more than 15 years.
select d.department_name,concat(first_name,' ',last_name)as full_name,e.hire_date,e.salary,e.job_id
from employees e 
join departments d
on e.department_id = d.department_id
join job_history jh
on e.job_id=jh.job_id
where e.job_id in(select job_id from employees where job_id like '%MGR' or job_id like'%MAN')
and timestampdiff(year,hire_date,curdate())>15;