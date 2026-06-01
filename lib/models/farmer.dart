// lib/models/farmer.dart
class Farmer {
  final String id;
  final String name;
  final String location;
  final List<String> crops;

  Farmer({required this.id, required this.name, required this.location, required this.crops});

  factory Farmer.fromJson(Map<String, dynamic> json) {
    return Farmer(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      crops: List<String>.from(json['crops'] ?? []),
    );
  }
}
