const { escapeSql } = require('../utils/sql-escape');

function generateRestaurants(faker, count) {
  const data = [];
  const rows = [];

  for (let i = 1; i <= count; i++) {
    const name = faker.company.name() + ' Restaurant';
    const address = faker.location.streetAddress() + ', ' + faker.location.city();
    const phone = faker.phone.number().substring(0, 20);
    const openingHours = '09:00 - 22:00';

    data.push({
      id: i,
      name,
      address,
      phoneNumber: phone,
      openingHours
    });

    rows.push([
      escapeSql(name, true),
      escapeSql(address, true),
      escapeSql(phone, true),
      escapeSql(openingHours, true)
    ]);
  }

  return { data, rows };
}

module.exports = { generateRestaurants };
