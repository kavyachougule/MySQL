use hr;

-- Q.1 Write a stored procedure to retrieve all employees from the Employees table for a given department ID.
delimiter $$
create procedure emp_list(in dept_id int)
deterministic
begin 
	select employee_id,first_name,last_name 
    from employees 
    where department_id=dept_id;
end ;;
$$
delimiter ;

set @dept_id=90;
call emp_list(@dept_id);

drop procedure emp_list;
-- Create a function that calculates the total salary expenditure for a given department ID.

delimiter $$
create function total_sal(dept_id int)
returns decimal(10,2)
deterministic
begin
	declare sal decimal(10,2);
    select ifnull(sum(salary),0) into sal 
    from employees where department_id=dept_id 
    group by dept_id;
    return sal;
end;;
$$
delimiter ;

select total_sal(90);

-- Develop a stored procedure that accepts an employee ID as an input parameter and increases the salary of that employee by a specified percentage.

delimiter $$
create procedure increase_sal(inout emp_id int,in pct decimal(4,2))
deterministic
begin
	update employees set salary=salary+salary*pct where employee_id=emp_id;
end ;;
$$
delimiter ;

drop procedure increase_sal;

set @emp_id=101,@pct=10.0;
call increase_sal(@emp_id,@pct);
select * from employees;

-- Write a function to determine the average salary for employees in a specific job title category.

delimiter $$
create function avg_sal(job_name varchar(10))
returns decimal(8,2)
deterministic
begin
	declare avgg decimal(8,2);
    select avg(salary) into avgg
    from employees e
    join jobs j 
    on e.job_id=j.job_id
    where j.job_title=job_name
    group by job_title;
    return avgg;
end;;
$$
delimiter ;
drop function avg_sal;
select avg_sal('Programmer')as avg_sal;

select job_title from jobs;


-- Create a stored procedure that takes an employee's first name and last name as input parameters and returns the full name in uppercase letters.

delimiter $$
create procedure full_name(in f_name varchar(20),in l_name varchar(20),out full_name varchar(50))
deterministic
begin
	if not exists (select 1 from employees where first_name=f_name and last_name=l_name)then
    signal sqlstate '45000'
    set message_text='No such employee in the table';
    else
		select upper(concat(first_name,' ',last_name)) into full_name
		from employees
		where first_name=f_name and last_name=l_name;
	end if;
end ;;
$$
delimiter ;
drop procedure full_name;
set @f_name='Steven',@l_name='King';
call full_name(@f_name,@l_name,@full_name);
select @full_name as full_name;


-- Write a stored procedure to insert a new employee into the Employees table with the provided first name, last name, and department ID.
create table emp(
	first_name varchar(10),
    last_name varchar(10),
    department_id int
);


delimiter $$
create procedure new_emp(in f_name varchar(10),in l_name varchar(10),in dept_id int)
deterministic
begin
	insert into emp (first_name,last_name,department_id)
    values (f_name,l_name,dept_id);
end;;
$$
delimiter ;

drop procedure new_emp;
set @f_name='Kavya',@l_name='Chougule',@dept_id=90;
call new_emp(@f_name,@l_name,@dept_id);
select * from emp;

-- Create a function to calculate the total number of employees in a specific department.

delimiter $$
create function emp_count (dept_id int)
returns int
deterministic
begin
	declare no_of int;
    select count(employee_id) into no_of
    from employees
    where department_id=dept_id
    group by department_id;
    return no_of;
end;;
$$
delimiter ;
select emp_count(90);

-- Develop a stored procedure that accepts an employee ID as input and deletes that employee's record from the Employees table.

delimiter $$
create procedure emp_del (in emp_id int)
deterministic
begin
	delete from employees 
    where employee_id=emp_id;
end ;;
$$
delimiter ;

set @emp_id=100;
call emp_del(@emp_id);

select * from employees;

-- Write a function to determine the highest salary in the Employees table.

delimiter $$
create function max_sal()
returns decimal(8,2)
deterministic
begin
	declare sal decimal(8,2);
	select max(salary) into sal
    from employees;
    return sal;
end;;
$$
delimiter ;

select max_sal();

-- Create a stored procedure that takes a department ID as an input parameter and returns the list of employees sorted by their salary in descending order within that department.

