-- ✅ 1. Table Creation Script
Create database Employee;
use Employee;
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    gender VARCHAR(10),
    mother_tongue VARCHAR(30),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    dob DATE,
    doj DATE,
    experience INT
);

-- ✅ 2. INSERT Script – 50 Employees

INSERT INTO employee VALUES
(101,'Arun','Male','Tamil','IT',45000,'1998-05-12','2021-07-01',3),
(102,'Divya','Female','Tamil','HR',38000,'1999-08-20','2022-01-15',2),
(103,'Karthik','Male','Telugu','Finance',52000,'1997-03-10','2020-06-10',4),
(104,'Meena','Female','Tamil','IT',60000,'1996-11-05','2019-08-25',5),
(105,'Rahul','Male','Hindi','Sales',30000,'2000-02-18','2023-02-01',1),
(106,'Sneha','Female','Kannada','HR',42000,'1998-07-22','2021-03-12',3),
(107,'Vijay','Male','Tamil','IT',55000,'1997-09-14','2020-10-05',4),
(108,'Anita','Female','Hindi','Marketing',36000,'1999-12-01','2022-06-18',2),
(109,'Suresh','Male','Telugu','Finance',48000,'1996-01-30','2019-04-10',5),
(110,'Pooja','Female','Marathi','HR',39000,'1998-04-09','2021-11-20',3),
(111,'Ramesh','Male','Tamil','Sales',34000,'1997-06-15','2020-02-17',4),
(112,'Kavya','Female','Kannada','IT',62000,'1996-10-11','2018-07-01',6),
(113,'Ajay','Male','Hindi','IT',58000,'1995-12-25','2019-01-10',6),
(114,'Nisha','Female','Tamil','Finance',46000,'1998-03-19','2021-05-05',3),
(115,'Manoj','Male','Malayalam','Operations',40000,'1997-08-02','2020-09-14',4),
(116,'Priya','Female','Tamil','HR',37000,'1999-11-28','2022-08-01',2),
(117,'Deepak','Male','Hindi','Marketing',43000,'1998-02-07','2021-06-21',3),
(118,'Revathi','Female','Tamil','IT',51000,'1997-05-30','2020-01-15',4),
(119,'Sunil','Male','Kannada','Finance',49000,'1996-09-09','2019-12-12',5),
(120,'Aishwarya','Female','Telugu','Sales',35000,'2000-01-18','2023-03-10',1),
(121,'Ganesh','Male','Tamil','Operations',41000,'1997-04-14','2020-07-07',4),
(122,'Shalini','Female','Hindi','HR',36000,'1999-06-21','2022-02-14',2),
(123,'Prakash','Male','Telugu','IT',57000,'1996-12-03','2019-05-01',5),
(124,'Swathi','Female','Kannada','Marketing',39000,'1998-08-16','2021-09-09',3),
(125,'Naveen','Male','Tamil','Finance',53000,'1997-01-27','2020-11-11',4),
(126,'Keerthi','Female','Tamil','IT',60000,'1996-03-05','2018-06-20',6),
(127,'Mohit','Male','Hindi','Sales',32000,'2000-07-08','2023-01-05',1),
(128,'Latha','Female','Tamil','HR',44000,'1997-10-23','2020-04-18',4),
(129,'Sanjay','Male','Marathi','Operations',47000,'1996-02-11','2019-08-30',5),
(130,'Bhavya','Female','Kannada','IT',56000,'1998-12-17','2021-12-01',3),
(131,'Arvind','Male','Hindi','Finance',50000,'1997-09-06','2020-03-25',4),
(132,'Harini','Female','Tamil','Marketing',38000,'1999-05-13','2022-07-07',2),
(133,'Rohit','Male','Hindi','IT',61000,'1996-11-19','2018-09-15',6),
(134,'Yamini','Female','Telugu','HR',40000,'1998-06-01','2021-10-10',3),
(135,'Balaji','Male','Tamil','Sales',36000,'1999-01-09','2022-04-04',2),
(136,'Neha','Female','Hindi','Finance',48000,'1997-07-27','2020-02-20',4),
(137,'Kiran','Male','Kannada','Operations',42000,'1998-03-16','2021-06-06',3),
(138,'Sandhya','Female','Tamil','IT',59000,'1996-08-08','2019-01-01',5),
(139,'Lokesh','Male','Telugu','Marketing',45000,'1997-11-04','2020-12-12',4),
(140,'Anusha','Female','Telugu','HR',37000,'1999-02-25','2022-09-09',2),
(141,'Vimal','Male','Tamil','IT',54000,'1997-04-03','2020-05-15',4),
(142,'Preethi','Female','Tamil','Finance',41000,'1998-09-29','2021-08-08',3),
(143,'Sathish','Male','Tamil','Operations',43000,'1996-06-18','2019-03-03',5),
(144,'Ritu','Female','Hindi','Marketing',39000,'1999-10-10','2022-11-11',2),
(145,'Madhan','Male','Tamil','Sales',35000,'2000-12-01','2023-06-01',1),
(146,'Pallavi','Female','Marathi','HR',42000,'1997-02-14','2020-07-20',4),
(147,'Harsha','Male','Telugu','IT',58000,'1996-05-26','2018-12-12',6),
(148,'Uma','Female','Tamil','Operations',40000,'1998-01-05','2021-04-04',3),
(149,'Nitin','Male','Hindi','Finance',51000,'1997-08-31','2020-09-09',4),
(150,'Saranya','Female','Tamil','IT',62000,'1996-04-22','2018-01-10',6);



