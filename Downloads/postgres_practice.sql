CREATE TABLE  nandu.customer(
   customer_id INT PRIMARY KEY,
   customer_name VARCHAR(50),
   mobile_no BIGINT,
   email VARCHAR(100),
   gender VARCHAR(10),
   door_no VARCHAR(20),
   village VARCHAR(50),
   city VARCHAR(50),
   state VARCHAR(50),
   country VARCHAR(50),
   pincode INT
);

create schema nandu;

INSERT INTO nandu.customer
(customer_id, customer_name, mobile_no, email, gender, door_no, village, city, state, country, pincode)
VALUES
(1, 'Ramesh', 9876543210, 'ramesh@gmail.com', 'Male', '1-101', 'Kukatpally', 'Hyderabad', 'Telangana', 'India', 500072),

(2, 'Suresh', 9876543211, 'suresh@gmail.com', 'Male', '2-202', 'Madhapur', 'Hyderabad', 'Telangana', 'India', 500081),

(3, 'Priya', 9876543212, 'priya@gmail.com', 'Female', '3-303', 'Gachibowli', 'Hyderabad', 'Telangana', 'India', 500032),

(4, 'Anitha', 9876543213, 'anitha@gmail.com', 'Female', '4-404', 'Miyapur', 'Hyderabad', 'Telangana', 'India', 500049),

(5, 'Kiran', 9876543214, 'kiran@gmail.com', 'Male', '5-505', 'Ameerpet', 'Hyderabad', 'Telangana', 'India', 500016),

(6, 'Lakshmi', 9876543215, 'lakshmi@gmail.com', 'Female', '6-606', 'Patancheru', 'Sangareddy', 'Telangana', 'India', 502319),

(7, 'Vijay', 9876543216, 'vijay@gmail.com', 'Male', '7-707', 'BHEL', 'Hyderabad', 'Telangana', 'India', 500037),

(8, 'Divya', 9876543217, 'divya@gmail.com', 'Female', '8-808', 'Manikonda', 'Hyderabad', 'Telangana', 'India', 500089),

(9, 'Rahul', 9876543218, 'rahul@gmail.com', 'Male', '9-909', 'Nizampet', 'Hyderabad', 'Telangana', 'India', 500090),

(10, 'Sneha', 9876543219, 'sneha@gmail.com', 'Female', '10-100', 'Kompally', 'Hyderabad', 'Telangana', 'India', 500014);

 SELECT tablename FROM pg_tables
WHERE schemaname = 'public';

create schema nandu;

SELECT * FROM information_schema.ta

select * from nandu.customer;

SELECT customer_id, customer_name, city
FROM nandu.customer;

SELECT *
FROM customer2
WHERE gender = 'Male';

SELECT *
FROM customer2
WHERE city = 'Hyderabad';

SELECT *
FROM customer2
WHERE pincode > 500000;

SELECT *
FROM customer2
ORDER BY customer_name ASC;

SELECT *
FROM customer2
ORDER BY customer_name DESC;

SELECT DISTINCT city
FROM customer2;

SELECT *
FROM customer2
WHERE customer_name LIKE 'A%';

SELECT *
FROM customer2
WHERE customer_name LIKE '%a';

SELECT COUNT(*) AS total_customers
FROM customer2;

SELECT COUNT(*) AS male_customers
FROM customer2
WHERE gender = 'Male';

SELECT MAX(pincode)
FROM customer2;

SELECT MIN(pincode)
FROM customer2;

SELECT city, COUNT(*)
FROM customer2
GROUP BY city;

SELECT city, COUNT(*)
FROM customer2
GROUP BY city
HAVING COUNT(*) > 2;

SELECT *
FROM customer2
WHERE gender = 'Male'
AND city = 'Hyderabad';

SELECT *
FROM customer2
WHERE city = 'Hyderabad'
OR city = 'Vijayawada';

SELECT *
FROM customer2
WHERE pincode BETWEEN 500000 AND 600000;

SELECT *
FROM customer2
WHERE city IN ('Hyderabad', 'Vijayawada', 'Guntur');

SELECT *
FROM customer2
WHERE customer_name LIKE '%an%';

SELECT *
FROM customer2
WHERE customer_name LIKE '_____';

UPDATE customer2
SET city = 'Hyderabad'
WHERE customer_id = 1;

DELETE FROM customer2
WHERE customer_id = 5;

delete all records
DELETE FROM customer2;
remove all data quickly
TRUNCATE TABLE customer2;

ALTER TABLE customer2
ADD age INT;

ALTER TABLE customer2
RENAME COLUMN phone_number TO  mobile_no ;

ALTER TABLE customer2
DROP COLUMN age;

select * from customer2;

INSERT INTO customer
(customer_id, customer_name, mobile_no, email, gender, door_no, village, city, state, country, pincode)
VALUES
(5, 'Arjun Naidu', 9988776655, 'arjun@gmail.com', 'Male', '3-67', 'Gopalapatnam', 'Visakhapatnam', 'Andhra Pradesh', 'India', 530027),

(6, 'Divya Sharma', 9012345678, 'divya@gmail.com', 'Female', '4-89', 'Seethammadhara', 'Visakhapatnam', 'Andhra Pradesh', 'India', 530013),

