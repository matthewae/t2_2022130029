import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:t2_2022130029/models/food_item.dart';
import 'package:t2_2022130029/services/cart_service.dart';

class FoodItemDetailDialog extends StatefulWidget {
  final FoodItem foodItem;

  const FoodItemDetailDialog({super.key, required this.foodItem});

  @override
  State<FoodItemDetailDialog> createState() => _FoodItemDetailDialogState();
}

class _FoodItemDetailDialogState extends State<FoodItemDetailDialog> {
  int _quantity = 1;

  void _increaseQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decreaseQuantity() {
    setState(() {
      if (_quantity > 1) {
        _quantity--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('FoodItem DSC: ${widget.foodItem.dsc}'); 
    return AlertDialog(
      backgroundColor: Colors.white, 
      title: Text(widget.foodItem.name),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.foodItem.img,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, size: 200),
            ),
            const SizedBox(height: 16.0),
            Text(
              widget.foodItem.dsc,
              style: const TextStyle(fontSize: 16.0),
            ),
            const SizedBox(height: 16.0),
            Text(
              'Harga: \$${widget.foodItem.price.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle),
                  onPressed: _decreaseQuantity,
                ),
                Text(
                  _quantity.toString(),
                  style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle),
                  onPressed: _increaseQuantity,
                ),
              ],
            ),
          ],
        ),
      ), 
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () {
            Provider.of<CartService>(context, listen: false).addItem(widget.foodItem, quantity: _quantity);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$_quantity ${widget.foodItem.name} ditambahkan ke keranjang!'),
                duration: const Duration(seconds: 2),
              ),
            );
            Navigator.of(context).pop();
          },
          child: const Text('Tambahkan ke Keranjang'),
        ),
      ],
    ); 
  }
}