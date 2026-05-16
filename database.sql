CREATE DATABASE IF NOT EXISTS edutrack_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE edutrack_db;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS students;

CREATE TABLE departments (
  dept_id INT NOT NULL AUTO_INCREMENT,
  dept_name VARCHAR(120) NOT NULL,
  dept_code VARCHAR(10) NOT NULL UNIQUE,
  hod_name VARCHAR(80),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (dept_id)
) ENGINE=InnoDB;

CREATE TABLE students (
  id INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  department VARCHAR(120) NOT NULL,
  phone VARCHAR(15) NOT NULL,
  dept_id INT,
  enrolled_year YEAR DEFAULT (YEAR(CURDATE())),
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  CONSTRAINT fk_student_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE courses (
  course_id INT NOT NULL AUTO_INCREMENT,
  course_name VARCHAR(120) NOT NULL,
  course_code VARCHAR(15) NOT NULL UNIQUE,
  credits TINYINT NOT NULL DEFAULT 3,
  dept_id INT,
  PRIMARY KEY (course_id),
  CONSTRAINT fk_course_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE enrollments (
  enroll_id INT NOT NULL AUTO_INCREMENT,
  student_id INT NOT NULL,
  course_id INT NOT NULL,
  grade VARCHAR(2) DEFAULT NULL,
  enrolled_on DATE NOT NULL DEFAULT (CURDATE()),
  PRIMARY KEY (enroll_id),
  UNIQUE KEY uq_student_course (student_id, course_id),
  CONSTRAINT fk_enroll_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
  CONSTRAINT fk_enroll_course FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE INDEX idx_student_name ON students(name);
CREATE INDEX idx_student_dept ON students(department);
CREATE INDEX idx_student_phone ON students(phone);
CREATE INDEX idx_student_active ON students(is_active);
CREATE INDEX idx_enrollment_student ON enrollments(student_id);
CREATE INDEX idx_enrollment_course ON enrollments(course_id);

INSERT INTO departments (dept_name, dept_code, hod_name) VALUES
  ('Computer Science & Engineering','CSE','Dr. Ramesh Subramaniam'),
  ('Electronics & Communication','ECE','Dr. Kavitha Menon'),
  ('Mechanical Engineering','ME','Dr. Suresh Pillai'),
  ('Civil Engineering','CE','Dr. Lakshmi Narayanan'),
  ('Information Technology','IT','Dr. Pradeep Rajan'),
  ('Electrical Engineering','EE','Dr. Anitha Krishnan'),
  ('Biotechnology','BT','Dr. Meena Swaminathan'),
  ('Business Administration','MBA','Dr. Vijay Kumar');

INSERT INTO students (name, email, department, phone, dept_id, enrolled_year) VALUES
  ('Arjun Krishnamurthy','arjun.k@college.edu','Computer Science & Engineering','9876543210',1,2022),
  ('Priya Venkataraman','priya.v@college.edu','Electronics & Communication','8765432109',2,2022),
  ('Karthik Ramanathan','karthik.r@college.edu','Information Technology','7654321098',5,2021),
  ('Divya Sundaram','divya.s@college.edu','Biotechnology','6543210987',7,2023),
  ('Rohit Balakrishnan','rohit.b@college.edu','Mechanical Engineering','9988776655',3,2021),
  ('Ananya Nair','ananya.n@college.edu','Civil Engineering','8877665544',4,2022),
  ('Suresh Prabhakar','suresh.p@college.edu','Electrical Engineering','7766554433',6,2020),
  ('Meenakshi Iyer','meena.i@college.edu','Business Administration','9900112233',8,2023),
  ('Vijay Anandan','vijay.a@college.edu','Computer Science & Engineering','9123456789',1,2020),
  ('Lakshmi Rajan','lakshmi.r@college.edu','Information Technology','8234567890',5,2022);

INSERT INTO courses (course_name, course_code, credits, dept_id) VALUES
  ('Data Structures & Algorithms','CSE301',4,1),
  ('Database Management Systems','CSE302',4,1),
  ('Digital Signal Processing','ECE301',3,2),
  ('VLSI Design','ECE302',3,2),
  ('Thermodynamics','ME301',3,3),
  ('Structural Analysis','CE301',4,4),
  ('Web Technologies','IT301',3,5),
  ('Power Systems','EE301',4,6);

INSERT INTO enrollments (student_id, course_id, grade, enrolled_on) VALUES
  (1,1,'A','2022-08-01'),
  (1,2,'A+','2022-08-01'),
  (1,7,'B+','2022-08-01'),
  (2,3,'A','2022-08-01'),
  (2,4,'B','2022-08-01'),
  (3,7,'A+','2021-08-01'),
  (3,2,'A','2021-08-01'),
  (5,5,'B+','2021-08-01'),
  (6,6,'A','2022-08-01'),
  (7,8,'A+','2020-08-01'),
  (9,1,'B','2020-08-01'),
  (9,2,'A','2020-08-01'),
  (10,7,'A+','2022-08-01');

SELECT id, name, email, department, phone, enrolled_year FROM students WHERE is_active = 1 ORDER BY name ASC;

SELECT * FROM students WHERE name LIKE '%Arjun%' AND is_active = 1;

SELECT id, name, email, phone FROM students WHERE department = 'Computer Science & Engineering' AND is_active = 1;

SELECT department, COUNT(*) AS total_students FROM students WHERE is_active = 1 GROUP BY department ORDER BY total_students DESC;

SELECT name, email, enrolled_year FROM students WHERE enrolled_year = 2022 ORDER BY name;

UPDATE students SET phone = '9000001234' WHERE id = 1 AND is_active = 1;

UPDATE students SET department = 'Information Technology', dept_id = 5 WHERE email = 'arjun.k@college.edu';

UPDATE enrollments SET grade = 'O' WHERE student_id = 1 AND course_id = 1;

UPDATE students SET is_active = 0 WHERE id = 10;

DELETE FROM students WHERE id = 10;

DELETE FROM enrollments WHERE student_id = 10;

SELECT s.id, s.name AS student_name, s.email, s.phone, d.dept_name, d.dept_code, d.hod_name FROM students s INNER JOIN departments d ON s.dept_id = d.dept_id WHERE s.is_active = 1 ORDER BY s.name;

SELECT s.name AS student_name, s.email, c.course_name, c.course_code, c.credits, e.grade, e.enrolled_on FROM students s INNER JOIN enrollments e ON s.id = e.student_id INNER JOIN courses c ON e.course_id = c.course_id WHERE s.is_active = 1 ORDER BY s.name, c.course_code;

SELECT s.id, s.name, s.email, s.department, COALESCE(COUNT(e.enroll_id), 0) AS courses_enrolled FROM students s LEFT JOIN enrollments e ON s.id = e.student_id WHERE s.is_active = 1 GROUP BY s.id, s.name, s.email, s.department ORDER BY courses_enrolled DESC;

SELECT s.name AS student, d.dept_name AS department, c.course_name AS course, e.grade, c.credits FROM enrollments e JOIN students s ON e.student_id = s.id JOIN courses c ON e.course_id = c.course_id JOIN departments d ON s.dept_id = d.dept_id WHERE s.is_active = 1 ORDER BY s.name, c.course_code;

SELECT s.name, AVG(CASE e.grade WHEN 'O' THEN 10 WHEN 'A+' THEN 9 WHEN 'A' THEN 8 WHEN 'B+' THEN 7 WHEN 'B' THEN 6 WHEN 'C' THEN 5 ELSE 0 END) AS avg_gpa FROM students s JOIN enrollments e ON s.id = e.student_id WHERE s.is_active = 1 GROUP BY s.id, s.name ORDER BY avg_gpa DESC;

CREATE OR REPLACE VIEW vw_students_active AS SELECT s.id, s.name, s.email, s.phone, d.dept_name AS department, d.dept_code, s.enrolled_year, s.created_at FROM students s LEFT JOIN departments d ON s.dept_id = d.dept_id WHERE s.is_active = 1;

CREATE OR REPLACE VIEW vw_enrollment_report AS SELECT s.name AS student_name, s.email, d.dept_name, c.course_name, c.course_code, c.credits, e.grade, e.enrolled_on FROM enrollments e JOIN students s ON e.student_id = s.id JOIN courses c ON e.course_id = c.course_id LEFT JOIN departments d ON s.dept_id = d.dept_id WHERE s.is_active = 1;
