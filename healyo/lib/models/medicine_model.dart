// lib/models/medicine_model.dart
class Medicine {
  final String id;
  final String name;
  final double price;

  Medicine({required this.id, required this.name, required this.price});

  factory Medicine.fromFirestore(Map<String, dynamic> data) {
    return Medicine(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      price: data['price']?.toDouble() ?? 0.0,
    );
  }
}