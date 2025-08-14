mysql> create table courses (
    -> course_id int auto_increment primary key,
    -> course_name varchar(20) not null,
    -> department_id int not null,
    -> credits int not null
    -> );
Query OK, 0 rows affected (0.289 sec)

mysql> insert into courses
    -> values
    -> (101, 'Introduction to SQL', 1, 3),
    -> (102, 'Data Structures', 2, 4),
    -> (103, 'Quantum Mechanics', 3, 5),
    -> (104, 'Organic Chemistry', 4, 4),
    -> (105, 'Genetics', 5, 3);
Query OK, 5 rows affected (0.079 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from courses;
+-----------+---------------------+---------------+---------+
| course_id | course_name         | department_id | credits |
+-----------+---------------------+---------------+---------+
|       101 | Introduction to SQL |             1 |       3 |
|       102 | Data Structures     |             2 |       4 |
|       103 | Quantum Mechanics   |             3 |       5 |
|       104 | Organic Chemistry   |             4 |       4 |
|       105 | Genetics            |             5 |       3 |
+-----------+---------------------+---------------+---------+
5 rows in set (0.008 sec)

mysql> create table departments (
    -> department_id int auto_increment primary key,
    -> department_name varchar(20) not null);
Query OK, 0 rows affected (0.258 sec)

mysql> insert into departments
    -> values
    -> (1, 'Computer Science'),
    -> (2, 'Mathematics'),
    -> (3, 'Physics'),
    -> (4, 'Chemistry'),
    -> (5, 'Biology');
Query OK, 5 rows affected (0.072 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from departments ;
+---------------+------------------+
| department_id | department_name  |
+---------------+------------------+
|             1 | Computer Science |
|             2 | Mathematics      |
|             3 | Physics          |
|             4 | Chemistry        |
|             5 | Biology          |
+---------------+------------------+
5 rows in set (0.016 sec)

mysql> create table students (
    -> student_id int auto_increment primary key,
    -> first_name varchar(20) not null,
    -> last_name varchar(20) not null,
    -> email varchar(30) not null,
    -> birth_date date not null,
    -> enrollment_date date not null);
Query OK, 0 rows affected (0.484 sec)

mysql> insert into students
    -> values
    -> (1, 'John', 'Doe', 'john.doe@gmail.com', '2000-01-15', '2022-08-01'),
    -> (2, 'Jane', 'Smith', 'jane.smith@gmail.com', '1999-04-25', '2022-08-01'),
    -> (3, 'Sam', 'Wilson', 'sam.wilson@gmail.com', '2001-05-20', '2023-01-10'),
    -> (4, 'Lisa', 'Brown', 'lisa.brown@gmail.com', '1998-12-05', '2018-07-15'),
    -> (5, 'Mike', 'Taylor', 'mike.taylor@gmail.com', '2002-09-09', '2020-09-01');
Query OK, 5 rows affected (0.084 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from students ;
+------------+------------+-----------+-----------------------+------------+-----------------+
| student_id | first_name | last_name | email                 | birth_date | enrollment_date |
+------------+------------+-----------+-----------------------+------------+-----------------+
|          1 | John       | Doe       | john.doe@gmail.com    | 2000-01-15 | 2022-08-01      |
|          2 | Jane       | Smith     | jane.smith@gmail.com  | 1999-04-25 | 2022-08-01      |
|          3 | Sam        | Wilson    | sam.wilson@gmail.com  | 2001-05-20 | 2023-01-10      |
|          4 | Lisa       | Brown     | lisa.brown@gmail.com  | 1998-12-05 | 2018-07-15      |
|          5 | Mike       | Taylor    | mike.taylor@gmail.com | 2002-09-09 | 2020-09-01      |
+------------+------------+-----------+-----------------------+------------+-----------------+
5 rows in set (0.016 sec)

mysql> create table instructors (
    -> instructor_id int auto_increment primary key,
    -> first_name varchar(20) not null,
    -> last_name varchar(20) not null,
    -> email varchar(30) not null,
    -> department_id int not null,
    -> foreign key (department_id) references departments(department_id)
    -> );
Query OK, 0 rows affected (0.777 sec)

mysql> insert into instructors
    -> values
    ->
    -> (1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
    -> (2, 'Bob', 'Lee', 'bob.lee@univ.com', 2),
    -> (3, 'Charlie', 'Adams', 'charlie.adams@univ.com', 3),
    -> (4, 'David', 'White', 'david.white@univ.com', 4),
    -> (5, 'Eva', 'Green', 'eva.green@univ.com', 5);
Query OK, 5 rows affected (0.111 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from instructors;
+---------------+------------+-----------+------------------------+---------------+
| instructor_id | first_name | last_name | email                  | department_id |
+---------------+------------+-----------+------------------------+---------------+
|             1 | Alice      | Johnson   | alice.johnson@univ.com |             1 |
|             2 | Bob        | Lee       | bob.lee@univ.com       |             2 |
|             3 | Charlie    | Adams     | charlie.adams@univ.com |             3 |
|             4 | David      | White     | david.white@univ.com   |             4 |
|             5 | Eva        | Green     | eva.green@univ.com     |             5 |
+---------------+------------+-----------+------------------------+---------------+
5 rows in set (0.013 sec)

mysql> create table enrollments (
    -> enrollment_id int auto_increment primary key,
    -> student_id int not null,
    -> course_id int not null,
    -> enrollment_date date not null,
    -> foreign key (student_id) references students(student_id),
    -> foreign key (course_id) references courses(course_id)
    -> );
Query OK, 0 rows affected (0.768 sec)

mysql> select * from enrollments;
Empty set (0.033 sec)

mysql> insert into enrollments
    -> values
    -> (1, 1, 101, '2022-08-01'),
    -> (2, 2, 102, '2021-08-01'),
    -> (3, 3, 101, '2023-01-10'),
    -> (4, 4, 101, '2018-07-15'),
    -> (5, 5, 102, '2020-09-01');
Query OK, 5 rows affected (0.056 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from enrollments;
+---------------+------------+-----------+-----------------+
| enrollment_id | student_id | course_id | enrollment_date |
+---------------+------------+-----------+-----------------+
|             1 |          1 |       101 | 2022-08-01      |
|             2 |          2 |       102 | 2021-08-01      |
|             3 |          3 |       101 | 2023-01-10      |
|             4 |          4 |       101 | 2018-07-15      |
|             5 |          5 |       102 | 2020-09-01      |
+---------------+------------+-----------+-----------------+
5 rows in set (0.014 sec)

mysql> insert into students
    -> values
    -> (6, 'Robert', 'Miller', 'robert.miller@gmail.com', '2003-11-21', '2024-01-05');
Query OK, 1 row affected (0.072 sec)

mysql> select * from students;
+------------+------------+-----------+-------------------------+------------+-----------------+
| student_id | first_name | last_name | email                   | birth_date | enrollment_date |
+------------+------------+-----------+-------------------------+------------+-----------------+
|          1 | John       | Doe       | john.doe@gmail.com      | 2000-01-15 | 2022-08-01      |
|          2 | Jane       | Smith     | jane.smith@gmail.com    | 1999-04-25 | 2022-08-01      |
|          3 | Sam        | Wilson    | sam.wilson@gmail.com    | 2001-05-20 | 2023-01-10      |
|          4 | Lisa       | Brown     | lisa.brown@gmail.com    | 1998-12-05 | 2018-07-15      |
|          5 | Mike       | Taylor    | mike.taylor@gmail.com   | 2002-09-09 | 2020-09-01      |
|          6 | Robert     | Miller    | robert.miller@gmail.com | 2003-11-21 | 2024-01-05      |
+------------+------------+-----------+-------------------------+------------+-----------------+
6 rows in set (0.009 sec)

mysql> update students set last_name = "williams" where student_id = 6;
Query OK, 1 row affected (0.062 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> delete from students where student_id = 6;
Query OK, 1 row affected (0.062 sec)

mysql> select * from students where year(enrollment_date) > 2022;
+------------+------------+-----------+----------------------+------------+-----------------+
| student_id | first_name | last_name | email                | birth_date | enrollment_date |
+------------+------------+-----------+----------------------+------------+-----------------+
|          3 | Sam        | Wilson    | sam.wilson@gmail.com | 2001-05-20 | 2023-01-10      |
+------------+------------+-----------+----------------------+------------+-----------------+
1 row in set (0.007 sec)

mysql> select * from courses where department_id = (select department_id from departments where department_name = "mathematics")
    -> limit 5 ;
+-----------+-----------------+---------------+---------+
| course_id | course_name     | department_id | credits |
+-----------+-----------------+---------------+---------+
|       102 | Data Structures |             2 |       4 |
+-----------+-----------------+---------------+---------+
1 row in set (0.050 sec)

mysql> select course_id , count(student_id) as TotalStudents
    -> from enrollments
    -> group by course_id
    -> having count(student_id) > 1;
+-----------+---------------+
| course_id | TotalStudents |
+-----------+---------------+
|       101 |             3 |
|       102 |             2 |
+-----------+---------------+
2 rows in set (0.016 sec)

mysql> select s.*
    -> from students s
    -> join enrollments e1 on s.student_id = e1.student_id and e1.course_id = 101
    -> join enrollments e2 on s.student_id = e2.student_id and e2.course_id = 102;
+------------+------------+-----------+--------------------+------------+-----------------+
| student_id | first_name | last_name | email              | birth_date | enrollment_date |
+------------+------------+-----------+--------------------+------------+-----------------+
|          1 | John       | Doe       | john.doe@gmail.com | 2000-01-15 | 2022-08-01      |
+------------+------------+-----------+--------------------+------------+-----------------+
1 row in set (0.015 sec)

mysql> select distinct s.*
    -> from students s
    -> join enrollments e on s.student_id = e.student_id
    -> where e.course_id in (101,102);
+------------+------------+-----------+-----------------------+------------+-----------------+
| student_id | first_name | last_name | email                 | birth_date | enrollment_date |
+------------+------------+-----------+-----------------------+------------+-----------------+
|          1 | John       | Doe       | john.doe@gmail.com    | 2000-01-15 | 2022-08-01      |
|          2 | Jane       | Smith     | jane.smith@gmail.com  | 1999-04-25 | 2022-08-01      |
|          3 | Sam        | Wilson    | sam.wilson@gmail.com  | 2001-05-20 | 2023-01-10      |
|          4 | Lisa       | Brown     | lisa.brown@gmail.com  | 1998-12-05 | 2018-07-15      |
|          5 | Mike       | Taylor    | mike.taylor@gmail.com | 2002-09-09 | 2020-09-01      |
+------------+------------+-----------+-----------------------+------------+-----------------+
5 rows in set (0.044 sec)


mysql> select avg(credits) as AvgCredits from courses;
+------------+
| AvgCredits |
+------------+
|     3.8000 |
+------------+
1 row in set (0.007 sec)

mysql> alter table instructors
    -> add salary int;
Query OK, 0 rows affected (0.399 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> update instructors
    -> set salary = case instructor_id
    -> WHEN 1 THEN 90000
    -> WHEN 2 THEN 85000
    ->  WHEN 3 THEN 80000
    ->  WHEN 4 THEN 78000
    ->  WHEN 5 THEN 75000
    -> end;
Query OK, 5 rows affected (0.074 sec)
Rows matched: 5  Changed: 5  Warnings: 0

mysql> select * from instructors;
+---------------+------------+-----------+------------------------+---------------+--------+
| instructor_id | first_name | last_name | email                  | department_id | salary |
+---------------+------------+-----------+------------------------+---------------+--------+
|             1 | Alice      | Johnson   | alice.johnson@univ.com |             1 |  90000 |
|             2 | Bob        | Lee       | bob.lee@univ.com       |             2 |  85000 |
|             3 | Charlie    | Adams     | charlie.adams@univ.com |             3 |  80000 |
|             4 | David      | White     | david.white@univ.com   |             4 |  78000 |
|             5 | Eva        | Green     | eva.green@univ.com     |             5 |  75000 |
+---------------+------------+-----------+------------------------+---------------+--------+
5 rows in set (0.017 sec)

mysql> select max(salary) as MaxSalary
    -> from instructors
    -> where department_id = (select department_id from departments where department_name = "computer science");
+-----------+
| MaxSalary |
+-----------+
|     90000 |
+-----------+
1 row in set (0.028 sec)

mysql> select d.department_name , count(distinct e.student_id) as StudentCount
    -> from departments d
    -> join courses c on d.department_id = c.department_id
    -> join enrollments e on c.course_id = e.course_id
    -> group by d.department_name;
+------------------+--------------+
| department_name  | StudentCount |
+------------------+--------------+
| Computer Science |            3 |
| Mathematics      |            3 |
+------------------+--------------+
2 rows in set (0.061 sec)

mysql> select s.first_name , s.last_name , c.course_name
    -> from students s
    -> inner join enrollments e on s.student_id = e.student_id
    -> inner join courses c on e.course_id = c.course_id;
+------------+-----------+---------------------+
| first_name | last_name | course_name         |
+------------+-----------+---------------------+
| John       | Doe       | Introduction to SQL |
| John       | Doe       | Data Structures     |
| Jane       | Smith     | Data Structures     |
| Sam        | Wilson    | Introduction to SQL |
| Lisa       | Brown     | Introduction to SQL |
| Mike       | Taylor    | Data Structures     |
+------------+-----------+---------------------+
6 rows in set (0.012 sec)

mysql> select s.first_name , s.last_name , c.course_name
    -> from students s
    -> left join enrollments e on s.student_id = e.student_id
    -> left join courses c on e.course_id = c.course_id;
+------------+-----------+---------------------+
| first_name | last_name | course_name         |
+------------+-----------+---------------------+
| John       | Doe       | Introduction to SQL |
| John       | Doe       | Data Structures     |
| Jane       | Smith     | Data Structures     |
| Sam        | Wilson    | Introduction to SQL |
| Lisa       | Brown     | Introduction to SQL |
| Mike       | Taylor    | Data Structures     |
+------------+-----------+---------------------+
6 rows in set (0.016 sec)

mysql> select s.first_name , s.last_name , c.course_name
    -> from students s
    -> right join enrollments e on s.student_id = e.student_id
    -> right join courses c on e.course_id = c.course_id;
+------------+-----------+---------------------+
| first_name | last_name | course_name         |
+------------+-----------+---------------------+
| John       | Doe       | Introduction to SQL |
| Sam        | Wilson    | Introduction to SQL |
| Lisa       | Brown     | Introduction to SQL |
| Jane       | Smith     | Data Structures     |
| Mike       | Taylor    | Data Structures     |
| John       | Doe       | Data Structures     |
| NULL       | NULL      | Quantum Mechanics   |
| NULL       | NULL      | Organic Chemistry   |
| NULL       | NULL      | Genetics            |
+------------+-----------+---------------------+
9 rows in set (0.010 sec)

mysql> select student_id , year(enrollment_date) as EnrollmentYear from students;
+------------+----------------+
| student_id | EnrollmentYear |
+------------+----------------+
|          1 |           2022 |
|          2 |           2022 |
|          3 |           2023 |
|          4 |           2018 |
|          5 |           2020 |
+------------+----------------+
5 rows in set (0.009 sec)

mysql> select concat(first_name , " " , last_name) as FullName from instructors;
+---------------+
| FullName      |
+---------------+
| Alice Johnson |
| Bob Lee       |
| Charlie Adams |
| David White   |
| Eva Green     |
+---------------+
5 rows in set (0.010 sec)

mysql> select course_id, count(student_id), sum(count(student_id))
    -> over (order by course_id) as running_total
    -> from enrollments
    -> group by course_id;
+-----------+-------------------+---------------+
| course_id | count(student_id) | running_total |
+-----------+-------------------+---------------+
|       101 |                 3 |             3 |
|       102 |                 3 |             6 |
+-----------+-------------------+---------------+
2 rows in set (0.051 sec)


mysql> select student_id, first_name, last_name,
    -> case
    -> when year(curdate()) - year(enrollment_date) > 4 then "senior"
    -> else "junior"
    -> end as status from students;
+------------+------------+-----------+--------+
| student_id | first_name | last_name | status |
+------------+------------+-----------+--------+
|          1 | John       | Doe       | junior |
|          2 | Jane       | Smith     | junior |
|          3 | Sam        | Wilson    | junior |
|          4 | Lisa       | Brown     | senior |
|          5 | Mike       | Taylor    | senior |
+------------+------------+-----------+--------+
5 rows in set (0.032 sec)

