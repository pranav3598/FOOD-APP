import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart' as order_model;

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionPath = 'orders';

  Future<void> placeOrder(order_model.Order order) async {
    await _firestore.collection(_collectionPath).add(order.toFirestore());
  }
}
