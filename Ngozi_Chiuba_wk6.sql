use capstone;

-- 1) WORKFORCE DISTRIBUTION ACROSS VARIOUS DEPARTMENTS
	select e.department_id, d.department_name, count(e.department_id) as Number_of_employees from employees e
	right join departments d
	on  e. department_id = d.department_id
	group by d.department_id, d.department_name
	order by count(employee_id) desc;
    /* The Shipping Department has the highest headcount with 45 employees*/


-- 2) SALARY COMPARISON
	select  d.department_name, round(avg(e.salary),2)  as avg_salary from employees e
	inner join departments d
	on  e. department_id = d.department_id
	group by d.department_name
	order by avg_salary desc;
    
    /*Highest average = The Executive department (19333.33)
    Least average  = The shipping deparment (3475.56) */


-- 3) SALARY BAND FOR EMPLOYEES
	-- a) Classification of all employees into salary bandS
		select employee_id, emp_name, salary,
				case
				when  salary  > 10000 then "High"
				when salary between 5000 and 10000 then "Medium"
				else "Low"
				end as salary_band
	from employees
    order by salary desc;

	-- b) Count of number of employees in each salary band
			select
				case
				when  salary  > 10000 then "High"
				when salary between 5000 and 10000 then "Medium"
				else "Low"
				end as salary_band, 
			count(case
				when  salary  > 10000 then "High"
				when salary between 5000 and 10000 then "Medium"
				else "Low"
			end )as number_of_employees
		from employees
		group by salary_band
		order by number_of_employees desc;
/*High = 15 employees; Medium = 43 employees while Low = 49 employees*/


-- 4) COUNTRY LEVEL ANALYSIS
	select c.country_name, count(distinct d.department_id) as no_of_department
	from countries c
	left join employees e
	on c. country_id= e.country_id
	left join departments d 
	on e.department_id= d.department_id
	group by  c.country_id, c.country_name
    order by no_of_department desc;

-- 5) HIGH EARNERS 
	select employee_id, emp_name, salary from employees 
	where salary > (select avg(salary) from employees)
    order by salary desc;
    
    
-- 6) DEPARTMENT LEADERS
	select d.department_name, e.manager_name as manager_name, 
			count(e.department_id) as no_of_employees 
	from employees e
	inner join departments d
	on  e. department_id = d.department_id
	group by  d.department_id, d.department_name, e.manager_name
	order by no_of_employees desc;
    
    
-- 7) JOB ROLE ANALYSIS
	-- a) Average Salary for each Job Title
		with job_title_avg as (
			select job_title, round(avg(e.salary),2) as avg_salary from employees e
					join jobs j on e.job_id =j.job_id
			group by job_title)
			select job_title, avg_salary from job_title_avg
            order by avg_salary desc;
    
    -- b) Job Titles with Average Salary above 12,0000 
		with job_title_avg as (
			select job_title, round(avg(e.salary),2) as avg_salary from employees e
					join jobs j on e.job_id =j.job_id
			group by job_title)
			select job_title, avg_salary from job_title_avg
			having avg_salary > 12000
            order by avg_salary desc;
/* The President, Administration Vice President, Marketing Manager and Sales Manager has  an average salary of above 12,000*/

-- 8)EMPLOYEE RANKING 
	select e.employee_id, e.emp_name, e.department_id,d.department_name, e.salary,
		row_number() over (partition by e.department_id
        order by e.salary desc)
        as salary_rank
		from employees e
	left join departments d
	on e.department_id= d.department_id
    order by d.department_name, salary_rank;
    
    
-- 9) SALARY GROWTH 
		select c.country_name, sum(e.salary) as total_salary_cost
		from countries c
		join employees e
		on c. country_id= e.country_id
		group by c.country_name
		order by total_salary_cost desc;
	

-- 10) WORKFORCE GAPS
	select j. job_id, j. job_title
		from jobs j
        left join employees e
        on j.job_id= e.job_id
        where e.job_id is null;
/* There is no job role without an employee. All job roles have at least one employee*/
	
        
	