delimiter $$
create procedure sorted(inout dept_id int)
deterministic
begin
	select employee_id,first_name,last_name,department_id,salary
    from employees
    where department_id=dept_id
    order by salary desc;
end;;
$$
delimiter ;

drop procedure sorted;
set @dept_id=60;
call sorted(@dept_id);

select  * from employees;

-- Write a stored procedure to update the job title of an employee based on their employee ID.

delimiter $$
create procedure update_job_title (in emp_id int,in job_name varchar(20))
deterministic
begin
	update employees 
    set job_id =(select job_id from  jobs where job_title=job_name)
    where employee_id=emp_id;
end ;;
$$
delimiter ;

drop procedure update_job_title;

set @emp_id=103, @job_name='Accountant';
call update_job_title(@emp_id,@job_name);
select * from employees;
select * from jobs;

-- Create a function that returns the number of employees hired in a specific year.

delimiter $$


-- Develop a stored procedure that accepts an employee ID as input and retrieves the employee's details, including their name, department, and salary.

delimiter $$
create procedure pro1(inout emp_id int,out first_name varchar(20),out dept_id int,out salary decimal(8,2))
deterministic
begin
	select employee_id,first_name,department_id,salary into emp_id,first_name,dept_id,salary
    from employees
    where employee_id=emp_id;
end ;;
$$
delimiter ;

set @emp_id=101;
call pro1(@emp_id);

-- Write a function to calculate the average tenure (in years) of employees in the company.
delimiter $$
create function avg_tenure()
returns int
deterministic
begin
	declare avg_ten int;
	select avg(timestampdiff(year,hire_date,curdate()))into avg_ten
    from employees;
    return avg_ten;
end;;
$$
delimiter ;

select avg_tenure();

-- Create a stored procedure that takes a department ID as an input parameter and returns the department name along with the count of employees in that department.

delimiter $$
create procedure count_emp(inout dept_id int,out cnt int)
deterministic
begin
	select department_id,count(employee_id) into dept_id,cnt
    from employees
    where department_id=dept_id
    group by department_id;
end ;;
$$
delimiter ;

drop procedure count_emp;

set @dept_id=90;
call count_emp(@dept_id,@cnt);

select @dept_id as department_id,@cnt as count_emp;

-- Write a stored procedure to retrieve the top N highest-paid employees in the company, where N is an input parameter.

delimiter $$
create procedure n_highest (in n int)
deterministic
begin
	with n_sal as
    (
		select salary,
        dense_rank() over (order by salary desc) as rnk
        from employees
    )
    select salary 
    from n_sal where rnk=n;
end;;
$$
delimiter ;
drop procedure n_highest;

set @n=3;
call n_highest(@n);

-- Create a function that calculates the total bonus amount for all employees based on their performance ratings.

delimiter $$
create function total_bonus(p_rate int)
returns decimal(10,2)
deterministic
begin
	declare total decimal(10,2);
	select sum(
    case
		when p_rate=5 then salary*0.20
		when p_rate=4 then salary*0.15
		when p_rate=3 then salary*0.10
		when p_rate=2 then salary*0.05
		else 0
	end
    ) into total
    from employees;
    return total;
end;;
$$
delimiter ;

select total_bonus(5);

-- Develop a stored procedure that accepts a salary threshold as an input parameter and retrieves all employees with salaries above that threshold.

delimiter $$
create procedure sal(in sal decimal(8,2))
deterministic
begin
	select employee_id,first_name,salary 
    from employees
    where salary>sal;
end ;;
$$
delimiter ;

set @sal=1000;
call sal(@sal);


-- Write a function to determine the average age of employees in the company based on their birthdates.

delimiter $$
create function avg_age(emp_id int)
returns int
deterministic
begin
	declare age int;
    select round((year,birth_date,curdate())) into age
    from employees
    where employee_id=emp_id;
    return age;
end ;;
$$
delimiter ;

-- Create a stored procedure that takes an employee's last name as an input parameter and returns all employees with a similar last name.

delimiter $$
create procedure emp_list(l_name varchar(20))
deterministic
begin
	select employee_id,first_name,last_name
    from employees
    where last_name=l_name;
end ;;
$$
delimiter ;

set @l_name='King';
call emp_list(@l_name);

