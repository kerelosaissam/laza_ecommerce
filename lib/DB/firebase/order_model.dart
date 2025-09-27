class Order {
  final String orderId;
  final String userId;
  final String userEmail;
  final List<OrderItem> items;
  final double total;
  final DateTime orderDate;
  final String status;

  Order({
    required this.orderId,
    required this.userId,
    required this.userEmail,
    required this.items,
    required this.total,
    required this.orderDate,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'userId': userId,
      'userEmail': userEmail,
      'items': items.map((item) => item.toMap()).toList(),
      'total': total,
      'orderDate': orderDate.toIso8601String(),
      'status': status,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      orderId: map['orderId'],
      userId: map['userId'] ?? '',
      userEmail: map['userEmail'],
      items: (map['items'] as List).map((item) => OrderItem.fromMap(item)).toList(),
      total: map['total'].toDouble(),
      orderDate: DateTime.parse(map['orderDate']),
      status: map['status'],
    );
  }
}

class OrderItem {
  final int productId;
  final String productTitle;
  final String productImage;
  final double price;
  final int quantity;

  OrderItem({
    required this.productId,
    required this.productTitle,
    required this.productImage,
    required this.price,
    required this.quantity,
  });

  double get total => price * quantity;

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productTitle': productTitle,
      'productImage': productImage,
      'price': price,
      'quantity': quantity,
    };
  }

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      productId: map['productId'],
      productTitle: map['productTitle'],
      productImage: map['productImage'],
      price: map['price'],
      quantity: map['quantity'],
    );
  }
}
