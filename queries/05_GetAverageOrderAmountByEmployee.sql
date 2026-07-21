-- Calculate Average Order Amount: 
-- Calculate the average order amount made through a specific employee.
SELECT e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName,
    AVG(o.TotalAmount) AS AverageOrderAmount
FROM Employees e
    JOIN Orders o ON e.EmployeeID = o.EmployeeID
WHERE e.EmployeeID = 1
GROUP BY e.EmployeeID,
    e.FirstName,
    e.LastName;