-- Write a stored procedure to update the email address of an employee based on their employee ID.

delimiter $$
create procedure update_email(emp_id int,em varchar(30))
deterministic
begin
	update employees
    set email=em
    where employee_id=emp_id;
end;;
$$
delimiter ;

set @emp_id=101,@em='asdf';
call update_email(@emp_id,@rem);

-- Create a function that calculates the total experience (in years) of all employees combined in the company.

delimiter $$
create function total_exp(emp_id int)
returns int
deterministic
begin
	declare exp_year int;
    select timestampdiff(year,hire_date,curdate()) into exp_year
    from employees
    where employee_id=emp_id;
end ;;
$$
delimiter ;

select total_exp(101);

-- Develop a stored procedure that accepts a department ID as input and returns the department name along with the average salary of employees in that department.

delimiter $$
create procedure detail(in dept_id int,out dept_name varchar(50),out avg_sal decimal(10,2))
deterministic
begin
	select department_name,avg(salary) into dept_name,avg_sal
    from employees e 
    join departments d 
    on e.department_id=d.department_id
    where e.department_id=dept_id
    group by department_name;
end;;
$$
delimiter ;
drop procedure detail;
set @dept_id=90;
call detail(@dept_id,@dept_name,@avg_sal);

-- Write a function to determine the number of employees who have been with the company for more than a specified number of years.

delimiter $$
create function exper(yr int)
returns int
deterministic
begin
	declare yer int;
	select count(employee_id) into yer
    from employees
    where timestampdiff(year,hire_date,curdate())>yr;
end;;
$$
delimiter ;

-- Create a stored procedure that takes a job title as an input parameter and returns the count of employees holding that job title.
delimiter $$

create procedure count_employees_by_job_title(in job_title varchar(50))
begin
  select count(*) as employee_count
  from employees
  where job_title = job_title;
end$$

delimiter ;


-- Write a stored procedure to retrieve the details of employees who have a salary within a specified range.
delimiter $$

create procedure get_employees_by_salary_range(in min_salary decimal(10,2), in max_salary decimal(10,2))
begin
  select *
  from employees
  where salary between min_salary and max_salary;
end$$

delimiter ;


-- Create a function that calculates the total number of working hours for an employee in a given month.
delimiter $$

create function total_working_hours(emp_id int, month_input int, year_input int)
returns int
deterministic
begin
  declare total_hours int;

  select sum(hours_worked)
  into total_hours
  from attendance
  where employee_id = emp_id
    and month(work_date) = month_input
    and year(work_date) = year_input;

  return total_hours;
end$$

delimiter ;


-- Develop a stored procedure that accepts an employee ID as input and retrieves the employee's department name and manager's name.

delimiter $$

create procedure get_dept_and_manager(in emp_id int)
deterministic
begin
  select e.employee_id, d.department_name, m.first_name as manager_name
  from employees e
  join departments d on e.department_id = d.department_id
  join employees m on d.manager_id = m.employee_id
  where e.employee_id = emp_id;
end$$

delimiter ;


-- Write a function to determine the total number of employees hired in each year, grouped by the year of hire.

delimiter $$

create function employees_hired_per_year()
returns  int
deterministic
begin
	declare total_employees int;
  select year(hire_date) as year_hired, count(*) as total_employees
  from employees
  group by year(hire_date);
end ;;
$$
delimiter ;


-- Create a stored procedure that takes a city name as an input parameter and returns the list of employees residing in that city.

delimiter $$

create procedure get_employees_by_city(in city_name varchar(50))
deterministic
begin
  select *
  from employees
  where city = city_name;
end$$

delimiter ;


-- Write a stored procedure that calculates the average salary increase percentage for employees who have been with the company for more than five years.

delimiter $$

create procedure avg_salary_increase_for_tenured()
deterministic
begin
  select avg((current_salary - previous_salary) / previous_salary * 100) as avg_increase_pct
  from salary_history
  where datediff(curdate(), hire_date) > 1825;
end$$

delimiter ;

-- Create a function that calculates the total sales revenue generated by each employee in the Sales department, considering both individual and team contributions.

delimiter $$

create function total_sales_revenue()
returns int
deterministic
begin
	declare total_revenue int;
  select e.employee_id, sum(s.individual_sales + s.team_sales) as total_revenue
  from employees e
  join sales s on e.employee_id = s.employee_id
  where e.department = 'sales'
  group by e.employee_id;
