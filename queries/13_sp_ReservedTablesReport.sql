-- 13. **Stored Procedure - Borrowed Books Report**:
--     - **Procedure Name**: **`sp_ResrvedTablesReport`**
--     - **Purpose**: Generate a report of tables reserved within a specified date range.
--     - **Parameters**: **`StartDate`**, **`EndDate`**
--     - **Implementation**: Retrieve all tables reserved within the given range, with details like reservation date, 
--         party size and restaurant details.
--     - **Return**: Tabulated report of reserved tables.
CREATE
OR ALTER PROCEDURE dbo.sp_ResrvedTablesReport @StartDate DATE,
@EndDate DATE AS BEGIN IF @StartDate > @EndDate BEGIN THROW 50001,
'StartDate cannot be later than EndDate.',
1;
END;
SELECT Res.ReservationID,
    Res.ReservationDate,
    Res.PartySize,
    T.TableID,
    T.Capacity AS TableCapacity,
    R.RestaurantID,
    R.Name AS RestaurantName,
    R.Address AS RestaurantAddress,
    R.PhoneNumber AS RestaurantPhoneNumber,
    R.OpeningHours
FROM Reservations AS Res
    JOIN RTables AS T ON Res.TableID = T.TableID
    JOIN Restaurants AS R ON Res.RestaurantID = R.RestaurantID
WHERE Res.ReservationDate >= @StartDate
    AND Res.ReservationDate < DATEADD(DAY, 1, @EndDate)
ORDER BY Res.ReservationDate,
    R.Name,
    T.TableID;
END;
GO EXEC dbo.sp_ResrvedTablesReport @StartDate = '2026-01-01',
    @EndDate = '2026-12-31';