CREATE TABLE Employee (
    EmpID        SERIAL PRIMARY KEY,
    EmpName      VARCHAR(100),
    Department   VARCHAR(50),
    Salary       INT
);
INSERT INTO Employee (EmpName, Department, Salary) VALUES
('John Doe', 'HR', 45000),
('Alice Miller', 'Finance', 60000),
('Robert King', 'IT', 75000);

CREATE OR REPLACE VIEW Employee_View AS
SELECT EmpID, EmpName, Department
FROM Employee;

CREATE ROLE Analyst LOGIN PASSWORD 'password123';

GRANT SELECT ON Employee_View TO Analyst;

SET ROLE Analyst;
SELECT * FROM Employee_View;

--G3_23BCS11393_Raj_Session1