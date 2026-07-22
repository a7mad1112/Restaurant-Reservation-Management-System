USE RestaurantReservationDB;
GO

/* Query 1: Orders and menu items by reservation */
SELECT
    O.OrderID,
    O.OrderDate,
    O.TotalAmount AS OrderTotal,
    OI.Quantity,
    OI.Quantity * MI.Price AS SubTotal,
    MI.Price AS ItemPrice,
    MI.Name AS MenuItemName
FROM Orders AS O
INNER JOIN OrderItems AS OI
    ON O.OrderID = OI.OrderID
INNER JOIN MenuItems AS MI
    ON OI.ItemID = MI.ItemID
WHERE O.ReservationID = 2
ORDER BY
    O.OrderID,
    MI.Name;
GO


/* Query 2: Reservations with two or more orders */
;WITH ReservationOrderCounts AS (
    SELECT
        R.ReservationID,
        R.ReservationDate,
        R.PartySize,
        COUNT(O.OrderID) AS OrderCount
    FROM Reservations AS R
    INNER JOIN Orders AS O
        ON R.ReservationID = O.ReservationID
    GROUP BY
        R.ReservationID,
        R.ReservationDate,
        R.PartySize
)
SELECT *
FROM ReservationOrderCounts
WHERE OrderCount >= 2
ORDER BY OrderCount DESC;
GO


/* Query 3: Restaurant popularity ranking */
SELECT
    R.RestaurantID,
    R.Name AS RestaurantName,
    COUNT(Res.ReservationID) AS ReservationCount,
    DENSE_RANK() OVER (
        ORDER BY COUNT(Res.ReservationID) DESC
    ) AS PopularityRank
FROM Restaurants AS R
LEFT JOIN Reservations AS Res
    ON R.RestaurantID = Res.RestaurantID
GROUP BY
    R.RestaurantID,
    R.Name
ORDER BY
    PopularityRank,
    RestaurantName;
GO


/* Query 4: Popular menu item for each restaurant by month */
DECLARE @Year INT = 2026;
DECLARE @Month INT = 7;

DECLARE @StartDate DATE = DATEFROMPARTS(@Year, @Month, 1);
DECLARE @EndDate DATE = DATEADD(MONTH, 1, @StartDate);

;WITH MenuItemSales AS (
    SELECT
        R.RestaurantID,
        R.Name AS RestaurantName,
        MI.ItemID,
        MI.Name AS MenuItemName,
        SUM(OI.Quantity) AS TotalQuantityOrdered,
        COUNT(DISTINCT O.OrderID) AS NumberOfOrders
    FROM Restaurants AS R
    INNER JOIN MenuItems AS MI
        ON R.RestaurantID = MI.RestaurantID
    INNER JOIN OrderItems AS OI
        ON MI.ItemID = OI.ItemID
    INNER JOIN Orders AS O
        ON OI.OrderID = O.OrderID
    WHERE O.OrderDate >= @StartDate
      AND O.OrderDate < @EndDate
    GROUP BY
        R.RestaurantID,
        R.Name,
        MI.ItemID,
        MI.Name
),
RankedMenuItems AS (
    SELECT
        RestaurantID,
        RestaurantName,
        ItemID,
        MenuItemName,
        TotalQuantityOrdered,
        NumberOfOrders,
        DENSE_RANK() OVER (
            PARTITION BY RestaurantID
            ORDER BY TotalQuantityOrdered DESC
        ) AS PopularityRank
    FROM MenuItemSales
)
SELECT
    RestaurantID,
    RestaurantName,
    ItemID,
    MenuItemName,
    TotalQuantityOrdered,
    NumberOfOrders
FROM RankedMenuItems
WHERE PopularityRank = 1
ORDER BY
    RestaurantName,
    MenuItemName;
GO


/* Query 5: Reserved tables report */
EXEC dbo.sp_ResrvedTablesReport
    @StartDate = '2026-01-01',
    @EndDate = '2026-12-31';
GO