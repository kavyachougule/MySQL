use hr;

-- Q.1
desc employees;
show create table employees;
alter table employees drop constraint emp_email_uk;
update employees set email='not available';
select * from employees;

-- Q.2
update employees set commission_pct=0.10;

-- Q.3
update employees set email='not available', commission_pct=0.10 where department_id=110;

-- Q.4
update employees set email='not available' where department_id=80 and commission_pct<0.20;

-- Q.5
desc employees;
alter table employees drop constraint EMP_EMAIL_UK; 
update employees set email='not available' where department_id=(select department_id from departments where DEPARTMENT_NAME='Accounting');
select * from employees;
select * from departments;

-- Q.6
update employees set salary=8000 where employee_id=105 and salary<5000;
 
 -- Q.7
 update employees set job_id='SH_CLERK' where employee_id=118 and department_id=30 and job_id not like'SH%';
 
 -- Q.8
 update employees
 set salary=case department_id
	when 40 then salary+salary*0.25
	when 90 then salary+salary*0.15
	when 110 then salary+salary*0.10
    else salary
end
where department_id in(40,90,110);

-- Q.9
update jobs,employees
set jobs.min_salary=jobs.min_salary+2000,
	jobs.max_salary=jobs.max_salary+2000,
	employees.salary=employees.salary+(employees.salary*0.20),
    employees.commission_pct = employees.commission_pct+0.10
where employees.job_id='PU_CLERK' and jobs.job_id='PU_CLERK';

  
 
