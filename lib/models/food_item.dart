import 'package:flutter/foundation.dart';

class FoodItem {
  final String id;
  final String img;
  final String name;
  final String dsc;
  final double price;
  final double rate;
  final String country;

  FoodItem({
    required this.id,
    required this.img,
    required this.name,
    required this.dsc,
    required this.price,
    required this.rate,
    required this.country,
  });

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'] as String,
      img: json['img'] as String,
      name: json['name'] as String,
      dsc: json['dsc'] as String,
      price: (json['price'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      country: json['country'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'img': img,
      'name': name,
      'dsc': dsc,
      'price': price,
      'rate': rate,
      'country': country,
    };
  }
}