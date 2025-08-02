use Collegedb
-- Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    email VARCHAR(50),
    major VARCHAR(50),
    enrollment_year INT
);

-- Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    credit_hours INT,
    department VARCHAR(50)
);

-- Create StudentCourses table for enrollment
CREATE TABLE StudentCourses (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
-- Insert sample data
INSERT INTO Students VALUES 
(1, 'John Doe', 'john@example.com', 'Computer Science', 2020),
(2, 'Jane Smith', 'jane@example.com', 'Mathematics', 2021),
(3, 'Mike Johnson', 'mike@example.com', 'Physics', 2020);

INSERT INTO Courses VALUES
(101, 'Database Systems', 3, 'CS'),
(102, 'Calculus II', 4, 'MATH'),
(103, 'Quantum Physics', 4, 'PHYSICS');

INSERT INTO StudentCourses VALUES
(1, 1, 101, 'Fall 2023', 'A'),
(2, 1, 102, 'Spring 2024', 'B'),
(3, 2, 102, 'Fall 2023', 'A'),
(4, 3, 103, 'Spring 2024', 'B+');
SELECT *FROM Students,Courses, StudentCourses;

Create View CS_Students AS
SELECT student_id, student_name,email
FROM Students
Where major='Computer Science';

Select * FROM CS_Students;
--complex view (from multiple table with joins)
Create VIEW dbo.StudentEnrollments AS
SELECT s.student_name,c.course_name,sc.semester, sc.grade
FROM dbo.Students s
Inner JOIN dbo.StudentCourses sc on s.student_id =sc.student_id
Inner JOIN dbo.Courses c on sc.course_id=c.course_id;
Select * FROM dbo.StudentEnrollments;
--join and inner join they are exactly same so inner is used for clarity
--query and modifie view
Select top 100 * FROM dbo.CS_Students;
Select top 3 * FROM dbo.StudentEnrollments;
Select * from dbo.StudentEnrollments where grade='A';
--updating data through a view
BEGIN Transaction;
UPDATE dbo.CS_Students
SET email='john_doe_university.edu'
Where student_id=1;
 
 --verifying the update opration
 SELECT * from dbo.CS_Students Where student_id=1;
 ROLLBACK TRANSACTION --undoing the changed
 --IRCTC servers, instead of doing every small changes in mymain system, we hae views that works as database
 --where we can make local changes and later on whne they are permamnent they are updated i hte main db
 --limitatiton with views: (V.IMP)


 --attempting to update a complex view using error handling and this (will fail) how lets see
 BEGIN TRY
  BEGIN TRANSACTION;
  UPDATE dbo.StudentEnrollments
  SET Grade='A+'
  WHERE student_name='John Doe' AND course_name='Database Systems';
  COMMIT TRANSACTION;
  END TRY

  BEGIN CATCH
  ROLLBACK TRANSACTION;
  PRINT 'Error occured'+ERROR_MESSAGE();
  END CATCH;
  --altering a view (MSSql uses create or alter in newer version)
  --for older version , we need to drop and create
  IF EXISTS (SELECT *FROM sys.views WHERE name='CS_Students' AND schema_ID=SCHEMA_ID('dbo'))--sys.views is used to read view from system
  DROP VIEW dbo.CS_Students;
  --simple view
  CREATE VIEW dbo.CS_Students_NEW AS
  SELECT student_id , student_name,email,enrollment_year 
  FROM dbo.Students
  Where major='computer Science';
  Select * FROM dbo.CS_Students_NEW;
  --view metadaya in ms sql
  --get view deinition
  SELECT OBJECT_DEFINITION(OBJECT_ID('dbo.CS_Studetns_NEW')) AS ViewDefinition;
  --list all view in  database
  SELECT name AS ViewName, create_Date, modify_date
  FROM sys.views
  WHERE is_ms_shipped=0
  ORDER BY name;
