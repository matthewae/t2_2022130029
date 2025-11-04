import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:t2_2022130029/models/food_item.dart';
import 'package:t2_2022130029/services/food_service.dart';
import 'package:t2_2022130029/services/cart_service.dart';
import 'package:t2_2022130029/widgets/food_item_detail_dialog.dart';

class FoodItemListWidget extends StatefulWidget {
  const FoodItemListWidget({super.key});

  @override
  State<FoodItemListWidget> createState() => _FoodItemListWidgetState();
}

class _FoodItemListWidgetState extends State<FoodItemListWidget> {
  late Future<List<FoodItem>> _foodItemsFuture;
  final TextEditingController _searchController = TextEditingController();
  List<FoodItem> _foodItems = [];
  List<FoodItem> _filteredFoodItems = [];

  @override
  void initState() {
    super.initState();
    _foodItemsFuture = FoodService().fetchFoodItems();
    _foodItemsFuture.then((items) {
      setState(() {
        _foodItems = items;
        _filteredFoodItems = items;
      });
    });
    _searchController.addListener(_filterFoodItems);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterFoodItems() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredFoodItems = _foodItems.where((item) {
        return item.name.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              labelText: 'Cari Makanan',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<FoodItem>>(
            future: _foodItemsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('Tidak ada makanan yang tersedia.'));
              } else {
                return ListView.builder(
                  itemCount: _filteredFoodItems.length,
                  itemBuilder: (context, index) {
                    final foodItem = _filteredFoodItems[index];
                    return GestureDetector(
                      onTap: () {
                        Provider.of<CartService>(context, listen: false).addItem(foodItem, quantity: 1);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${foodItem.name} ditambahkan ke keranjang!'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Card(
                        margin: const EdgeInsets.all(8.0),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.network(
                                foodItem.img,
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.broken_image),
                              ),
                              const SizedBox(height: 8.0),
                              Text(
                                foodItem.name,
                                style: const TextStyle(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4.0),
                              const SizedBox(height: 4.0),
                              Text(
                                '\$${foodItem.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ],
    );
  }
}