end ;;
$$

delimiter ;

-- Develop a stored procedure that accepts a date range as input and retrieves all employee attendance records within that period, including late arrivals and early departures.

delimiter $$

create procedure get_attendance_by_date_range(in start_date date, in end_date date)
deterministic
begin
  select *
  from attendance
  where attendance_date between start_date and end_date
    and (status = 'late' or status = 'early departure');
end$$

delimiter ;


-- Write a function that determines the average number of projects handled by employees in each department and identifies departments with exceptionally high or low project volumes.

delimiter $$

create function avg_projects_per_department()
returns int
deterministic
begin
	declare avg_projects int;
	select department_id,
         avg(project_count) as avg_projects,
         case
           when avg(project_count) > 10 then 'high'
           when avg(project_count) < 3 then 'low'
           else 'normal'
         end as volume_flag
  from (
    select department_id, count(project_id) as project_count
    from employee_projects
    group by employee_id, department_id
  ) as sub
  group by department_id;
  return avg_projects;
end;;
$$
delimiter ;


-- Create a stored procedure that takes a job title as an input parameter and returns the list of employees holding that job title, along with the total compensation considering bonuses and allowances.

delimiter $$

create procedure get_employees_with_compensation(in job_title varchar(50))
deterministic
begin
  select e.employee_id, e.first_name, e.salary,
         (e.salary + b.bonus + a.allowance) as total_compensation
  from employees e
  left join bonuses b on e.employee_id = b.employee_id
  left join allowances a on e.employee_id = a.employee_id
  where e.job_title = job_title;
end$$

delimiter ;


-- Write a stored procedure that calculates the performance rating for each employee based on various criteria, such as project completion, client feedback, and adherence to deadlines.

delimiter $$

create procedure calculate_performance_ratings()
deterministic
begin
  select e.employee_id,
         round((p.project_score * 0.4 + f.feedback_score * 0.3 + d.deadline_score * 0.3), 2) as performance_rating
  from employees e
  join performance p on e.employee_id = p.employee_id
  join feedback f on e.employee_id = f.employee_id
  join deadlines d on e.employee_id = d.employee_id;
end$$

delimiter ;


-- Create a function that determines the average time taken to resolve customer issues for each support agent, considering different issue categories and urgency levels.

delimiter $$

create function avg_resolution_time()
returns int
deterministic
deterministic
begin
	declare avg_resolution_hours int;
  select agent_id,
         avg(timestampdiff(hour, issue_created, issue_resolved)) as avg_resolution_hours
  from support_issues
  group by agent_id;
  return avg_resolution_hours;
end;
$$

delimiter ;


-- Develop a stored procedure that accepts a date range and a specific project ID as input and retrieves all employee work hours dedicated to that project within the given period.

delimiter $$

create procedure get_project_work_hours(in project_id int, in start_date date, in end_date date)
deterministic
begin
  select employee_id, sum(hours_worked) as total_hours
  from project_hours
  where project_id = project_id
    and work_date between start_date and end_date
  group by employee_id;
end$$

delimiter ;


-- Write a function that calculates the employee turnover rate for each department, considering the number of new hires and the number of departures over a specified time frame.

delimiter $$

create function turnover_rate_by_department(start_date date, end_date date)
returns int
deterministic
begin
	declare turnover_rate int;
  select department_id,
         (count(d.employee_id) / count(e.employee_id)) * 100 into turnover_rate
  from employees e
  left join departures d on e.employee_id = d.employee_id
  where hire_date <= end_date
    and departure_date between start_date and end_date
  group by department_id;
  return turnover_rate;
end;;
$$

delimiter ;


-- Create a stored procedure that takes a location as an input parameter and returns the list of employees who have been involved in projects related to that location, along with their project contributions and performance ratings.
delimiter $$

create procedure get_employees_by_project_location(in location_name varchar(50))
deterministic
begin
  select e.employee_id, e.first_name, p.project_name, ep.contribution_hours, ep.performance_rating
  from employees e
  join employee_projects ep on e.employee_id = ep.employee_id
  join projects p on ep.project_id = p.project_id
  where p.location = location_name;
end$$

delimiter ;

