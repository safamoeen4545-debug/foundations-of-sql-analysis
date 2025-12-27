select * from "Basic practice question"

	  
INSERT INTO "Basic practice question" ( "employee id", name, department, salary, hire_date)
VALUES
(1, 'Ali', 'IT', 60000, '2022-01-15'),
(2, 'Sara', 'HR', 45000, '2021-07-10'),
(3, 'Ahmed', 'IT', 70000, '2020-03-20'),
(4, 'Ayesha', 'Finance', 50000, '2023-02-01'),
(5, 'Usman', 'HR', 48000, '2022-09-12');

--Write a query to display all records from the employees table.

select * from "Basic practice question"

--Display only the name and salary of all employees. 

SELECT 
      (name, salary) FROM "Basic practice question";

--Find employees who work in the IT department
	  
select * from "Basic practice question"
where department = 'IT';

--Show employees with salary greater than 50,000

select * from "Basic practice question"
where salary > '50000';

--Employees hired after 1st January 2022

select * from "Basic practice question"
where hire_date < '2022-01-01';

--HR employees with salary greater than 45,000

select * from "Basic practice question"
      where department = 'HR'
	  And salary >45000;

--Sort employees by salary (ascending)

select * from "Basic practice question"
order by salary asc;

--Sort employees by hire date (descending

select * from "Basic practice question"
order by hire_date desc;

--Employees whose name starts with 'A'

select * from "Basic practice question"
where name like  'A%';

--Employees with salary between 45,000 and 65,000

select * from "Basic practice question"
where salary between 45000 and 65000;

--Count total employees

SELECT COUNT(*) AS total_employees
FROM "Basic practice question";

--Average salary of all employees

SELECT avg( salary) AS avg_salary 
from "Basic practice question";

--Maximum salary

SELECT max( salary) AS max_salary 
from "Basic practice question";

--Total salary paid
select sum (salary) as total_salary
from "Basic practice question"

--Count employees in each department

SELECT department, COUNT(*) AS employee_count
FROM "Basic practice question"
GROUP BY department;

--Average salary per department

SELECT department, avg(salary) AS salary_avg_department
FROM "Basic practice question"
GROUP BY department;

--Departments with average salary greater than 50,000

SELECT department, AVG(salary) AS avg_salary
FROM "Basic practice question"
GROUP BY department
HAVING AVG(salary) > 50000;

--Departments with more than one employee

SELECT department, COUNT(*) AS employee_count
FROM "Basic practice question"
GROUP BY department
HAVING COUNT(*) > 1;

--Extract year from hire_date

SELECT name, EXTRACT(YEAR FROM hire_date) AS hire_year
FROM "Basic practice question";

--Employees hired in 2022

SELECT * 
FROM "Basic practice question"
WHERE EXTRACT(YEAR FROM hire_date) = 2022;

--Display current date

SELECT CURRENT_DATE;

--Calculate years worked (approximate)

SELECT 
    name,
    DATE_PART('year', AGE(CURRENT_DATE, hire_date)) AS years_worked
FROM "Basic practice question";



