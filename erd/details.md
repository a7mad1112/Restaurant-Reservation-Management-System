# ERD Planning Using Nouns, Verbs, Adjectives

> **💡 Study Tip for Drawing ERDs:** Start by extracting all the **Nouns** (Entities) and **Verbs** (Relationships) from your project requirements. Once those are mapped and connected, layer in the **Adjectives** (Attributes) and finish by defining the **Numbers** (Cardinality).

## 1. Nouns — Entities

The main entities are:

* Restaurants
* MenuItems
* Orders
* OrderItems
* Employees
* Reservations
* Customers
* Tables

`OrderItems` is a join table that connects `Orders` and `MenuItems`.

---

## 2. Verbs — Relationships

### Restaurant and MenuItem

* A Restaurant has many MenuItems.
* Each MenuItem belongs to one Restaurant.

```text
Restaurant 1 ─────< MenuItem
```

### Restaurant and Employee

* A Restaurant employs many Employees.
* Each Employee works for one Restaurant.

```text
Restaurant 1 ─────< Employee
```

### Restaurant and Table

* A Restaurant has many Tables.
* Each Table belongs to one Restaurant.

```text
Restaurant 1 ─────< Table
```

### Restaurant and Reservation

* A Restaurant receives many Reservations.
* Each Reservation is made at one Restaurant.

```text
Restaurant 1 ─────< Reservation
```

### Customer and Reservation

* A Customer can make many Reservations.
* Each Reservation belongs to one Customer.

```text
Customer 1 ─────< Reservation
```

### Table and Reservation

* A Table can be used in many Reservations at different dates and times.
* Each Reservation reserves one Table.

```text
Table 1 ─────< Reservation
```

### Reservation and Order

* A Reservation can have zero or many Orders.
* Each Order belongs to one Reservation.

```text
Reservation 1 ─────< Order
```

This must be one-to-many because the requirements ask you to identify reservations that have two or more orders.

### Employee and Order

* An Employee can process many Orders.
* Each Order is processed by one Employee.

```text
Employee 1 ─────< Order
```

### Order and OrderItem

* An Order contains one or many OrderItems.
* Each OrderItem belongs to one Order.

```text
Order 1 ─────< OrderItem
```

### MenuItem and OrderItem

* A MenuItem can appear in many OrderItems.
* Each OrderItem refers to one MenuItem.

```text
MenuItem 1 ─────< OrderItem
```

Therefore, the relationship between `Orders` and `MenuItems` is many-to-many:

```text
Order >─────< MenuItem
```

It is resolved using `OrderItems`:

```text
Order 1 ─────< OrderItem >───── 1 MenuItem
```

Do not create a direct relationship saying:

```text
Order has one MenuItem
```

One order usually contains multiple menu items, and the same menu item can appear in many orders.

---

## 3. Adjectives — Attributes

### Restaurants

* `RestaurantId` — PK
* `Name`
* `Address`
* `PhoneNumber`
* `OpeningHours`

### MenuItems

* `ItemId` — PK
* `RestaurantId` — FK
* `Name`
* `Description`
* `Price`

### Employees

* `EmployeeId` — PK
* `RestaurantId` — FK
* `FirstName`
* `LastName`
* `Position`

### Customers

* `CustomerId` — PK
* `FirstName`
* `LastName`
* `Email`
* `PhoneNumber`

### Tables

* `TableId` — PK
* `RestaurantId` — FK
* `Capacity`

### Reservations

* `ReservationId` — PK
* `CustomerId` — FK
* `RestaurantId` — FK
* `TableId` — FK
* `ReservationDate`
* `PartySize`

### Orders

* `OrderId` — PK
* `ReservationId` — FK
* `EmployeeId` — FK
* `OrderDate`
* `TotalAmount`

### OrderItems

* `OrderItemId` — PK
* `OrderId` — FK
* `ItemId` — FK
* `Quantity`

---

## 4. Numbers — Cardinality

The final cardinalities are:

```text
Restaurant 1 ─────< MenuItem

Restaurant 1 ─────< Employee

Restaurant 1 ─────< Table

Restaurant 1 ─────< Reservation

Customer 1 ─────< Reservation

Table 1 ─────< Reservation

Reservation 1 ─────< Order

Employee 1 ─────< Order

Order 1 ─────< OrderItem

MenuItem 1 ─────< OrderItem
```