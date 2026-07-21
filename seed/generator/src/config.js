const path = require('node:path');

const config = {
  counts: {
    restaurants: 50,
    customers: 400,
    employees: 100,
    rtables: 100,
    menuItems: 1000,
    reservations: 500,
    orders: 500,
    orderItems: 1500
  },
  seed: 2026,
  sqlDir: path.join(__dirname, '..', '..', 'sql')
};

module.exports = config;