-- PART A – Basic SELECT & Filtering (10 Questions)
-- 1.	Display all records from the employee table.
select * 
from employee;
-- 2.	Show only employee name, department, and salary.
select emp_name, department,salary
from employee;

-- 3.	List all employees working in the IT department.
select emp_name,department
from employee
where department="IT";

-- 4.	Display employees whose salary is greater than 50,000.
select emp_name,salary
from employee
where salary>50000;

-- 5.	List all female employees.
select emp_name,gender
from employee
where gender="female";

-- 6.	Display employees whose mother tongue is Tamil.
select emp_name,mother_tongue
from employee
where mother_tongue="tamil";

-- 7.	Show employees who joined the company after 2021-01-01.
select emp_name,doj
from employee 
where doj>"2021-01-01"
order by doj;

-- 8.	Display employees whose experience is less than 3 years.
select emp_name,experience
from employee 
where experience>3
;
-- 9.	List employees belonging to HR or Finance departments.
select emp_name,department
from employee 
where department= "Finance"or department="HR";
-- 10.	Display employees whose salary is between 40,000 and 60,000.
select emp_name,salary
from employee
where salary between 40000 and 60000;
-- ________________________________________
-- 🔹 PART B – Sorting, DISTINCT & Pattern Matching (10 Questions)
-- 11.	Display employees ordered by salary in descending order.
select emp_name,salary 
from employee
order by salary;

-- 12.	List employees ordered by date of joining (DOJ).
select emp_name, doj
from employee
order by doj;

-- 13.	Display distinct departments in the company.
select distinct(department)
from employee;

-- 14.	Display distinct mother tongues of employees.
select distinct(mother_tongue)
from employee;

-- 15.	List employee names that start with ‘A’.
select emp_name
from employee
where emp_name like ("A%");
-- 16.	List employee names that end with ‘a’.
select emp_name
from employee
where emp_name like ("%A");

-- 17.	Display employees whose name contains the letter ‘i’.
select emp_name
from employee
where emp_name like ("%i%");

-- 18.	Display employees sorted by department and salary.
select emp_name ,department,salary
from employee
order by department,salary;
-- 19.	List employees ordered by experience (highest first).
select emp_name,experience
from employee
order by experience desc;
-- 20.	Display the top 5 highest paid employees.
select * from employee;

select emp_name,salary
from employee
order by salary desc
limit 5;
-- ________________________________________
-- 🔹 PART C – Aggregate Functions (10 Questions)
-- 21.	Find the total number of employees.
select count(*)
from employee;

-- 22.	Find the average salary of all employees.
select avg(salary) as Avg_Salary
from employee;

-- 23.	Find the highest salary in the company.
select max(salary) as Highest_Salary
from employee;
-- 24.	Find the lowest salary in the company.
select min(salary) as Highest_Salary
from employee;
-- 25.	Count the number of female employees.
select Gender,count(Gender="female")
from employee
where gender="female";

-- 26.	Find the average salary of male employees.
select Gender,avg(salary) as AVG_SALARY
from employee
where gender="male";

