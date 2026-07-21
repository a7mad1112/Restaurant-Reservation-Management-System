function generateReservations(faker, count, customersCount, rtablesData) {
  const data = [];
  const rows = [];
  
  // Group tables by restaurant for fast lookup
  const tablesByRestaurant = new Map();
  rtablesData.forEach(t => {
    if (!tablesByRestaurant.has(t.restaurantId)) {
      tablesByRestaurant.set(t.restaurantId, []);
    }
    tablesByRestaurant.get(t.restaurantId).push(t);
  });

  const validRestaurantIds = Array.from(tablesByRestaurant.keys());

  for (let i = 1; i <= count; i++) {
    // Ensure some customers have multiple reservations by skewing the selection
    // For example, picking from a smaller pool for the first half
    let customerId;
    if (i % 3 === 0) {
      customerId = faker.number.int({ min: 1, max: Math.min(10, customersCount) });
    } else {
      customerId = faker.number.int({ min: 1, max: customersCount });
    }

    const restaurantId = faker.helpers.arrayElement(validRestaurantIds);
    const availableTables = tablesByRestaurant.get(restaurantId);
    const table = faker.helpers.arrayElement(availableTables);
    
    // Ensure PartySize > 0 and <= capacity
    const partySize = faker.number.int({ min: 1, max: table.capacity });
    
    // Generate both past and future reservations
    const isFuture = faker.datatype.boolean();
    const reservationDateObj = isFuture ? faker.date.future() : faker.date.past();
    // MS SQL DATETIME2 format: YYYY-MM-DD hh:mm:ss
    const reservationDateStr = reservationDateObj.toISOString().slice(0, 19).replace('T', ' ');

    data.push({
      id: i,
      customerId,
      restaurantId,
      tableId: table.id,
      reservationDate: reservationDateObj,
      reservationDateStr,
      partySize
    });

    rows.push([
      customerId,
      restaurantId,
      table.id,
      `'${reservationDateStr}'`, // not N'...' for datetime
      partySize
    ]);
  }

  return { data, rows };
}

module.exports = { generateReservations };
