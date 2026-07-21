const { faker } = require('@faker-js/faker');
const path = require('node:path');
const config = require('./config');

const { writeSqlFile } = require('./utils/sql-writer');
const { validateData } = require('./utils/validate-data');

const { generateRestaurants } = require('./generators/restaurants');
const { generateCustomers } = require('./generators/customers');
const { generateEmployees } = require('./generators/employees');
const { generateRTables } = require('./generators/rtables');
const { generateMenuItems } = require('./generators/menu-items');
const { generateReservations } = require('./generators/reservations');
const { generateOrders, formatOrderRows } = require('./generators/orders');
const { generateOrderItems } = require('./generators/order-items');

async function main() {
  console.log('Starting seed generation...');
  faker.seed(config.seed);

  // 1. Generate Restaurants
  const restaurants = generateRestaurants(faker, config.counts.restaurants);
  
  // 2. Generate Customers
  const customers = generateCustomers(faker, config.counts.customers);
  
  // 3. Generate Employees
  const employees = generateEmployees(faker, config.counts.employees, config.counts.restaurants);
  
  // 4. Generate RTables
  const rtables = generateRTables(faker, config.counts.rtables, config.counts.restaurants);
  
  // 5. Generate MenuItems
  const menuItems = generateMenuItems(faker, config.counts.menuItems, config.counts.restaurants);
  
  // 6. Generate Reservations
  const reservations = generateReservations(faker, config.counts.reservations, config.counts.customers, rtables.data);
  
  // 7. Generate Orders (Objects only first, totalAmount is 0)
  const orders = generateOrders(faker, config.counts.orders, reservations.data, employees.data);
  
  // 8. Generate OrderItems (Calculates totalAmount on Orders)
  const orderItems = generateOrderItems(faker, config.counts.orderItems, orders.data, menuItems.data);
  
  // Format Order rows after calculation
  orders.rows = formatOrderRows(orders.data);

  const allData = {
    restaurants: restaurants.data,
    customers: customers.data,
    employees: employees.data,
    rtables: rtables.data,
    menuItems: menuItems.data,
    reservations: reservations.data,
    orders: orders.data,
    orderItems: orderItems.data
  };

  // Validate data constraints before writing
  validateData(allData, config.counts);

  console.log('Writing SQL files...');

  // Write files in exact order
  await writeSqlFile(
    path.join(config.sqlDir, '01_SeedRestaurants.sql'),
    'Restaurants',
    ['Name', 'Address', 'PhoneNumber', 'OpeningHours'],
    restaurants.rows
  );

  await writeSqlFile(
    path.join(config.sqlDir, '02_SeedCustomers.sql'),
    'Customers',
    ['FirstName', 'LastName', 'Email', 'PhoneNumber'],
    customers.rows
  );

  await writeSqlFile(
    path.join(config.sqlDir, '03_SeedEmployees.sql'),
    'Employees',
    ['RestaurantID', 'FirstName', 'LastName', 'Position'],
    employees.rows
  );

  await writeSqlFile(
    path.join(config.sqlDir, '04_SeedRTables.sql'),
    'RTables',
    ['RestaurantID', 'Capacity'],
    rtables.rows
  );

  await writeSqlFile(
    path.join(config.sqlDir, '05_SeedMenuItems.sql'),
    'MenuItems',
    ['RestaurantID', 'Name', 'Description', 'Price'],
    menuItems.rows
  );

  await writeSqlFile(
    path.join(config.sqlDir, '06_SeedReservations.sql'),
    'Reservations',
    ['CustomerID', 'RestaurantID', 'TableID', 'ReservationDate', 'PartySize'],
    reservations.rows
  );

  await writeSqlFile(
    path.join(config.sqlDir, '07_SeedOrders.sql'),
    'Orders',
    ['ReservationID', 'EmployeeID', 'OrderDate', 'TotalAmount'],
    orders.rows
  );

  await writeSqlFile(
    path.join(config.sqlDir, '08_SeedOrderItems.sql'),
    'OrderItems',
    ['OrderID', 'ItemID', 'Quantity'],
    orderItems.rows
  );

  console.log(`Generated ${config.counts.restaurants} Restaurants`);
  console.log(`Generated ${config.counts.customers} Customers`);
  console.log(`Generated ${config.counts.employees} Employees`);
  console.log(`Generated ${config.counts.rtables} RTables`);
  console.log(`Generated ${config.counts.menuItems} MenuItems`);
  console.log(`Generated ${config.counts.reservations} Reservations`);
  console.log(`Generated ${config.counts.orders} Orders`);
  console.log(`Generated ${config.counts.orderItems} OrderItems`);
  console.log('Seed generation completed successfully!');
}

main().catch(err => {
  console.error('Error generating seed data:', err);
  process.exit(1);
});
