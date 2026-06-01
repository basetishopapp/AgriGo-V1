import 'package:cloud_firestore/cloud_firestore.dart';

enum OrderStatus { pending, accepted, delivering, completed }

extension OrderStatusX on OrderStatus {
  String get name => toString().split('.').last;
  static OrderStatus fromString(String value) =>
      OrderStatus.values.firstWhere((e) => e.name == value);
}

class Order {
  final String id;
  final String buyerId;
  final String productId;
  final int quantity;
  final OrderStatus status;
  final double total;
  final Timestamp createdAt;

  Order({
    required this.id,
    required this.buyerId,
    required this.productId,
    required this.quantity,
    required this.status,
    required this.total,
    required this.createdAt,
  });

  factory Order.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Order(
      id: doc.id,
      buyerId: data['buyerId'] as String,
      productId: data['productId'] as String,
      quantity: data['quantity'] as int,
      status: OrderStatusX.fromString(data['status'] as String),
      total: (data['total'] as num).toDouble(),
      createdAt: data['createdAt'] as Timestamp,
    );
  }

  Map<String, dynamic> toJson() => {
        'buyerId': buyerId,
        'productId': productId,
        'quantity': quantity,
        'status': status.name,
        'total': total,
        'createdAt': createdAt,
      };
}
