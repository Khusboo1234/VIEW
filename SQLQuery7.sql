
create TABLE Worker(
WorkerId int primary key,
WorkerName varchar(50)
);
--lets create employ table
create TABLE Employ(
EmpID int primary key,
EmpName varchar(50),
Salary decimal(10,2),
DeptID INT,
DeptName varchar(50)

);
-- inserting values in worker table
INSERT INTO Worker VALUES(1,'cook'),(2,'serve'),(3,'pack'),(4,'cashier');
INSERT INTO Worker VALUES(5,'baker');
Select * FROM Worker;
Drop table Worker;
