import 'dart:convert';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/firebase_options.dart';

void main() async {
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestore = FirebaseFirestore.instance;
  final file = File('food_items.json');

  if (!await file.exists()) {
    print('food_items.json not found!');
    return;
  }

  final content = await file.readAsString();
  final List<dynamic> foodItems = jsonDecode(content);

  final collection = firestore.collection('food_items');

  for (var item in foodItems) {
    await collection.add(item);
  }

  print('Data uploaded successfully!');
}
