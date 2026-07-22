-- Restaurant Popularity using Aggregation: 
-- Rank restaurants by the reservation frequency.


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