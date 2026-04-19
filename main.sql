-- Puzzle 1

CREATE TABLE #EmployeeTransfers (
    EmployeeID INT,
    Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

INSERT INTO #EmployeeTransfers (EmployeeID, Name, Department, Salary)
SELECT 
    EmployeeID,
    Name,
    CASE 
        WHEN Department = 'HR' THEN 'IT'
        WHEN Department = 'IT' THEN 'Sales'
        WHEN Department = 'Sales' THEN 'HR'
    END,
    Salary
FROM Employees;

SELECT * FROM #EmployeeTransfers;


-- Puzzle 2

DECLARE @MissingOrders TABLE (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100),
    Quantity INT
);

INSERT INTO @MissingOrders
SELECT *
FROM Orders_DB1 o1
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders_DB2 o2
    WHERE o1.OrderID = o2.OrderID
);

SELECT * FROM @MissingOrders;


-- Puzzle 3

CREATE VIEW vw_MonthlyWorkSummary AS
SELECT 
    EmployeeID,
    EmployeeName,
    Department,
    SUM(HoursWorked) AS TotalHoursWorked,
    SUM(SUM(HoursWorked)) OVER (PARTITION BY Department) AS TotalHoursDepartment,
    AVG(HoursWorked) OVER (PARTITION BY Department) AS AvgHoursDepartment
FROM WorkLog
GROUP BY EmployeeID, EmployeeName, Department;

SELECT * FROM vw_MonthlyWorkSummary;
