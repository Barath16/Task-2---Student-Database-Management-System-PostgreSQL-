CREATE DATABASE student_database;

-- Create table student_table
CREATE TABLE student_table (
    student_id     INTEGER PRIMARY KEY,
    stu_name       TEXT,
    department     TEXT,
    email_id       TEXT,
    phone_no       NUMERIC,
    address        TEXT,
    date_of_birth  DATE,
    gender         TEXT,
    major          TEXT,
    gpa            NUMERIC,
    grade          TEXT CHECK (grade IN ('A','B','C','D','E','F'))
);


-- 2. INSERT SAMPLE DATA
INSERT INTO student_table VALUES
(1, 'Aarav Sharma', 'Computer Science', 'aarav@example.com', 9876543210, 'Delhi', '2003-05-14', 'Male', 'AI', 8.2, 'A'),
(2, 'Riya Mehta', 'Electronics', 'riya@example.com', 9876501234, 'Mumbai', '2004-02-21', 'Female', 'Embedded', 7.5, 'B'),
(3, 'Vikram Singh', 'Mechanical', 'vikram@example.com', 9988776655, 'Chennai', '2002-11-02', 'Male', 'Thermodynamics', 4.9, 'C'),
(4, 'Neha Gupta', 'Computer Science', 'neha@example.com', 8877665544, 'Pune', '2003-08-09', 'Female', 'Software', 9.1, 'A'),
(5, 'Karan Patel', 'Civil', 'karan@example.com', 9988001122, 'Ahmedabad', '2001-01-15', 'Male', 'Structural', 5.6, 'B'),
(6, 'Simran Kaur', 'IT', 'simran@example.com', 9845124587, 'Chandigarh', '2003-12-11', 'Female', 'Networks', 6.3, 'C'),
(7, 'Aditya Roy', 'Computer Science', 'aditya@example.com', 9012345678, 'Kolkata', '2004-03-18', 'Male', 'Cybersecurity', 9.4, 'A'),
(8, 'Priya Nair', 'Electronics', 'priya@example.com', 9123456701, 'Kochi', '2002-07-22', 'Female', 'VLSI', 4.4, 'D'),
(9, 'Rahul Verma', 'Mechanical', 'rahul@example.com', 9543217890, 'Jaipur', '2001-09-10', 'Male', 'Design', 3.8, 'E'),
(10, 'Ishita Das', 'IT', 'ishita@example.com', 9090909090, 'Bhubaneswar', '2003-10-05', 'Female', 'Cloud', 7.9, 'B');


-- 3. RETRIEVE ALL STUDENTS SORTED BY GRADE DESCENDING
SELECT * FROM student_table
ORDER BY grade DESC;


-- 4. QUERY FOR MALE STUDENTS
SELECT * FROM student_table
WHERE gender = 'Male';


-- 5. STUDENTS WITH GPA < 5.0
SELECT * FROM student_table
WHERE gpa < 5.0;



-- 6. UPDATE EMAIL AND GRADE OF A SPECIFIC STUDENT (Example: ID = 3)
UPDATE student_table
SET email_id = 'vikram_new@example.com',
    grade = 'B'
WHERE student_id = 3;



-- 7. STUDENTS WITH GRADE 'B' – NAME AND AGE
SELECT stu_name,
       EXTRACT(YEAR FROM AGE(date_of_birth)) AS age
FROM student_table
WHERE grade = 'B';



-- 8. GROUP BY DEPARTMENT AND GENDER – AVERAGE GPA
SELECT department, gender, AVG(gpa) AS average_gpa
FROM student_table
GROUP BY department, gender
ORDER BY department, gender;



-- 9. RENAME TABLE student_table TO student_info
ALTER TABLE student_table
RENAME TO student_info;



-- 10. STUDENT WITH HIGHEST GPA
SELECT stu_name
FROM student_info
ORDER BY gpa DESC
LIMIT 1;

