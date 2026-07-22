# Restaurant Reservation Management System – MS SQL Database Project

## 2. Project overview

This project is a relational MS SQL database designed to support a group of restaurants by managing:

- Restaurants
- Menu items
- Customers
- Employees
- Restaurant tables
- Reservations
- Orders
- Order items

The database implementation demonstrates a wide range of SQL concepts, including:

- Relational database design
- Primary and foreign keys
- Data constraints
- Database seeding
- Joins and aggregations
- Views
- CTEs
- Window functions
- User-defined functions
- Stored procedures
- Temporary tables
- Triggers
- Indexing
- Execution-plan analysis

## 3. Technologies used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- Node.js
- `@faker-js/faker`
- PlantUML
- Git and GitHub

## 4. Repository structure

```text
.
├── erd/
│   ├── details.md
│   └── erd.png             # Entity Relationship Diagram image
├── queries/                # Contains all views, functions, procedures, triggers, and query scripts
├── queryPlans/
│   ├── part_17/            # Execution plans before adding indexes
│   └── part_19/            # Execution plans after adding indexes
├── schema/
│   ├── 01_CreateDatabase.sql
│   └── 02_CreateTables.sql # Database schema and constraints
└── seed/
    ├── generator/          # Node.js script to generate seed data
    └── sql/                # Generated SQL seed files
```

- **erd**: Contains the Entity Relationship Diagram documenting the database design.
- **schema**: Scripts to create the database, tables, and constraints.
- **seed**: Contains the Node.js generator and the output `.sql` DML files for populating the database.
- **queries**: Contains views, user-defined functions, stored procedures, triggers, indexes, and standalone queries.
- **queryPlans**: Stores the `.sqlplan` files exported from SSMS to analyze query execution performance before and after indexing.

## 5. Entity Relationship Diagram

![Restaurant Reservation ERD](erd/erd.png)

**Main Relationships:**

* One restaurant has many menu items.
* One restaurant has many employees.
* One restaurant has many restaurant tables (`RTables`).
* One restaurant has many reservations.
* One customer can have many reservations.
* One restaurant table can appear in many reservations at different times.
* One reservation can have multiple orders.
* One employee can process multiple orders.
* One order has multiple order items.
* One menu item can appear in multiple order items.
* `OrderItems` is the bridge table between `Orders` and `MenuItems`.

## 6. Database schema

### Restaurants
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `RestaurantID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for a restaurant |
| `Name` | `NVARCHAR(100)` | | `NOT NULL` | Name of the restaurant |
| `Address` | `NVARCHAR(255)` | | `NOT NULL` | Physical address |
| `PhoneNumber` | `NVARCHAR(20)` | | `NULL` | Contact phone number |
| `OpeningHours` | `NVARCHAR(100)` | | `NULL` | Business operating hours |

### Customers
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `CustomerID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for a customer |
| `FirstName` | `NVARCHAR(50)` | | `NOT NULL` | Customer's first name |
| `LastName` | `NVARCHAR(50)` | | `NOT NULL` | Customer's last name |
| `Email` | `NVARCHAR(100)` | | `NULL` | Email address |
| `PhoneNumber` | `NVARCHAR(20)` | | `NULL` | Contact phone number |

### MenuItems
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `ItemID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for a menu item |
| `RestaurantID` | `INT` | Foreign Key | `NOT NULL` | Links to `Restaurants` |
| `Name` | `NVARCHAR(100)` | | `NOT NULL` | Name of the dish/item |
| `Description` | `NVARCHAR(500)` | | `NULL` | Description of the item |
| `Price` | `DECIMAL(10, 2)`| | `NOT NULL` | Cost of the item |

### Employees
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `EmployeeID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for an employee |
| `RestaurantID` | `INT` | Foreign Key | `NOT NULL` | Links to `Restaurants` |
| `FirstName` | `NVARCHAR(50)` | | `NOT NULL` | Employee's first name |
| `LastName` | `NVARCHAR(50)` | | `NOT NULL` | Employee's last name |
| `Position` | `NVARCHAR(50)` | | `NOT NULL` | Job title |

