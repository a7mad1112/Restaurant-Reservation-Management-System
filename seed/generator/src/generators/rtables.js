function generateRTables(faker, count, restaurantsCount) {
  const data = [];
  const rows = [];
  const capacities = [2, 4, 6, 8, 10];

  for (let i = 1; i <= count; i++) {
    // Ensure evenly distributed tables or random. Let's do random for now,
    // but guarantee every restaurant has at least one table if count >= restaurantsCount
    const restaurantId = i <= restaurantsCount ? i : faker.number.int({ min: 1, max: restaurantsCount });
    const capacity = faker.helpers.arrayElement(capacities);

    data.push({
      id: i,
      restaurantId,
      capacity
    });

    rows.push([
      restaurantId,
      capacity
    ]);
  }

  return { data, rows };
}

module.exports = { generateRTables };
