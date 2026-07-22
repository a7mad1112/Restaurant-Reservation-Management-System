USE RestaurantReservationDB;
GO
    /*
     For Query 1:
     Orders and menu items by reservation
     
     For Query 2:
     Reservations with two or more orders
     */
    CREATE NONCLUSTERED INDEX IX_Orders_ReservationID ON dbo.Orders (ReservationID) INCLUDE (OrderDate, TotalAmount);
GO
    /*
     For Query 1 and Query 4:
     Finding the order items belonging to each order
     */
    CREATE NONCLUSTERED INDEX IX_OrderItems_OrderID ON dbo.OrderItems (OrderID) INCLUDE (ItemID, Quantity);
GO
    /*
     For Query 3:
     Ranking restaurants according to reservation frequency
     */
    CREATE NONCLUSTERED INDEX IX_Reservations_RestaurantID ON dbo.Reservations (RestaurantID);
GO
    /*
     For Query 4:
     Filtering orders by a particular month or date range
     */
    CREATE NONCLUSTERED INDEX IX_Orders_OrderDate ON dbo.Orders (OrderDate) INCLUDE (ReservationID, TotalAmount);
GO
    /*
     For Query 4:
     Finding menu items belonging to each restaurant
     */
    CREATE NONCLUSTERED INDEX IX_MenuItems_RestaurantID ON dbo.MenuItems (RestaurantID) INCLUDE (Name, Price);
GO
    /*
     For Query 5:
     Retrieving reservations within a date range
     */
    CREATE NONCLUSTERED INDEX IX_Reservations_ReservationDate ON dbo.Reservations (ReservationDate) INCLUDE (
        RestaurantID,
        TableID,
        PartySize
    );
GO