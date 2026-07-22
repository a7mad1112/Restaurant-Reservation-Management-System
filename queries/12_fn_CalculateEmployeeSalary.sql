-- 12. **Database Function - Calculate Employees Salary**:
--     - **Function Name**: **`fn_CalculateEmployeeSalary`**
--     - **Purpose**: Compute the salary for a given employee.
--     - **Parameter**: `EmployeeId`
--     - **Implementation**: Salary is defined as: # number of orders made by specific employee * employee rank.
--         - Employee’s rank based on position: Position = `VIPOrdersWaiter` = 5, `StandardWaiter` = 4, `AssistantWaiter`  = 3.
CREATE
OR ALTER FUNCTION dbo.fn_CalculateEmployeeSalary (@EmployeeId INT) RETURNS DECIMAL(18, 2) AS BEGIN
DECLARE @EmployeeRank INT;
DECLARE @OrderCount INT;
DECLARE @Salary DECIMAL(18, 2);
SELECT @EmployeeRank = CASE
        Position
        WHEN 'VIPOrdersWaiter' THEN 5
        WHEN 'StandardWaiter' THEN 4
        WHEN 'AssistantWaiter' THEN 3
        ELSE 0
    END
FROM Employees
WHERE EmployeeID = @EmployeeId;
-- Return 0 when the employee does not exist.
IF @EmployeeRank IS NULL RETURN 0;
SELECT @OrderCount = COUNT(OrderID)
FROM Orders
WHERE EmployeeID = @EmployeeId;
SET @Salary = @OrderCount * @EmployeeRank;
RETURN @Salary;
END;
GO
SELECT dbo.fn_CalculateEmployeeSalary(71) AS EmployeeSalary;