-- Popular Menu Item Analysis using Joins and Window Functions: 
-- Identify the most popular menu item for each restaurant
-- for a given month.

DECLARE @Year INT = 2026;
DECLARE @Month INT = 7;

DECLARE @StartDate DATE = DATEFROMPARTS(@Year, @Month, 1);
DECLARE @EndDate DATE = DATEADD(MONTH, 1, @StartDate);

WITH MenuItemSales AS (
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
ORDER BY RestaurantName, MenuItemName;