### RTables
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `TableID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for a table |
| `RestaurantID` | `INT` | Foreign Key | `NOT NULL` | Links to `Restaurants` |
| `Capacity` | `INT` | | `NOT NULL` | Number of seats available |

### Reservations
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `ReservationID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for a reservation |
| `CustomerID` | `INT` | Foreign Key | `NOT NULL` | Links to `Customers` |
| `RestaurantID` | `INT` | Foreign Key | `NOT NULL` | Links to `Restaurants` |
| `TableID` | `INT` | Foreign Key | `NOT NULL` | Links to `RTables` |
| `ReservationDate`| `DATETIME2` | | `NOT NULL` | Date and time of the reservation |
| `PartySize` | `INT` | | `NOT NULL` | Number of guests |

### Orders
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `OrderID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for an order |
| `ReservationID` | `INT` | Foreign Key | `NOT NULL` | Links to `Reservations` |
| `EmployeeID` | `INT` | Foreign Key | `NOT NULL` | Links to `Employees` |
| `OrderDate` | `DATETIME2` | | `NOT NULL` | Date and time of the order |
| `TotalAmount` | `DECIMAL(10, 2)`| | `NOT NULL` | Total cost of the order |

### OrderItems
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `OrderItemID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for an order line |
| `OrderID` | `INT` | Foreign Key | `NOT NULL` | Links to `Orders` |
| `ItemID` | `INT` | Foreign Key | `NOT NULL` | Links to `MenuItems` |
| `Quantity` | `INT` | | `NOT NULL` | Number of items ordered |

### AuditLog
| Column Name | Data Type | Key | Nullability | Purpose |
| ----------- | --------- | --- | ----------- | ------- |
| `AuditLogID` | `INT` | Primary Key | `NOT NULL` | Unique identifier for the log entry |
| `RestaurantID` | `INT` | | `NOT NULL` | The reserved restaurant |
| `TableID` | `INT` | | `NOT NULL` | The reserved table |
| `ReservationDate`| `DATETIME2` | | `NOT NULL` | The date of the reservation |
| `ChangeDate` | `DATETIME2` | | `NOT NULL` | The timestamp of when it was logged |

**Important Constraints:**
* **Identity Primary Keys**: All tables use `IDENTITY(1, 1)` for automatic ID generation.
* **Foreign-Key Constraints**: Enforces referential integrity between related entities.
* **`NOT NULL`**: Used extensively to prevent incomplete data entries.
* **Positive Price Checks**: `CHECK (Price >= 0)` ensures menu items cannot have a negative price.
* **Positive Table Capacity**: `CHECK (Capacity > 0)` ensures table sizes make logical sense.
* **Positive Reservation Party Size**: `CHECK (PartySize > 0)`.
* **Positive Order-Item Quantity**: `CHECK (Quantity > 0)`.
* **Non-Negative Order Total**: `CHECK (TotalAmount >= 0)`.
* **String Length Validation**: `CHECK (LEN(TRIM(Name)) > 0)` ensures string values are not simply empty spaces.

## 7. Database record counts

| Table        | Required records |
| ------------ | ---------------: |
| Restaurants  |               50 |
| Customers    |              400 |
| Employees    |              100 |
| RTables      |              100 |
| MenuItems    |             1000 |
| Reservations |              500 |
| Orders       |              500 |
| OrderItems   |             1500 |

## 8. Database setup instructions

Follow these steps to set up the database in SQL Server Management Studio (SSMS):

1. **Open** SQL Server Management Studio.
2. **Connect** to your local SQL Server instance.
3. **Execute database creation**: Open and run `schema/01_CreateDatabase.sql`.
4. **Execute table creation**: Open and run `schema/02_CreateTables.sql` to generate the schema.
5. **Generate the seed SQL files** (if not already present):
   Open a terminal and run the Node.js generator:
   ```bash
   cd seed/generator
   npm install
   npm run generate
   ```
6. **Execute the generated seed SQL files** in `seed/sql/` in this exact dependency order:
   - `01_SeedRestaurants.sql`
   - `02_SeedCustomers.sql`
   - `03_SeedEmployees.sql`
   - `04_SeedRTables.sql`
   - `05_SeedMenuItems.sql`
   - `06_SeedReservations.sql`
   - `07_SeedOrders.sql`
   - `08_SeedOrderItems.sql`
7. **Verify** that the database is populated with the expected record counts.
8. **Execute database objects**: Run the files in the `queries/` directory to create the views, functions, stored procedures, trigger, and indexes, as well as to test the standalone queries.

## 9. Seed generation

The seed generation relies on a custom Node.js script located in `seed/generator`. It uses the `@faker-js/faker` library to generate realistic, fictional data. 

