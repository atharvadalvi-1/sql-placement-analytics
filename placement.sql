CREATE TABLE students (id INTEGER PRIMARY KEY, name TEXT, cgpa REAL);
CREATE TABLE companies (id INTEGER PRIMARY KEY, name TEXT, min_cgpa REAL);
CREATE TABLE offers (student_id INTEGER REFERENCES students(id), company_id INTEGER REFERENCES companies(id), lpa REAL);
CREATE INDEX idx_offers_student ON offers(student_id);
INSERT INTO students VALUES (1,'Asha',8.4),(2,'Ravi',7.1),(3,'Meena',6.4);
INSERT INTO companies VALUES (1,'Alpha',6.0),(2,'Beta',7.5);
INSERT INTO offers VALUES (1,1,4.0),(1,2,6.5),(2,1,4.0);
-- Eligible students per company (JOIN, GROUP BY)
SELECT c.name, COUNT(s.id) AS eligible FROM companies c LEFT JOIN students s ON s.cgpa >= c.min_cgpa GROUP BY c.id;
-- Unplaced students (subquery)
SELECT name FROM students WHERE id NOT IN (SELECT student_id FROM offers);
-- Best offer per student (window function)
SELECT name, lpa FROM (SELECT s.name, o.lpa, RANK() OVER (PARTITION BY s.id ORDER BY o.lpa DESC) AS r
FROM students s JOIN offers o ON o.student_id = s.id) t WHERE r = 1;
