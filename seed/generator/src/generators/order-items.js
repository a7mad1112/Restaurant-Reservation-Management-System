function generateOrderItems(faker, count, ordersData, menuItemsData) {
  const data = [];
  const rows = [];
  
  // Group menu items by restaurant for fast lookup
  const menuItemsByRestaurant = new Map();
  menuItemsData.forEach(mi => {
    if (!menuItemsByRestaurant.has(mi.restaurantId)) {
      menuItemsByRestaurant.set(mi.restaurantId, []);
    }
    menuItemsByRestaurant.get(mi.restaurantId).push(mi);
  });

  let currentId = 1;

  ordersData.forEach(order => {
    const availableItems = menuItemsByRestaurant.get(order.restaurantId);
    if (!availableItems || availableItems.length < 3) {
      throw new Error(`Not enough menu items for restaurant ${order.restaurantId} to create 3 unique items`);
    }

    // Pick 3 unique items
    const selectedItems = faker.helpers.arrayElements(availableItems, 3);
    
    let orderTotal = 0;

    selectedItems.forEach(item => {
      const quantity = faker.number.int({ min: 1, max: 5 });
      
      data.push({
        id: currentId,
        orderId: order.id,
        itemId: item.id,
        quantity
      });

      rows.push([
        order.id,
        item.id,
        quantity
      ]);

      orderTotal += item.price * quantity;
      currentId++;
    });

    order.totalAmount = orderTotal;
  });

  return { data, rows };
}

module.exports = { generateOrderItems };
