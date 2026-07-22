-- List of Orders and Menu Items: Lists the orders placed on a specific given 
-- reservation along with the associated menu items.
-- change 'WHERE o.ReservationID = 2' with other id to search by different reservation 
SELECT 
    o.OrderID,
    o.OrderDate,
    o.TotalAmount AS OrderTotal,
    oi.Quantity,
    (oi.Quantity * mi.Price) AS SubTotal,
    mi.Price AS ItemPrice,
    mi.Name AS MenuItemName
FROM Orders o
JOIN OrderItems oi ON o.OrderID = oi.OrderID
JOIN MenuItems mi ON oi.ItemID = mi.ItemID
WHERE o.ReservationID = 2
ORDER BY o.OrderID, mi.Name;
