import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/food_item.dart';

class FoodService {
  static const String baseUrl = 'https://free-food-menus-api-two.vercel.app';

  Future<List<FoodItem>> fetchFoodItems() async {
    final response = await http.get(Uri.parse('$baseUrl/burgers'));

    if (response.statusCode == 200) {
      Iterable l = json.decode(response.body);
      return List<FoodItem>.from(l.map((model) => FoodItem.fromJson(model)));
    } else {
      throw Exception('Failed to load food items');
    }
  }
}