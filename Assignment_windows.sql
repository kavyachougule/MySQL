-- Find the top 3 highest paid employees in each department using RANK().
with high_sal as(
select employee_id,salary,department_id,
rank() over (partition by department_id order by salary desc) as rank_sal 
from employees)
select * from high_sal where rank_sal<=3;

-- Assign a unique row number to each employee within their department using ROW_NUMBER() based on salary descending.

select employee_id,department_id,
row_number() over (partition by department_id order by salary desc)as row_num from employees;

-- List departments where at least two employees share the same salary rank using DENSE_RANK().
use hr;
with same_sal as(
	select department_id,salary,
    dense_rank() over (partition by department_id order by salary desc) as rnk
    from employees
)
select distinct department_id
from same_sal
group by department_id, rnk
having count(*)>=2;

select * from employees;
-- Divide employees into 4 equal salary groups using NTILE(4) and display the group number along with employee details.

with grp_num as (
select employee_id,first_name,last_name,DEPARTMENT_ID,
ntile(4) over (order by salary desc) as group_number
from employees)
select * from grp_num;

-- For each employee, show their salary and the average salary of their department using AVG() as a window function.

select employee_id,salary,DEPARTMENT_ID,
round(avg(salary) over (partition by department_id),2)as dept_avg_sal
from employees;

-- Show the running total of salaries for each department ordered by hire date using SUM() window function.

select department_id,
sum(salary) over (partition by department_id order by hire_date)as running_total
from employees;

-- Find the maximum salary in each department and compare it with each employee’s salary.
with comp_sal as(
select salary,max(salary) over (partition by department_id)as max_sal
from employees)
select salary,max_sal,
case
	when max_sal>salary then 'Salary is minimun'
    when max_sal <salary then 'Salary is maximum'
    else 'Equal salary'
end as compare
from comp_sal;

-- For each employee, show their salary and the salary of the employee hired just before them using LAG().

select salary,
lag(salary) over (order by hire_date)as prev_hired_sal
from employees;

-- Display each employee’s salary and the salary of the next hired employee in the same department using LEAD().

select department_id,salary,
lead(salary) over (partition by department_id order by hire_date)as nxt_hired_sal
from employees;

-- List each department and show the first and last hired employee using FIRST_VALUE() and LAST_VALUE() functions.

with emp as(
select employee_id,first_name, department_id,
first_value(EMPLOYEE_ID) over (partition by department_id order by hire_date) as first_hired_emp,
last_value(EMPLOYEE_ID) over (partition by department_id order by hire_date
rows between unbounded preceding and unbounded following
)as last_hired_emp
from employees
)
select EMPLOYEE_ID,first_name,DEPARTMENT_ID
from emp
where employee_id in (first_hired_emp, last_hired_emp);

select * from employees order by department_id;


