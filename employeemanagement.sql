-- ============================================
-- Project: Employee Management System
-- Description: Demonstrates database creation, relationships,
--              and complex SQL operations for HR data management.
-- ============================================

-- 1. Create the database
CREATE DATABASE EmployeeDB;
USE EmployeeDB;

-- 2. Create the Department table
CREATE TABLE Department (
    DeptID INT PRIMARY KEY AUTO_INCREMENT,
    DeptName VARCHAR(50) NOT NULL,
    Location VARCHAR(50)
);

-- 3. Create the Employee table
CREATE TABLE Employee (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    EmpName VARCHAR(100) NOT NULL,
    Gender CHAR(1),
    Salary DECIMAL(10,2),
    JoinDate DATE,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 4. Create the Project table
CREATE TABLE Project (
    ProjectID INT PRIMARY KEY AUTO_INCREMENT,
    ProjectName VARCHAR(100),
    StartDate DATE,
    EndDate DATE,
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 5. Create the EmployeeProject mapping table (Many-to-Many)
CREATE TABLE EmployeeProject (
    EmpID INT,
    ProjectID INT,
    Role VARCHAR(50),
    PRIMARY KEY (EmpID, ProjectID),
    FOREIGN KEY (EmpID) REFERENCES Employee(EmpID),
    FOREIGN KEY (ProjectID) REFERENCES Project(ProjectID)
);

-- 6. Insert sample data
INSERT INTO Department (DeptName, Location) VALUES
('HR', 'Mumbai'),
('Finance', 'Bangalore'),
('Engineering', 'Hyderabad');

INSERT INTO Employee (EmpName, Gender, Salary, JoinDate, DeptID) VALUES
('Priya Sharma', 'F', 60000, '2022-05-12', 1),
('Arjun Mehta', 'M', 85000, '2021-02-20', 3),
('Riya Patel', 'F', 75000, '2020-11-10', 3),
('Rahul Nair', 'M', 50000, '2023-03-15', 2);

INSERT INTO Project (ProjectName, StartDate, EndDate, DeptID) VALUES
('AI Payroll System', '2023-01-10', '2023-09-30', 3),
('Recruitment Portal', '2022-09-15', '2023-04-20', 1),
('Finance Tracker', '2023-02-01', '2023-08-31', 2);

INSERT INTO EmployeeProject (EmpID, ProjectID, Role) VALUES
(1, 2, 'HR Analyst'),
(2, 1, 'Backend Developer'),
(3, 1, 'AI Engineer'),
(4, 3, 'Financial Associate');

-- 7. Example queries

-- a) Fetch all employees with their department names
SELECT e.EmpName, e.Gender, e.Salary, d.DeptName
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID;

-- b) Show employees working on projects with their roles
SELECT e.EmpName, p.ProjectName, ep.Role
FROM Employee e
JOIN EmployeeProject ep ON e.EmpID = ep.EmpID
JOIN Project p ON ep.ProjectID = p.ProjectID;

-- c) Calculate average salary by department
SELECT d.DeptName, ROUND(AVG(e.Salary), 2) AS AvgSalary
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
GROUP BY d.DeptName;

-- d) List employees who joined before 2022
SELECT EmpName, JoinDate FROM Employee
WHERE JoinDate < '2022-01-01';

-- e) Count total employees per department
SELECT d.DeptName, COUNT(e.EmpID) AS TotalEmployees
FROM Department d
LEFT JOIN Employee e ON d.DeptID = e.DeptID
GROUP BY d.DeptName;

-- Project Completed
