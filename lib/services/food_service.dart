import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/food_item.dart';

class FoodService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionPath = 'food_items';

  // Get all food items
  Stream<List<FoodItem>> getItems() {
    return _firestore.collection(_collectionPath).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => FoodItem.fromFirestore(doc)).toList();
    });
  }
  
  // Get only available food items
  Stream<List<FoodItem>> getAvailableItems() {
    return _firestore
        .collection(_collectionPath)
        .where('isAvailable', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => FoodItem.fromFirestore(doc)).toList();
    });
  }

  // Get a single food item by its ID
  Future<FoodItem?> getItemById(String id) async {
    final doc = await _firestore.collection(_collectionPath).doc(id).get();
    if (doc.exists) {
      return FoodItem.fromFirestore(doc);
    }
    return null;
  }

  // Update a food item's availability
  Future<void> updateAvailability(String id, bool isAvailable) async {
    await _firestore.collection(_collectionPath).doc(id).update({
      'isAvailable': isAvailable,
    });
  }
}