- **Faker-based fictional data**: Creates realistic names, addresses, emails, and dates.
- **SQL file generation**: The script generates standalone SQL DML files (`INSERT INTO...`) instead of inserting directly into SQL Server, making the seed data portable.
- **Foreign-key consistency**: The script guarantees valid foreign-key relationships. Employees and menu items belong to correct restaurants, and orders reference valid reservations and employees.
- **Valid properties**: Ensures meaningful restaurant details, valid party sizes matching table capacities, and calculated order totals based on order items.
- **Complex scenarios**: Generates multiple orders for some reservations, and handles both past and future reservation dates.

## 10. Queries and database objects

#### Query 1: Reservations by customer
- **File:** `queries/01_GetReservationsByCustomer.sql`
- **Type:** Query
- **Purpose:** Retrieves reservations for a specific customer.
- **Concepts used:** `JOIN`, `WHERE`.
- **Rationale:** Filters by `CustomerID` to quickly isolate reservations associated with a single client.

#### Query 2: Managers
- **File:** `queries/02_GetManagers.sql`
- **Type:** Query
- **Purpose:** Lists all employees who hold a management role.
- **Concepts used:** `WHERE`.
- **Rationale:** Filters the `Employees` table where `Position = 'Manager'`.

#### Query 3: Orders and menu items by reservation
- **File:** `queries/03_GetOrdersAndMenuItemsByReservation.sql`
- **Type:** Query
- **Purpose:** Lists orders placed under a specific reservation and includes the ordered menu items.
- **Concepts used:** `JOIN`, Computed Columns.
- **Rationale:** Joins `Orders`, `OrderItems`, and `MenuItems`. It also computes a `SubTotal` for each line item (`oi.Quantity * mi.Price`).

#### Query 4: Ordered menu items by reservation
- **File:** `queries/04_GetOrderedMenuItemsByReservation.sql`
- **Type:** Query
- **Purpose:** Retrieves menu items associated with a reservation through orders and order items.
- **Concepts used:** `JOIN`, `SUM`, `GROUP BY`.
- **Rationale:** Aggregates quantities and costs for each ordered menu item in a given reservation.

#### Query 5: Average order amount by employee
- **File:** `queries/05_GetAverageOrderAmountByEmployee.sql`
- **Type:** Query
- **Purpose:** Calculates the average order value processed by a specific employee.
- **Concepts used:** `AVG`, `GROUP BY`.
- **Rationale:** The `AVG()` aggregation function efficiently evaluates an employee's average processed order amount based on their `EmployeeID`.

#### View 6: Reservations report
- **File:** `queries/06_CreateReservationsReportView.sql`
- **Type:** View
- **Purpose:** Generates a unified report of reservations.
- **Concepts used:** `CREATE VIEW`, `JOIN`.
- **Rationale:** Combines `Reservations`, `Customers`, and `Restaurants` into a single, easily queryable view abstraction.

#### View 7: Employee details
- **File:** `queries/07_CreateEmployeesDetailsView.sql`
- **Type:** View
- **Purpose:** Displays comprehensive employee details.
- **Concepts used:** `CREATE VIEW`, `JOIN`.
- **Rationale:** Combines employee information directly with their respective restaurant location information.

#### Query 8: Reservations with multiple orders
- **File:** `queries/08_GetReservationsWithMultipleOrders_CTE.sql`
- **Type:** Query
- **Purpose:** Identifies reservations that have two or more separate orders.
- **Concepts used:** Common Table Expressions (CTE), `COUNT`, `GROUP BY`.
- **Rationale:** Uses a CTE to calculate `OrderCount` first, then filters the result set to include only those where `OrderCount >= 2`.

#### Query 9: Restaurant popularity
- **File:** `queries/09_RankRestaurantsByReservations.sql`
- **Type:** Query
- **Purpose:** Ranks restaurants based on how frequently they are reserved.
- **Concepts used:** Aggregation (`COUNT`), `DENSE_RANK()`, `GROUP BY`.
- **Rationale:** Calculates the number of reservations per restaurant, then uses `DENSE_RANK() OVER (ORDER BY COUNT(...) DESC)` to assign a popularity ranking without gaps.

