function generateOrders(faker, count, reservationsData, employeesData) {
  const data = [];
  
  // Group employees by restaurant for fast lookup
  const employeesByRestaurant = new Map();
  employeesData.forEach(e => {
    if (!employeesByRestaurant.has(e.restaurantId)) {
      employeesByRestaurant.set(e.restaurantId, []);
    }
    employeesByRestaurant.get(e.restaurantId).push(e);
  });

  // Ensure some reservations have 2+ orders. 
  // We can assign the first order to a unique reservation (up to reservations count),
  // then the rest to random ones.
  for (let i = 1; i <= count; i++) {
    let reservation;
    if (i <= reservationsData.length / 2) {
      reservation = reservationsData[i - 1]; // Unique
    } else {
      reservation = faker.helpers.arrayElement(reservationsData); // Random, allows duplicates
    }

    const availableEmployees = employeesByRestaurant.get(reservation.restaurantId);
    if (!availableEmployees || availableEmployees.length === 0) {
      throw new Error(`No employees found for restaurant ${reservation.restaurantId}`);
    }
    const employee = faker.helpers.arrayElement(availableEmployees);

    // OrderDate must be on or after ReservationDate
    const resDate = new Date(reservation.reservationDate);
    // Add between 0 to 4 hours to reservation date
    const orderDateObj = new Date(resDate.getTime() + faker.number.int({ min: 0, max: 4 * 60 * 60 * 1000 }));
    const orderDateStr = orderDateObj.toISOString().slice(0, 19).replace('T', ' ');

    data.push({
      id: i,
      reservationId: reservation.id,
      employeeId: employee.id,
      restaurantId: reservation.restaurantId, // internal helper
      orderDate: orderDateObj,
      orderDateStr,
      totalAmount: 0 // Will be calculated by orderItems generator
    });
  }

  return { data };
}

// Separate function to format rows after totalAmount is calculated
function formatOrderRows(ordersData) {
  return ordersData.map(o => [
    o.reservationId,
    o.employeeId,
    `'${o.orderDateStr}'`,
    o.totalAmount.toFixed(2)
  ]);
}

module.exports = { generateOrders, formatOrderRows };
