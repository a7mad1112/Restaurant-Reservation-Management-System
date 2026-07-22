-- Retrieve Reservations Report with Views: 
-- Use a view to list all reservations information including 
-- restaurants and customers information.
CREATE VIEW vw_ReservationsReport AS
SELECT R.ReservationID,
    R.ReservationDate,
    R.PartySize,
    R.TableID,
    C.CustomerID,
    CONCAT(C.FirstName, ' ', C.LastName) AS CustomerFullName,
    C.Email AS CustomerEmail,
    C.PhoneNumber AS CustomerPhoneNumber,
    REST.RestaurantID,
    REST.Name AS RestaurantName,
    REST.Address AS RestaurantAddress,
    REST.PhoneNumber AS RestaurantPhoneNumber,
    REST.OpeningHours
FROM Reservations AS R
    JOIN Customers AS C ON R.CustomerID = C.CustomerID
    JOIN Restaurants AS REST ON R.RestaurantID = REST.RestaurantID;
SELECT *
FROM vw_ReservationsReport;