(7, 'Kiran Varma', 9090909090, 'kiran@gmail.com', 'Male', '5-10', 'MVP Colony', 'Visakhapatnam', 'Andhra Pradesh', 'India', 530017),

(8, 'Anitha Rao', 9345678901, 'anitha@gmail.com', 'Female', '6-22', 'Dwaraka Nagar', 'Visakhapatnam', 'Andhra Pradesh', 'India', 530016),

(9, 'Rahul Sai', 9871234567, 'rahul@gmail.com', 'Male', '7-33', 'Akkayyapalem', 'Visakhapatnam', 'Andhra Pradesh', 'India', 530016),

(10, 'Pooja Patel', 9988123456, 'pooja@gmail.com', 'Female', '8-44', 'Gajuwaka', 'Visakhapatnam', 'Andhra Pradesh', 'India', 530026),

(11, 'Vikram Reddy', 9011122233, 'vikram@gmail.com', 'Male', '9-55', 'Anakapalle', 'Visakhapatnam', 'Andhra Pradesh', 'India', 531001),

(12, 'Keerthi Devi', 9870001112, 'keerthi@gmail.com', 'Female', '10-66', 'Bhimili', 'Visakhapatnam', 'Andhra Pradesh', 'India', 531163);

CREATE TABLE nandu.department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO nandu.department (dept_id, dept_name, location)
VALUES
(101, 'HR', 'Hyderabad'),
(102, 'Finance', 'Bangalore'),
(103, 'IT', 'Chennai'),
(104, 'Sales', 'Mumbai'),
(105, 'Marketing', 'Pune');

select * from nandu.department;
CREATE TABLE nandu.employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

INSERT INTO nandu.employee (emp_id, emp_name, salary, dept_id)
VALUES
(1, 'Nandu', 25000, 103),
(2, 'Ravi', 30000, 101),
(3, 'Kiran', 35000, 102),
(4, 'Priya', 40000, 103),
(5, 'Anjali', 45000, 104),
(6, 'Suresh', 50000, 105),
(7, 'Mahesh', 55000, 103),
(8, 'Divya', 60000, 102),
(9, 'Ramesh', 65000, 101),
(10, 'Sneha', 70000, 104);

SET search_path TO nandu;

show search_path;
select * from nandu.employee;

select count(*)
from information_schema.tables
where table_schema='nandu';

select table_name
from information_schema.tables
where table_schema='nandu';

select * from nandu.employee;
SELECT emp_name
FROM nandu.employee;

SELECT *
FROM nandu.employee
WHERE salary > 50000;

SELECT *
FROM nandu.employee
WHERE dept_id = 103;

SELECT *
FROM nandu.employee
WHERE salary BETWEEN 30000 AND 60000;

SELECT *
FROM nandu.employee
ORDER BY salary ASC;

SELECT *
FROM nandu.employee
ORDER BY salary deSC;

SELECT COUNT(*) AS total_employees
FROM nandu.employee;

SELECT max(salary) as max_salary
FROM nandu.employee;

SELECT min(salary) as min_salary
FROM nandu.employee;

SELECT avg(salary) as avg_salary
FROM nandu.employee;

SELECT SUM(salary) AS total_salary
FROM nandu.employee;

select e.emp_name,
d.dept_name from employee e
inner join department d
on e.dept_id=d.dept_id;

select e.emp_name,
d.dept_name from employee e
right join department d
on e.dept_id=d.dept_id;


SELECT e.emp_name,
       d.dept_name
FROM nandu.employee e
INNER JOIN nandu.department d
ON e.dept_id = d.dept_id;

SELECT e.emp_name,
       d.dept_name,
	   d.location
FROM nandu.employee e
INNER JOIN nandu.department d
ON e.dept_id = d.dept_id;

SELECT e.*
FROM nandu.employee e
INNER JOIN nandu.department d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

SELECT MAX(salary)
FROM nandu.employee
WHERE salary < (
    SELECT MAX(salary)
    FROM nandu.employee
);

SELECT min(salary)
FROM nandu.employee
WHERE salary < (
    SELECT Min(salary)
    FROM nandu.employee
);

SELECT d.dept_id,
       d.dept_name,
       e.emp_name
FROM nandu.department d
LEFT JOIN nandu.employee e
ON d.dept_id = e.dept_id;

SELECT e.emp_name,
       d.dept_name,
       d.location
FROM nandu.department d
RIGHT JOIN nandu.employee e
ON d.dept_id = e.dept_id;

SELECT e.emp_name,
       d.dept_name
FROM nandu.employee e
CROSS JOIN nandu.department d;

SELECT dept_id,
       COUNT(*) AS employee_count
FROM nandu.employee
GROUP BY dept_id;

SELECT dept_id,
       AVG(salary) AS avg_salary
FROM nandu.employee
GROUP BY dept_id;

SELECT dept_id,
       COUNT(*) AS total_employees
FROM nandu.employee
GROUP BY dept_id
HAVING COUNT(*) > 2;

SELECT *
FROM nandu.employee
WHERE salary >
(
    SELECT AVG(salary)
    FROM nandu.employee
);

SELECT e.emp_name,
       e.salary,
       d.dept_name,
       d.location
FROM nandu.employee e
JOIN nandu.department d
ON e.dept_id = d.dept_id;