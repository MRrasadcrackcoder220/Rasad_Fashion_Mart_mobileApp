class OrderItemData {
  final String title;
  final String price;
  final String imagePath;
  final String date;
  final String id;
  final String status;
  int quantity;

  OrderItemData({
    required this.title,
    required this.price,
    required this.imagePath,
    this.date = '',
    this.id = '',
    this.status = 'Processing',
    this.quantity = 1,
  });
}

class GlobalState {
  static List<OrderItemData> cartItems = [];
  static List<OrderItemData> orderHistory = [];
}
