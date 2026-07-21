function validateData(data, configCounts) {
  console.log('Validating data...');
  const {
    restaurants,
    customers,
    employees,
    rtables,
    menuItems,
    reservations,
    orders,
    orderItems
  } = data;

  const errors = [];

  // 1. Check exact counts
  if (restaurants.length !== configCounts.restaurants) errors.push(`Restaurants count mismatch: expected ${configCounts.restaurants}, got ${restaurants.length}`);
  if (customers.length !== configCounts.customers) errors.push(`Customers count mismatch: expected ${configCounts.customers}, got ${customers.length}`);
  if (employees.length !== configCounts.employees) errors.push(`Employees count mismatch: expected ${configCounts.employees}, got ${employees.length}`);
  if (rtables.length !== configCounts.rtables) errors.push(`RTables count mismatch: expected ${configCounts.rtables}, got ${rtables.length}`);
  if (menuItems.length !== configCounts.menuItems) errors.push(`MenuItems count mismatch: expected ${configCounts.menuItems}, got ${menuItems.length}`);
  if (reservations.length !== configCounts.reservations) errors.push(`Reservations count mismatch: expected ${configCounts.reservations}, got ${reservations.length}`);
  if (orders.length !== configCounts.orders) errors.push(`Orders count mismatch: expected ${configCounts.orders}, got ${orders.length}`);
  if (orderItems.length !== configCounts.orderItems) errors.push(`OrderItems count mismatch: expected ${configCounts.orderItems}, got ${orderItems.length}`);

  // Maps for fast lookup
  const restaurantMap = new Map(restaurants.map(r => [r.id, r]));
  const customerMap = new Map(customers.map(c => [c.id, c]));
  const rtableMap = new Map(rtables.map(t => [t.id, t]));
  const employeeMap = new Map(employees.map(e => [e.id, e]));
  const menuItemMap = new Map(menuItems.map(m => [m.id, m]));
  const reservationMap = new Map(reservations.map(r => [r.id, r]));
  const orderMap = new Map(orders.map(o => [o.id, o]));

  // Validate Foreign Keys & Constraints
  let futureReservationsCount = 0;
  reservations.forEach(r => {
    if (!customerMap.has(r.customerId)) errors.push(`Reservation ${r.id} references invalid Customer ${r.customerId}`);
    if (!restaurantMap.has(r.restaurantId)) errors.push(`Reservation ${r.id} references invalid Restaurant ${r.restaurantId}`);
    
    const table = rtableMap.get(r.tableId);
    if (!table) {
      errors.push(`Reservation ${r.id} references invalid RTable ${r.tableId}`);
    } else {
      if (table.restaurantId !== r.restaurantId) {
        errors.push(`Reservation ${r.id} references a table not belonging to the reservation restaurant`);
      }
      if (r.partySize > table.capacity) {
        errors.push(`Reservation ${r.id} PartySize (${r.partySize}) exceeds table capacity (${table.capacity})`);
      }
    }
    
    if (new Date(r.reservationDate) > new Date()) {
      futureReservationsCount++;
    }
  });

  if (futureReservationsCount === 0) errors.push(`No future reservations found.`);

  const reservationOrderCount = new Map();

  orders.forEach(o => {
    const res = reservationMap.get(o.reservationId);
    if (!res) {
      errors.push(`Order ${o.id} references invalid Reservation ${o.reservationId}`);
    } else {
      reservationOrderCount.set(res.id, (reservationOrderCount.get(res.id) || 0) + 1);
      
      const emp = employeeMap.get(o.employeeId);
      if (!emp) {
        errors.push(`Order ${o.id} references invalid Employee ${o.employeeId}`);
      } else if (emp.restaurantId !== res.restaurantId) {
        errors.push(`Order ${o.id} employee ${emp.id} does not belong to reservation restaurant ${res.restaurantId}`);
      }
      
      if (new Date(o.orderDate) < new Date(res.reservationDate)) {
        errors.push(`Order ${o.id} order date is before reservation date`);
      }
    }
  });

  let hasMultipleOrders = false;
  for (const count of reservationOrderCount.values()) {
    if (count >= 2) hasMultipleOrders = true;
  }
  if (!hasMultipleOrders) errors.push(`No reservations have two or more orders.`);

  const orderItemTracker = new Map(); // orderId -> Set of itemIds
  const orderTotalCalc = new Map(); // orderId -> calculated total

  orderItems.forEach(oi => {
    const o = orderMap.get(oi.orderId);
    if (!o) {
      errors.push(`OrderItem ${oi.id} references invalid Order ${oi.orderId}`);
      return;
    }

    const mi = menuItemMap.get(oi.itemId);
    if (!mi) {
      errors.push(`OrderItem ${oi.id} references invalid MenuItem ${oi.itemId}`);
      return;
    }

    const res = reservationMap.get(o.reservationId);
    if (res && mi.restaurantId !== res.restaurantId) {
      errors.push(`OrderItem ${oi.id} references MenuItem not belonging to the order's restaurant`);
    }

    if (!orderItemTracker.has(oi.orderId)) {
      orderItemTracker.set(oi.orderId, new Set());
    }
    const items = orderItemTracker.get(oi.orderId);
    if (items.has(oi.itemId)) {
      errors.push(`Order ${oi.orderId} contains duplicate MenuItem ${oi.itemId}`);
    }
    items.add(oi.itemId);

    const currentTotal = orderTotalCalc.get(oi.orderId) || 0;
    orderTotalCalc.set(oi.orderId, currentTotal + (mi.price * oi.quantity));
  });

  // Verify each order has exactly 3 unique menu items and total matches
  orders.forEach(o => {
    const items = orderItemTracker.get(o.id);
    if (!items || items.size !== 3) {
      errors.push(`Order ${o.id} does not have exactly 3 unique order items`);
    }

    const calculatedTotal = orderTotalCalc.get(o.id) || 0;
    // Account for floating point comparisons
    if (Math.abs(o.totalAmount - calculatedTotal) > 0.01) {
      errors.push(`Order ${o.id} TotalAmount (${o.totalAmount}) does not match calculated total (${calculatedTotal})`);
    }
  });

  if (errors.length > 0) {
    throw new Error(`Validation failed with ${errors.length} errors:\n${errors.join('\n')}`);
  }

  console.log('Validation passed!');
}

module.exports = {
  validateData
};
