const { escapeSql } = require('../utils/sql-escape');

function generateMenuItems(faker, count, restaurantsCount) {
  const data = [];
  const rows = [];

  for (let i = 1; i <= count; i++) {
    const restaurantId = faker.number.int({ min: 1, max: restaurantsCount });
    const foods = ['Burger', 'Pizza', 'Salad', 'Pasta', 'Steak', 'Soup', 'Fries', 'Cake', 'Ice Cream', 'Sandwich', 'Taco', 'Sushi', 'Curry', 'Stew', 'Noodles', 'Wrap', 'Pie'];
    const adjectives = ['Spicy', 'Sweet', 'Savory', 'Crispy', 'Tender', 'Juicy', 'Classic', 'Deluxe', 'Vegan', 'Gluten-Free', 'Grilled', 'Fried', 'Baked', 'Roasted', 'Fresh'];
    const name = faker.helpers.arrayElement(adjectives) + ' ' + faker.helpers.arrayElement(foods);
    const description = faker.lorem.sentence().substring(0, 500);
    const price = faker.number.float({ min: 5, max: 100, fractionDigits: 2 });

    data.push({
      id: i,
      restaurantId,
      name,
      description,
      price
    });

    rows.push([
      restaurantId,
      escapeSql(name, true),
      escapeSql(description, true),
      price
    ]);
  }

  return { data, rows };
}

module.exports = { generateMenuItems };
