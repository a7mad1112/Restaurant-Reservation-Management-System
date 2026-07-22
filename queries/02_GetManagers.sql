-- List of Managers: Retrieve all employees holding Manager position. 
SELECT e.EmployeeId,
    e.FirstName + ' ' + e.LastName as ManagerName,
    r.name as RestaurantName
from Employees e
    join Restaurants r on e.RestaurantID = r.RestaurantID
WHERE e.Position = 'Manager'
ORDER BY ManagerName