-- 27.	Count the number of employees in the IT department.
select department,count(department)
from employee
where department="IT";
-- 28.	Find the total salary paid to all employees.
select sum(salary) as Tot_Salary
from employee;
-- 29.	Find the average experience of employees.
select avg(experience) as AVG_Experience
from employee;

-- 30.	Count employees whose salary is more than 45,000.
select count(emp_name)
from employee
where salary> 45000;
-- ________________________________________
-- 🔹 PART D – GROUP BY & HAVING (Single Table) (10 Questions)
-- 31.	Display department-wise employee count.
select * from employee;

select department, count(emp_name)
from employee
group by department;

-- 32.	Find department-wise average salary.
select department, avg(salary)
from employee
group by department;

-- 33.	Display mother tongue-wise employee count.
select mother_tongue, count(emp_name)
from employee
group by mother_tongue;

-- 34.	Display gender-wise employee count.
select Gender, count(emp_name)
from employee
group by Gender;

-- 35.	Find departments having more than 5 employees.
select department,count(department)
from employee
group by department
having count(emp_name)>5;

-- 36.	Display mother tongues having average salary above 45,000.
select mother_tongue,avg(Salary)
from employee
group by mother_tongue
having avg(salary)>45000;

-- 37.	Find departments where maximum salary exceeds 60,000.
select department,max(salary)
from employee
group by department
having max(salary)>60000;

-- 38.	Display departments with average experience greater than 4 years.
select department,avg(experience)
from employee
group by department
having avg(experience)>4;

-- 39.	Find gender-wise average salary.
select Gender, avg(salary)
from employee
group by Gender
;

-- 40.	Display departments having total salary above 3,00,000.
select department ,sum(salary)
from employee
group by department
having sum(salary)>300000;
-- ________________________________________
-- 🔹 PART E – Date & Experience-Based Queries (10 Questions)
-- 41.	Display employees born after 1998.
select emp_name,dob
from employee
where year(dob)>1998;

-- 42.	Find employees who joined in the year 2020.
select emp_name ,year(doj)
from employee
where year(doj)="2020";

select * from employee;
-- 43.	Display employees whose date of birth month is May.
select emp_name ,dob
from employee
where month(dob)="05";

-- 44.	Find employees with more than 5 years of experience.
select emp_name ,experience
 from employee
 where experience>5;
 
-- 45.	Display employees who joined in the last 3 years.
select emp_name,year(doj)
from employee
where year(doj) between 2021 and 2023
;

-- 46.	Find the youngest employee (based on DOB).
select* from employee;

select emp_name,dob
from employee
order by dob desc
limit 1;
-- 47.	Find the most experienced employee.
select emp_name,(experience)
from employee
order by experience desc
limit 6;
-- 48.	Display employees whose age is greater than 25 years.
select emp_name ,dob,(year(curdate())-year(dob)) as age
from employee
where (year(curdate())-year(dob)) >=25;

-- 49.	Find employees who joined before 2020.
select emp_name,doj
from employee
where year(doj)<2020
order by doj;

-- 50.	Display employees who joined in the same year as their experience value (logic-based).
select emp_name,doj,experience,(year(curdate())-year(doj)) as experience_in_cur_company
from employee
where (year(curdate())-year(doj));


-- ________________________________________
-- ⭐ Bonus / Challenge Questions (Optional)
-- 51.	Categorize employees as Low / Medium / High salary using CASE WHEN.
select emp_name ,salary,
	case
		 when 45000>salary then "Low"
         when salary between 45000 and 55000 then "Medium"
         else "high"
	end as category
from employee;

-- 52.	Calculate current age of each employee using DOB.
select emp_name ,(year(curdate())-year(dob)) as age
from employee
where (year(curdate())-year(dob)) >=25;

-- 53.	Calculate experience from DOJ instead of using the experience column.
select emp_name,dob,doj,experience ,(year(curdate())-year(doj)) as EXPERIENCE_IN_OUR_COMP ,((year(curdate())-year(doj))+experience) as Current_Exp
from employee;

-- 54.	Display employees whose salary is above department average (can be attempted later with subqueries).
select * 
from(
	 select department,avg(salary) as avg_salary
     from employee
     group by department
     ) employee;

-- 55.	Identify employees eligible for promotion (experience ≥ 5 and salary ≥ 50,000).
select emp_name,experience,salary
from employee
where experience >=5 and salary >=50000;



