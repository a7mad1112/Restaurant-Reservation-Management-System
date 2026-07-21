const { escapeSql } = require('../utils/sql-escape');

function generateEmployees(faker, count, restaurantsCount) {
  const data = [];
  const rows = [];
  const positions = ['Manager', 'VIPOrdersWaiter', 'StandardWaiter', 'AssistantWaiter'];

  // Ensure every restaurant has at least one Manager
  for (let i = 1; i <= restaurantsCount; i++) {
    const firstName = faker.person.firstName();
    const lastName = faker.person.lastName();
    
    data.push({
      id: i,
      restaurantId: i,
      firstName,
      lastName,
      position: 'Manager'
    });

    rows.push([
      i, // RestaurantID
      escapeSql(firstName, true),
      escapeSql(lastName, true),
      escapeSql('Manager', true)
    ]);
  }

  // Generate remaining employees randomly distributed
  for (let i = restaurantsCount + 1; i <= count; i++) {
    const restaurantId = faker.number.int({ min: 1, max: restaurantsCount });
    const firstName = faker.person.firstName();
    const lastName = faker.person.lastName();
    const position = faker.helpers.arrayElement(positions);

    data.push({
      id: i,
      restaurantId,
      firstName,
      lastName,
      position
    });

    rows.push([
      restaurantId,
      escapeSql(firstName, true),
      escapeSql(lastName, true),
      escapeSql(position, true)
    ]);
  }

  return { data, rows };
}

module.exports = { generateEmployees };
