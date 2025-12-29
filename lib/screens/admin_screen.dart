import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/food_item.dart';
import '../services/food_service.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final FoodService _foodService = FoodService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'View Orders', icon: Icon(Icons.receipt_long)),
            Tab(text: 'Manage Menu', icon: Icon(Icons.restaurant_menu)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrdersView(),
          _buildMenuView(),
        ],
      ),
    );
  }

  // View Orders Tab
  Widget _buildOrdersView() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('orders').orderBy('orderDate', descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No orders found.'));
        }

        return ListView.builder(
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            final orderData = doc.data() as Map<String, dynamic>;

            return ExpansionTile(
              title: Text('Order ID: ${doc.id}'),
              subtitle: Text('User: ${orderData['userId']} - Total: \$${orderData['totalPrice'].toStringAsFixed(2)}'),
              children: (orderData['items'] as List<dynamic>).map<Widget>((item) {
                return ListTile(
                  title: Text(item['name']),
                  subtitle: Text('Quantity: ${item['quantity']}'),
                  trailing: Text('\$${item['price'].toStringAsFixed(2)}'),
                );
              }).toList(),
            );
          },
        );
      },
    );
  }

  // Manage Menu Tab
  Widget _buildMenuView() {
    return StreamBuilder<List<FoodItem>>(
      stream: _foodService.getItems(), // Get all items
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No food items found.'));
        }

        final items = snapshot.data!;

        return ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return SwitchListTile(
              title: Text(item.name),
              subtitle: Text('\$${item.price.toStringAsFixed(2)}'),
              value: item.isAvailable,
              onChanged: (bool value) {
                _foodService.updateAvailability(item.id, value);
              },
              secondary: CircleAvatar(
                backgroundImage: NetworkImage(item.imageUrl),
              ),
            );
          },
        );
      },
    );
  }
}
