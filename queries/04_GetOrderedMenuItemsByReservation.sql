-- List of Ordered Menu Items: Lists the menu items ordered by a specific reservation.
SELECT mi.Name AS MenuItemName,
    mi.Description,
    mi.Price AS ItemPrice,
    SUM(oi.Quantity) AS QuantityOrdered,
    SUM(oi.Quantity * mi.Price) AS TotalCost
FROM Orders o
    JOIN OrderItems oi ON o.OrderID = oi.OrderID
    JOIN MenuItems mi ON oi.ItemID = mi.ItemID
WHERE o.ReservationID = 1
GROUP BY mi.ItemID,
    mi.Name,
    mi.Description,
    mi.Price
ORDER BY QuantityOrdered DESC;