CREATE
OR ALTER FUNCTION dbo.fn_CalculateRevenue (@RestaurantId INT) RETURNS DECIMAL(18, 2) AS BEGIN
DECLARE @TotalRevenue DECIMAL(18, 2);
SELECT @TotalRevenue = COALESCE(SUM(O.TotalAmount), 0)
FROM Orders AS O
    JOIN Reservations AS R ON O.ReservationID = R.ReservationID
WHERE R.RestaurantID = @RestaurantId;
RETURN @TotalRevenue;
END;
GO
SELECT dbo.fn_CalculateRevenue(1) AS TotalRevenue;