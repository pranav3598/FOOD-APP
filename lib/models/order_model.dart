import 'package:cloud_firestore/cloud_firestore.dart';

class Order {
  final String id;
  final String userId;
  final List<Map<String, dynamic>> items;
  final double totalPrice;
  final Timestamp orderDate;
  final String status;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.orderDate,
    this.status = 'pending',
  });

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'items': items,
      'totalPrice': totalPrice,
      'orderDate': orderDate,
      'status': status,
    };
  }
}
