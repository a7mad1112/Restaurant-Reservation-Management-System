-- 14. **Stored Procedure - Add New Order**:
--     - **Procedure Name**: **`sp_AddNewOrder`**
--     - **Purpose**: Streamline the process of adding a new order.
--     - **Parameters**: **`ReservationId`**, **`EmployeeId`**, **`OrderDate`**, and **`TotalAmount`**.
--     - **Implementation**: Check if the specified reservation and employee exist, 
--         if not, return an error message, if existing, add new order.
--     - **Return**: The new **`BorrowerID`** or an error message.
CREATE
OR ALTER PROCEDURE dbo.sp_AddNewOrder @ReservationId INT,
@EmployeeId INT,
@OrderDate DATETIME2,
@TotalAmount DECIMAL(10, 2) AS BEGIN
SET NOCOUNT ON;
-- Check if the reservation exists.
IF NOT EXISTS (
    SELECT 1
    FROM Reservations
    WHERE ReservationID = @ReservationId
) BEGIN THROW 50001,
'The specified reservation does not exist.',
1;
END;
-- Check if the employee exists.
IF NOT EXISTS (
    SELECT 1
    FROM Employees
    WHERE EmployeeID = @EmployeeId
) BEGIN THROW 50002,
'The employee does not exist.',
1;
END;
-- is employee and reservation belong to the same restaurant.
IF NOT EXISTS (
    SELECT 1
    FROM Reservations AS R
        JOIN Employees AS E ON R.RestaurantID = E.RestaurantID
    WHERE R.ReservationID = @ReservationId
        AND E.EmployeeID = @EmployeeId
) BEGIN THROW 50003,
'The employee and reservation must belong to the same restaurant.',
1;
END;
INSERT INTO Orders (
        ReservationID,
        EmployeeID,
        OrderDate,
        TotalAmount
    )
VALUES (
        @ReservationId,
        @EmployeeId,
        @OrderDate,
        @TotalAmount
    );
SELECT CAST(SCOPE_IDENTITY() AS INT) AS NewOrderID,
    'Order added successfully.' AS Message;
END;
GO EXEC dbo.sp_AddNewOrder @ReservationId = 1,
    @EmployeeId = 8,
    @OrderDate = '2026-07-22 15:30:00',
    @TotalAmount = 120.50;