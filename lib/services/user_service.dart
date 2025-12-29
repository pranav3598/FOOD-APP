import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionPath = 'users';

  // Create a new user document in Firestore
  Future<void> createUser(AppUser user) async {
    await _firestore.collection(_collectionPath).doc(user.uid).set(user.toFirestore());
  }

  // Get a user document from Firestore
  Future<AppUser?> getUser(String uid) async {
    final doc = await _firestore.collection(_collectionPath).doc(uid).get();
    if (doc.exists) {
      return AppUser.fromFirestore(doc.data()!);
    } else {
      return null;
    }
  }
}