#### Query 10: Popular menu item by month
- **File:** `queries/10_GetPopularMenuItemByMonth.sql`
- **Type:** Query
- **Purpose:** Identifies the most popular menu item for each restaurant in a given month.
- **Concepts used:** Date-range filtering, Window Functions (`DENSE_RANK()`), `PARTITION BY`, CTEs.
- **Rationale:** Uses `PARTITION BY RestaurantID` to isolate rankings per restaurant, handling ties elegantly via `DENSE_RANK()`.

#### Function 11: Restaurant revenue
- **File:** `queries/11_fn_CalculateRevenue.sql`
- **Type:** User-Defined Function
- **Purpose:** Calculates total revenue generated by a specific restaurant.
- **Concepts used:** `CREATE FUNCTION`, `SUM`, `COALESCE`.
- **Rationale:** Sums order totals connected to a `RestaurantID` through the `Reservations` table, returning the aggregated monetary value.

#### Function 12: Employee salary
- **File:** `queries/12_fn_CalculateEmployeeSalary.sql`
- **Type:** User-Defined Function
- **Purpose:** Computes the salary for an employee based on orders processed and their rank.
- **Concepts used:** Variables, `CASE`, `COUNT`.
- **Rationale:** Salary = `number of orders × employee rank`. Ranks are implemented as: `VIPOrdersWaiter = 5`, `StandardWaiter = 4`, `AssistantWaiter = 3`. Unrecognized or missing positions are handled and return a `0` multiplier.

