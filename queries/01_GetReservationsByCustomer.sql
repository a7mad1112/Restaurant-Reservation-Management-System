-- List of Reservations: Retrieve all reservations for a specific customers.
-- change the ID in the where clause to specify which customer are you looking for
SELECT r.ReservationID,
    c.FirstName + ' ' + c.LastName AS CustomerName,
    rest.Name AS RestaurantName,
    r.ReservationDate,
    r.PartySize
FROM Reservations r
    JOIN Customers c ON r.CustomerID = c.CustomerID
    JOIN Restaurants rest ON r.RestaurantID = rest.RestaurantID
WHERE c.CustomerID = 1
ORDER BY r.ReservationDate DESC;