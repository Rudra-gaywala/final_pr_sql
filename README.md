# University Database Management System (MySQL)

This project implements a **University Database** in MySQL to manage data for students, instructors, courses, departments, and enrollments.  
It includes the creation of tables, insertion of sample data, and execution of various SQL queries to demonstrate different concepts.

---

## 📂 Database Structure

### 1. **Departments**
Stores the list of academic departments.

| Column           | Type         | Description               |
|------------------|-------------|---------------------------|
| department_id    | INT (PK)    | Unique ID for department  |
| department_name  | VARCHAR(20) | Name of the department    |

---

### 2. **Courses**
Stores course details.

| Column         | Type         | Description                     |
|----------------|-------------|---------------------------------|
| course_id      | INT (PK)    | Unique ID for each course       |
| course_name    | VARCHAR(20) | Name of the course              |
| department_id  | INT (FK)    | Linked to `departments` table   |
| credits        | INT         | Number of credits               |

---

### 3. **Students**
Stores student personal and enrollment details.

| Column          | Type         | Description                        |
|-----------------|-------------|------------------------------------|
| student_id      | INT (PK)    | Unique ID for each student         |
| first_name      | VARCHAR(20) | First name                         |
| last_name       | VARCHAR(20) | Last name                          |
| email           | VARCHAR(30) | Email address                      |
| birth_date      | DATE        | Date of birth                      |
| enrollment_date | DATE        | Date when the student enrolled     |

---

### 4. **Instructors**
Stores instructor details.

| Column         | Type         | Description                         |
|----------------|-------------|-------------------------------------|
| instructor_id  | INT (PK)    | Unique ID for each instructor       |
| first_name     | VARCHAR(20) | First name                          |
| last_name      | VARCHAR(20) | Last name                           |
| email          | VARCHAR(30) | Email address                       |
| department_id  | INT (FK)    | Linked to `departments` table       |
| salary         | INT         | Annual salary in USD               |

---

### 5. **Enrollments**
Stores the relationship between students and courses.

| Column         | Type         | Description                          |
|----------------|-------------|--------------------------------------|
| enrollment_id  | INT (PK)    | Unique ID for each enrollment        |
| student_id     | INT (FK)    | Linked to `students` table           |
| course_id      | INT (FK)    | Linked to `courses` table            |
| enrollment_date| DATE        | Date of enrollment                   |

---

## 📊 Sample Data
The database includes sample entries for:
- **5 Departments**
- **5 Courses**
- **5 Students**
- **5 Instructors**
- **5 Enrollments**

---

## 🛠 SQL Operations Demonstrated

### **Basic Queries**
- Retrieve all records from a table.
- Insert new records.
- Update and delete records.

### **Filtering**
```sql
SELECT * FROM students WHERE YEAR(enrollment_date) > 2022;