#### Procedure 13: Reserved tables report
- **File:** `queries/13_sp_ReservedTablesReport.sql`
- **Type:** Stored Procedure
- **Purpose:** Generates a report of tables reserved within a specific date range.
- **Concepts used:** Input Parameters (`@StartDate`, `@EndDate`), Date-range Validation, `JOIN`.
- **Rationale:** Validates the date parameters before returning a tabular result by joining Reservations, RTables, and Restaurants. *(Note: Matches the assignment's requested function name, despite spelling mistakes in the assignment)*.

#### Procedure 14: Add new order
- **File:** `queries/14_sp_AddNewOrder.sql`
- **Type:** Stored Procedure
- **Purpose:** Safely adds a new order while maintaining consistency.
- **Concepts used:** Data Validation, `INSERT`, `SCOPE_IDENTITY()`.
- **Rationale:** Validates that the reservation exists, the employee exists, and both belong to the same restaurant. It inserts the order and returns the new `OrderID` using `SCOPE_IDENTITY()`. *(Note: Returning OrderID corrects the assignment typo `BorrowerID`)*.

#### Procedure 15: Future reserved tables
- **File:** `queries/15_sp_GetFutureReservedTables.sql`
- **Type:** Stored Procedure
- **Purpose:** Retrieves tables with upcoming reservations and joins them with restaurant data.
- **Concepts used:** Temporary Tables (`#FutureReservedTables`), `SYSDATETIME()`.
- **Rationale:** Stores upcoming reservations in a temporary table first, then retrieves restaurant information by joining against it, and selects the next reservation date for each table.

#### Trigger 16: Reservation audit
- **File:** `queries/16_CreateReservationAuditTrigger.sql`
- **Type:** Trigger
- **Purpose:** Logs an audit entry automatically when a table is reserved.
- **Concepts used:** `AFTER INSERT` Trigger, `inserted` logical table.
- **Rationale:** A SQL trigger that runs automatically after an `INSERT` on `Reservations`. It reads the `RestaurantID`, `TableID`, and `ReservationDate` from the `inserted` logical table and writes it into `AuditLog` along with `SYSDATETIME()` for `ChangeDate`.

## 11. Indexing strategy

The database features several nonclustered indexes created via `queryPlans/18_CreateIndexes.sql` to optimize query performance. Note that primary keys already automatically create clustered indexes, so duplicate indexes on primary-key columns were avoided.

- **`IX_Orders_ReservationID`**: On `Orders(ReservationID)` including `OrderDate, TotalAmount`. Supports Query 1 and Query 2 by speeding up order lookups by reservation.
- **`IX_OrderItems_OrderID`**: On `OrderItems(OrderID)` including `ItemID, Quantity`. Supports Query 1 and Query 4 by quickly locating order items for specific orders.
- **`IX_Reservations_RestaurantID`**: On `Reservations(RestaurantID)`. Supports Query 3 by efficiently counting reservations per restaurant for ranking.
- **`IX_Orders_OrderDate`**: On `Orders(OrderDate)` including `ReservationID, TotalAmount`. Supports Query 4 by filtering orders rapidly by date range.
- **`IX_MenuItems_RestaurantID`**: On `MenuItems(RestaurantID)` including `Name, Price`. Supports Query 4 for looking up menu items by restaurant.
- **`IX_Reservations_ReservationDate`**: On `Reservations(ReservationDate)` including `RestaurantID, TableID, PartySize`. Supports Query 5 to retrieve reservations efficiently within date ranges.

## 12. Execution-plan analysis

The execution plans for the 5 selected queries were generated and stored as `.sqlplan` files in `queryPlans/part_17/` (before indexes) and `queryPlans/part_19/` (after indexes).

| Query | Before Indexes | After Indexes | Result |
|---|---|---|---|
| Query 1 | Scan on Orders | Index Seek on IX_Orders_ReservationID | Improved |
| Query 2 | Scan on Orders | Index Seek on IX_Orders_ReservationID | Improved |
| Query 3 | Scan on Reservations | Index used for RestaurantID | Improved |
| Query 4 | Scan by OrderDate | Index Seek on IX_Orders_OrderDate | Improved |
| Query 5 | Scan on Reservations | Index Seek on ReservationDate | Improved |

*(Note: Because the database contains a relatively small number of seeded records, SQL Server may occasionally decide that scanning a small table is cheaper than using a nonclustered index. In those edge cases, the before and after plans might appear similar in structure, though the indexes provide long-term scalability.)*

## 13. Query-plan procedure

To reproduce the query execution plans in SSMS:
1. Enable **Include Actual Execution Plan** with `Ctrl + M`.
2. Execute the selected queries from `queryPlans/part_17/17_SelectedQueries.sql`.
3. Open the **Execution Plan** tab in the results pane.
4. Right-click and choose **Save Execution Plan As...** to save the `.sqlplan` file.
5. Create the indexes using `queryPlans/18_CreateIndexes.sql`.
6. Run the queries again to save the new plans.
7. Compare the before and after plans using SSMS's **Compare Showplan** feature.

## 14. Selected performance queries

The following five queries were selected for performance analysis based on `17_SelectedQueries.sql`:
1. Orders and menu items by reservation
2. Reservations with two or more orders
3. Restaurant popularity ranking
4. Popular menu item for each restaurant by month
5. Reserved tables report

## 15. Execution order

To run the complete project from an empty SQL Server environment, execute the scripts in the following order:

1. `schema/01_CreateDatabase.sql`
2. `schema/02_CreateTables.sql`
3. Generate seed files using `npm run generate` in `seed/generator/`
4. Execute the 8 seed files in `seed/sql/` sequentially
5. Run the standalone query scripts (`queries/01_` to `queries/05_`, `queries/08_` to `queries/10_`)
6. Create views (`queries/06_`, `queries/07_`)
7. Create functions (`queries/11_`, `queries/12_`)
8. Create stored procedures (`queries/13_`, `queries/14_`, `queries/15_`)
9. Create the trigger and AuditLog (`queries/16_CreateReservationAuditTrigger.sql`)
10. Generate the Before-Index execution plans using `queryPlans/part_17/17_SelectedQueries.sql`
11. Create the indexes using `queryPlans/18_CreateIndexes.sql`
12. Generate the After-Index execution plans again.
13. Compare the plans.

## 16. Requirement corrections

While implementing the requirements, the following obvious assignment typos/mistakes were identified and corrected/annotated:
* **"Borrowed Books Report"**: Clarified to "Reserved Tables Report", as this is a restaurant system.
* **`sp_ResrvedTablesReport`**: Contains a spelling error but was retained to exactly match the required assignment function name.
* **`BorrowerID`**: Clarified to `OrderID` for the `sp_AddNewOrder` procedure.
* **"Tech-Lib"**: Clarified to refer to the Restaurant Reservation project.
* **Query Plans Part 2**: Requirement 19's plans reference the five queries selected in Requirement 17.
* **`ResturantId`**: Corrected to `RestaurantID` to match standard database naming conventions.

## 17. GitHub submission notes

The repository includes all schema creation scripts, seed generator source code, seed DML scripts, standalone queries, views, functions, stored procedures, a trigger, index scripts, the ERD, and execution plans.

Each numbered requirement has been logically implemented in a separate SQL file to keep the repository clean and commit history organized.

## 18. License / Academic Note

This project is intended for academic and demonstrative purposes, showcasing proficiency in MS SQL database design, T-SQL programming, and performance tuning.
