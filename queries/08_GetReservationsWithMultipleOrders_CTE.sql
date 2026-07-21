-- Reservation’s Order with CTEs: 
-- Identify reservations which have 2 or more orders using CTEs.
WITH ReservationOrderCounts AS (
    SELECT R.ReservationID,
        R.ReservationDate,
        R.PartySize,
        COUNT(O.OrderID) AS OrderCount
    FROM Reservations AS R
        JOIN Orders AS O ON R.ReservationID = O.ReservationID
    GROUP BY R.ReservationID,
        R.ReservationDate,
        R.PartySize
)
SELECT *
FROM ReservationOrderCounts
WHERE OrderCount >= 2
ORDER BY OrderCount DESC;