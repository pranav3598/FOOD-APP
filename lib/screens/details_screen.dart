import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/food_item.dart';
import '../services/food_service.dart';
import '../providers/cart_provider.dart';

class DetailsScreen extends StatelessWidget {
  final String id;

  const DetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final foodService = FoodService();

    return FutureBuilder<FoodItem?>(
      future: foodService.getItemById(id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Something went wrong!')),
          );
        }
        if (!snapshot.hasData || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Not Found')),
            body: const Center(child: Text('Food item not found.')),
          );
        }

        final foodItem = snapshot.data!;
        return Scaffold(
          appBar: AppBar(title: Text(foodItem.name)),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Image.network(foodItem.imageUrl, fit: BoxFit.cover, height: 300, width: double.infinity),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(foodItem.name, style: Theme.of(context).textTheme.displayLarge),
                      const SizedBox(height: 10),
                      Text(foodItem.description, style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 20),
                      Text('\$${foodItem.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Provider.of<CartProvider>(context, listen: false).addItem(foodItem);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to cart!'), duration: Duration(seconds: 1)),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          shape: const StadiumBorder(),
                        ),
                        child: const Text('Add to Cart'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
