import 'dart:async';
import 'dart:math';

class Order {
  final int orderId;
  final String restaurantName;
  final String? deliveryDriverName;

  Order({required this.orderId, required this.restaurantName, this.deliveryDriverName});

  @override
  String toString() {
    return 'Order(id: $orderId, restaurant: $restaurantName, driver: ${deliveryDriverName ?? 'Assigning...'})';
  }
}

Future<Order?> fetchOrderDetails(int orderId) async {
  print('Fetching details for order #$orderId...');
  await Future.delayed(Duration(seconds: 1));
  final random = Random().nextInt(10);
  
  if (random < 2) {
    throw Exception('Failed to connect to the restaurant server (Simulated Error).');
  } else if (random < 4) {
    return null;
  }
  
  if (orderId == 101) {
    return Order(orderId: 101, restaurantName: 'Pizza Palace', deliveryDriverName: 'Mike');
  } else {
    return Order(orderId: orderId, restaurantName: 'Burger Joint');
  }
}

void main() async {
  print('--- Food Delivery API Example ---');
  
  List<int> orderIdsToTrack = [101, 102, 103];
  
  for (int orderId in orderIdsToTrack) {
    try {
      Order? order = await fetchOrderDetails(orderId);
      
      if (order != null) {
        print('Success: Fetched ${order.toString()}');
      } else {
        print('Not Found: Order #$orderId does not exist or was cancelled (Returned null).');
      }
    } catch (e) {
      print('Error Occurred: $e');
    }
    print('-------------------------');
  }
  
  print('Finished fetching order details.');
}
