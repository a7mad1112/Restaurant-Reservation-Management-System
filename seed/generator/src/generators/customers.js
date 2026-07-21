const { escapeSql } = require('../utils/sql-escape');

function generateCustomers(faker, count) {
  const data = [];
  const rows = [];

  for (let i = 1; i <= count; i++) {
    const firstName = faker.person.firstName();
    const lastName = faker.person.lastName();
    const email = faker.internet.email({ firstName, lastName }).substring(0, 100);
    const phone = faker.phone.number().substring(0, 20);

    data.push({
      id: i,
      firstName,
      lastName,
      email,
      phoneNumber: phone
    });

    rows.push([
      escapeSql(firstName, true),
      escapeSql(lastName, true),
      escapeSql(email, true),
      escapeSql(phone, true)
    ]);
  }

  return { data, rows };
}

module.exports = { generateCustomers };
