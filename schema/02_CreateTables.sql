-- Dependency order:
-- Restaurants
-- Customers
-- MenuItems
-- Employees
-- RTables
-- Reservations
-- Orders
-- OrderItems
USE RestaurantReservationDB;
CREATE TABLE Restaurants (
    RestaurantID INT IDENTITY(1, 1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Address NVARCHAR(255) NOT NULL,
    PhoneNumber NVARCHAR(20),
    OpeningHours NVARCHAR(100),
    CHECK (LEN(TRIM(Name)) > 0),
    CHECK (LEN(TRIM(Address)) > 0)
);
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1, 1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100),
    PhoneNumber NVARCHAR(20),
    CHECK (LEN(TRIM(FirstName)) > 0),
    CHECK (LEN(TRIM(LastName)) > 0)
);
CREATE TABLE MenuItems (
    ItemID INT IDENTITY(1, 1) PRIMARY KEY,
    RestaurantID INT NOT NULL,
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500),
    Price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID),
    CHECK (LEN(TRIM(Name)) > 0),
    CHECK (Price >= 0)
);
CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1, 1) PRIMARY KEY,
    RestaurantID INT NOT NULL,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Position NVARCHAR(50) NOT NULL,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID),
    CHECK (LEN(TRIM(FirstName)) > 0),
    CHECK (LEN(TRIM(LastName)) > 0),
    CHECK (LEN(TRIM(Position)) > 0)
);
CREATE TABLE RTables (
    TableID INT IDENTITY(1, 1) PRIMARY KEY,
    RestaurantID INT NOT NULL,
    Capacity INT NOT NULL,
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID),
    CHECK (Capacity > 0)
);
CREATE TABLE Reservations (
    ReservationID INT IDENTITY(1, 1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    RestaurantID INT NOT NULL,
    TableID INT NOT NULL,
    ReservationDate DATETIME2 NOT NULL,
    PartySize INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurants(RestaurantID),
    FOREIGN KEY (TableID) REFERENCES RTables(TableID),
    CHECK (PartySize > 0)
);
CREATE TABLE Orders (
    OrderID INT IDENTITY(1, 1) PRIMARY KEY,
    ReservationID INT NOT NULL,
    EmployeeID INT NOT NULL,
    OrderDate DATETIME2 NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (ReservationID) REFERENCES Reservations(ReservationID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    CHECK (TotalAmount >= 0)
);
CREATE TABLE OrderItems (
    OrderItemID INT IDENTITY(1, 1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ItemID INT NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ItemID) REFERENCES MenuItems(ItemID),
    CHECK (Quantity > 0)
);