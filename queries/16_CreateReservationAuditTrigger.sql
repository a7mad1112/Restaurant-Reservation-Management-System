-- 1. Design a trigger to log an entry into a separate **`AuditLog`** table whenever a table get reserved. 
--     The **`AuditLog`** should capture `ResturantId`, `TableId`, `ReservationDate` and **`ChangeDate`**.
GO CREATE TABLE AuditLog (
        AuditLogID INT IDENTITY(1, 1) PRIMARY KEY,
        RestaurantID INT NOT NULL,
        TableID INT NOT NULL,
        ReservationDate DATETIME2 NOT NULL,
        ChangeDate DATETIME2 NOT NULL DEFAULT SYSDATETIME()
    );
GO CREATE
    OR ALTER TRIGGER dbo.trg_ReservationAudit ON dbo.Reservations
AFTER
INSERT AS BEGIN
SET NOCOUNT ON;
INSERT INTO AuditLog (
        RestaurantID,
        TableID,
        ReservationDate,
        ChangeDate
    )
SELECT I.RestaurantID,
    I.TableID,
    I.ReservationDate,
    SYSDATETIME()
FROM inserted AS I;
END;
GO