import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final UserService _userService = UserService();

  User? _firebaseUser;
  AppUser? _appUser;

  AuthProvider() {
    _auth.authStateChanges().listen(_onAuthStateChanged);
  }

  // Getters
  bool get isAuthenticated => _firebaseUser != null;
  String? get userId => _firebaseUser?.uid;
  bool get isAdmin => _appUser?.role == 'admin';

  // Authentication state change listener
  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _firebaseUser = null;
      _appUser = null;
    } else {
      _firebaseUser = firebaseUser;
      _appUser = await _userService.getUser(firebaseUser.uid);
    }
    notifyListeners();
  }

  // Login
  Future<void> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      // In a real app, you'd want to show a user-friendly error
      print('Login Error: $e');
      rethrow; // Rethrow so the UI can handle it
    }
  }

  // Sign Up
  Future<void> signUp(String email, String password) async {
    try {
      // 1. Create user in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      _firebaseUser = userCredential.user;

      if (_firebaseUser != null) {
        // 2. Create our own user document in Firestore
        final newUser = AppUser(
          uid: _firebaseUser!.uid,
          email: _firebaseUser!.email!,
          role: 'customer', // Default role
        );
        await _userService.createUser(newUser);
        _appUser = newUser;
        notifyListeners();
      }
    } catch (e) {
      print('Sign Up Error: $e');
      rethrow;
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }
}
