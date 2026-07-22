-- 15. **SQL Stored Procedure with Temp Table**:
--     - Design a stored procedure that retrieves all tables which have future reservations. 
--          Store these tables in a temporary table, then join this temp table with the **`Restaurants`** 
--          table to list out the specific information about the associated restaurants.
CREATE
OR ALTER PROCEDURE dbo.sp_GetFutureReservedTables AS BEGIN CREATE TABLE #FutureReservedTables (
TableID INT NOT NULL,
RestaurantID INT NOT NULL,
Capacity INT NOT NULL,
NextReservationDate DATETIME2 NOT NULL
);
INSERT INTO #FutureReservedTables (
    TableID,
    RestaurantID,
    Capacity,
    NextReservationDate
)
SELECT T.TableID,
    T.RestaurantID,
    T.Capacity,
    MIN(Res.ReservationDate) AS NextReservationDate
FROM RTables AS T
    INNER JOIN Reservations AS Res ON T.TableID = Res.TableID
WHERE Res.ReservationDate > SYSDATETIME()
GROUP BY T.TableID,
    T.RestaurantID,
    T.Capacity;
SELECT FRT.TableID,
    FRT.Capacity,
    FRT.NextReservationDate,
    R.RestaurantID,
    R.Name AS RestaurantName,
    R.Address AS RestaurantAddress,
    R.PhoneNumber AS RestaurantPhoneNumber,
    R.OpeningHours
FROM #FutureReservedTables AS FRT
    INNER JOIN Restaurants AS R ON FRT.RestaurantID = R.RestaurantID
ORDER BY FRT.NextReservationDate,
    R.Name;
DROP TABLE #FutureReservedTables;
END;
GO -- Test the procedure
    EXEC dbo.sp_GetFutureReservedTables;