class LabTest {
  final String id;
  final String name;
  final String description;
  final double price;
  final double discountPrice;
  final String timeRequired;
  final bool homeCollection;
  final bool popular;
  final String category;
  final String sampleType;
  final String fastingRequired;
  final List<String> parameters;
  final String labName;
  final List<String> certifications;
  int cartQuantity;

  LabTest({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPrice,
    required this.timeRequired,
    required this.homeCollection,
    required this.popular,
    required this.category,
    required this.sampleType,
    required this.fastingRequired,
    required this.parameters,
    required this.labName,
    required this.certifications,
    this.cartQuantity = 0,
  });

  // Helper method to calculate discount percentage
  double get discountPercentage {
    return ((price - discountPrice) / price) * 100;
  }

  // Helper method to create from JSON
  factory LabTest.fromJson(Map<String, dynamic> json) {
    return LabTest(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: double.parse(json['price'].toString().replaceAll('₹', '')),
      discountPrice:
          double.parse(json['discountPrice'].toString().replaceAll('₹', '')),
      timeRequired: json['timeRequired'],
      homeCollection: json['homeCollection'],
      popular: json['popular'],
      category: json['category'],
      sampleType: json['sampleType'],
      fastingRequired: json['fastingRequired'],
      parameters: List<String>.from(json['parameters']),
      labName: json['labName'],
      certifications: List<String>.from(json['certifications']),
    );
  }

  // Create LabTest from Firestore document
  factory LabTest.fromFirestore(Map<String, dynamic> data) {
    return LabTest(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      discountPrice: (data['discountPrice'] ?? 0.0).toDouble(),
      timeRequired: data['timeRequired'] ?? '',
      homeCollection: data['homeCollection'] ?? false,
      popular: data['popular'] ?? false,
      category: data['category'] ?? '',
      sampleType: data['sampleType'] ?? '',
      fastingRequired: data['fastingRequired'] ?? '',
      parameters: List<String>.from(data['parameters'] ?? []),
      labName: data['labName'] ?? '',
      certifications: List<String>.from(data['certifications'] ?? []),
      cartQuantity: 0,
    );
  }

  // Convert LabTest to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discountPrice': discountPrice,
      'timeRequired': timeRequired,
      'homeCollection': homeCollection,
      'popular': popular,
      'category': category,
      'sampleType': sampleType,
      'fastingRequired': fastingRequired,
      'parameters': parameters,
      'labName': labName,
      'certifications': certifications,
    };
  }
}
