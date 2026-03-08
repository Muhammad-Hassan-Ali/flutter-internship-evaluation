import 'dart:convert';

void runDay1() {      // Main Class --> Calling Functions & Printing Output (Have Json-String)
  print("---- Day 1: Orders Summary ----");

  String jsonString = '''
  [
    {"id": 1, "customerName": "Hassan", "items": ["Charger", "Keybord"], "total": 3500},
    {"id": 2, "customerName": "Abdullah", "items": [], "total": 2300},
    {"id": 3, "customerName": "Haseeb", "items": ["Laptop"], "total": -100000},
    {"id": 4, "customerName": "Hassan", "items": ["Mouse"], "total": 2000}
  ]
  ''';

  List<Order> orders = parseOrders(jsonString); // Parsing Function

  List<Order> validOrders = validateOrders(orders); // Validation Function


  print("Valid Orders Count: ${validOrders.length}");
  print("Total Revenue: ${calculateTotalRevenue(validOrders)}");
  print("Unique Customers: ${getUniqueCustomers(validOrders)}");

  print("\n---- Even/Odd Counter ----");

  print(countEvenOdd([1, 2, 3, 4, 5]));
  print(countEvenOdd([10, 15, 20, 25]));
}


// First, Creating the Order Class for Json-String
class Order {
  final int id;
  final String customerName;
  final List<String> items;
  final double total;

  Order({   // Constructor
    required this.id,
    required this.customerName,
    required this.items,
    required this.total,
  });

  // Learned New Concept --> Factory Constructor
  // Factory Constructor for parsing JSON data into Order objects
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      customerName: json['customerName'],
      items: List<String>.from(json['items']),
      total: (json['total'] as num).toDouble(),
    );
  }
}

//
List<Order> parseOrders(String jsonString) {
  try { // Decoding JSON-String, jsonDecode() is a built-in function in Dart.
    List<dynamic> decoded = jsonDecode(jsonString);

    return decoded
        .map((orderJson) => Order.fromJson(orderJson))
        .toList();
  } catch (e) {
    print("Parsing Error: $e");
    return [];
  }
}


List<Order> validateOrders(List<Order> orders) {
  return orders.where((order) {
    return order.items.isNotEmpty && order.total > 0;
  }).toList();
}


double calculateTotalRevenue(List<Order> orders) {
  double sum = 0;

  for (var order in orders) {
    sum += order.total;
  }

  return sum;
}


Set<String> getUniqueCustomers(List<Order> orders) {
  Set<String> customers = {};

  for (var order in orders) {
    customers.add(order.customerName);
  }

  return customers;
}


Map<String, int> countEvenOdd(List<int> numbers) {
  int even = 0;
  int odd = 0;

  for (var number in numbers) {
    if (number % 2 == 0) {
      even++;
    } else {
      odd++;
    }
  }

  return {
    "even": even,
    "odd": odd,
  };
}