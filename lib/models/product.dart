import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final String farmerId;
  final String category;
  final int stock;
  final Timestamp createdAt;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.farmerId,
    required this.category,
    required this.stock,
    required this.createdAt,
  });

  factory Product.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: data['name'] as String,
      price: (data['price'] as num).toDouble(),
      description: data['description'] as String,
      imageUrl: data['imageUrl'] as String,
      farmerId: data['farmerId'] as String,
      category: data['category'] as String,
      stock: data['stock'] as int,
      createdAt: data['createdAt'] as Timestamp,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'price': price,
        'description': description,
        'imageUrl': imageUrl,
        'farmerId': farmerId,
        'category': category,
        'stock': stock,
        'createdAt': createdAt,
      };
}
