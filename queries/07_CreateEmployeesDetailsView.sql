-- Retrieve Employees details with Views: 
-- Use a view to list all employees information including
-- their restaurants details
CREATE VIEW vw_EmployeesDetails AS
SELECT E.EmployeeID,
    CONCAT(E.FirstName, ' ', E.LastName) AS EmployeeFullName,
    E.Position,
    R.RestaurantID,
    R.Name AS RestaurantName,
    R.Address AS RestaurantAddress,
    R.PhoneNumber AS RestaurantPhoneNumber,
    R.OpeningHours
FROM Employees AS E
    JOIN Restaurants AS R ON E.RestaurantID = R.RestaurantID;
SELECT *
FROM vw_EmployeesDetails;