import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';

// Model classes for better type safety
class Medicine {
  final String id;
  final String name;
  final String brandName;
  final String type;
  final String quantity;
  final double price;
  final double discountPrice;
  final bool requiresPrescription;
  final String category;
  final String imageUrl;
  final String description;
  final String expiryDate;
  final String manufacturer;
  int cartQuantity;

  Medicine({
    required this.id,
    required this.name,
    required this.brandName,
    required this.type,
    required this.quantity,
    required this.price,
    required this.discountPrice,
    required this.requiresPrescription,
    required this.category,
    required this.imageUrl,
    required this.description,
    required this.expiryDate,
    required this.manufacturer,
    this.cartQuantity = 0,
  });

  // Helper method to create from JSON
  factory Medicine.fromJson(Map<String, dynamic> json) {
    return Medicine(
      id: json['id'],
      name: json['name'],
      brandName: json['brandName'],
      type: json['type'],
      quantity: json['quantity'],
      price: double.parse(json['price'].replaceAll('₹', '')),
      discountPrice: double.parse(json['discountPrice'].replaceAll('₹', '')),
      requiresPrescription: json['prescription'],
      category: json['category'],
      imageUrl: json['image'],
      description: json['description'] ?? '',
      expiryDate: json['expiryDate'] ?? '',
      manufacturer: json['manufacturer'] ?? '',
    );
  }

  // Helper method to calculate discount percentage
  double get discountPercentage {
    return ((price - discountPrice) / price) * 100;
  }

  // Helper method to check if medicine is expiring soon
  bool get isExpiringSoon {
    if (expiryDate.isEmpty) return false;
    final expiry = DateTime.parse(expiryDate);
    final now = DateTime.now();
    final difference = expiry.difference(now).inDays;
    return difference <= 30; // Expiring in next 30 days
  }
}

class MedicineCategory {
  final String name;
  final IconData icon;

  MedicineCategory({required this.name, required this.icon});
}

// State management using Provider
class MedicineProvider with ChangeNotifier {
  List<Medicine> _medicines = [];
  List<Medicine> _cartItems = [];
  int _selectedCategoryIndex = 0;
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  List<MedicineCategory> categories = [
    MedicineCategory(name: 'All Medicines', icon: Icons.healing),
    MedicineCategory(name: 'Fever & Pain', icon: Icons.thermostat),
    MedicineCategory(name: 'Antibiotics', icon: Icons.medication_liquid),
    MedicineCategory(name: 'Vitamins', icon: Icons.medication),
    MedicineCategory(name: 'Diabetes', icon: Icons.monitor_heart),
    MedicineCategory(name: 'Heart', icon: Icons.favorite),
    MedicineCategory(name: 'Allergy', icon: Icons.air),
    MedicineCategory(name: 'Digestive', icon: Icons.medical_services),
    MedicineCategory(name: 'Skin Care', icon: Icons.face),
  ];

  // Getters
  List<Medicine> get medicines => _medicines;
  List<Medicine> get cartItems =>
      _cartItems.where((item) => item.cartQuantity > 0).toList();
  int get cartItemCount =>
      cartItems.fold(0, (sum, item) => sum + item.cartQuantity);
  int get selectedCategoryIndex => _selectedCategoryIndex;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Initialize with sample data
  MedicineProvider() {
    _initializeMedicines();
  }

  Future<void> _initializeMedicines() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      _medicines = [
        {
          'id': '1',
          'name': 'Paracetamol 500mg',
          'brandName': 'Calpol',
          'type': 'Tablet',
          'quantity': '10 tablets',
          'price': '₹22.50',
          'discountPrice': '₹19.99',
          'prescription': false,
          'category': 'Fever & Pain',
          'image': 'https://example.com/paracetamol.jpg',
          'description': 'For relief from fever and mild to moderate pain',
          'expiryDate': '2025-12-31',
          'manufacturer': 'GlaxoSmithKline',
        },
        {
          'id': '2',
          'name': 'Azithromycin 500mg',
          'brandName': 'Azee',
          'type': 'Tablet',
          'quantity': '5 tablets',
          'price': '₹120.00',
          'discountPrice': '₹99.99',
          'prescription': true,
          'category': 'Antibiotics',
          'image': 'https://example.com/azithromycin.jpg',
          'description': 'Antibiotic for bacterial infections',
          'expiryDate': '2024-06-30',
          'manufacturer': 'Cipla',
        },
        {
          'id': '3',
          'name': 'Vitamin D3 1000IU',
          'brandName': 'D-Rise',
          'type': 'Capsule',
          'quantity': '30 capsules',
          'price': '₹299.00',
          'discountPrice': '₹249.00',
          'prescription': false,
          'category': 'Vitamins',
          'image': 'https://example.com/vitamind.jpg',
          'description': 'Supports bone health and immune system',
          'expiryDate': '2024-12-31',
          'manufacturer': 'Sun Pharma',
        },
      ].map((json) => Medicine.fromJson(json)).toList();

      _error = null;
    } catch (e) {
      _error = 'Failed to load medicines: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filtered medicines based on category and search
  List<Medicine> get filteredMedicines {
    return _medicines.where((medicine) {
      final matchesCategory = _selectedCategoryIndex == 0 ||
          medicine.category == categories[_selectedCategoryIndex].name;
      final matchesSearch = _searchQuery.isEmpty ||
          medicine.name.toLowerCase().contains(_searchQuery) ||
          medicine.brandName.toLowerCase().contains(_searchQuery);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  // Actions
  void setSelectedCategory(int index) {
    _selectedCategoryIndex = index;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  void addToCart(Medicine medicine) {
    try {
      final existingIndex = _medicines.indexWhere((m) => m.id == medicine.id);
      if (existingIndex >= 0) {
        _medicines[existingIndex].cartQuantity++;
        notifyListeners();
      }
    } catch (e) {
      _error = 'Failed to add to cart: ${e.toString()}';
      notifyListeners();
    }
  }

  void removeFromCart(Medicine medicine) {
    try {
      final existingIndex = _medicines.indexWhere((m) => m.id == medicine.id);
      if (existingIndex >= 0 && _medicines[existingIndex].cartQuantity > 0) {
        _medicines[existingIndex].cartQuantity--;
        notifyListeners();
      }
    } catch (e) {
      _error = 'Failed to remove from cart: ${e.toString()}';
      notifyListeners();
    }
  }

  void clearCart() {
    try {
      for (var medicine in _medicines) {
        medicine.cartQuantity = 0;
      }
      notifyListeners();
    } catch (e) {
      _error = 'Failed to clear cart: ${e.toString()}';
      notifyListeners();
    }
  }

  // Add method to calculate total savings
  double get totalSavings {
    return _medicines.fold(0.0, (sum, medicine) {
      return sum +
          ((medicine.price - medicine.discountPrice) * medicine.cartQuantity);
    });
  }

  // Add method to get popular medicines
  List<Medicine> get popularMedicines {
    return _medicines.where((medicine) => medicine.cartQuantity > 0).toList()
      ..sort((a, b) => b.cartQuantity.compareTo(a.cartQuantity));
  }

  // Add method to get recently viewed medicines
  List<Medicine> get recentlyViewed {
    return _medicines.where((medicine) => medicine.cartQuantity > 0).toList()
      ..sort((a, b) => b.cartQuantity.compareTo(a.cartQuantity));
  }
}

// Main Medicine Screen
class MedicineScreen extends StatelessWidget {
  const MedicineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MedicineProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Medicines'),
          actions: const [
            CartButton(),
          ],
        ),
        body: const Column(
          children: [
            SearchBar(),
            PrescriptionUploadCard(),
            CategoriesBar(),
            Expanded(child: MedicineGrid()),
          ],
        ),
      ),
    );
  }
}

// Cart Button Component
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cartItemCount = context
        .select<MedicineProvider, int>((provider) => provider.cartItemCount);

    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined),
          onPressed: () => _navigateToCart(context),
        ),
        if (cartItemCount > 0)
          Positioned(
            top: 6,
            right: 6,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Text(
                '$cartItemCount',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }

  void _navigateToCart(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context, listen: false);
    if (provider.cartItemCount == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your cart is empty')),
      );
      return;
    }
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => const CartScreen()));
  }
}

// Search Bar Component
class SearchBar extends StatelessWidget {
  const SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search medicines...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[100],
          contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
        ),
        onChanged: provider.setSearchQuery,
      ),
    );
  }
}

// Prescription Upload Card Component
class PrescriptionUploadCard extends StatelessWidget {
  const PrescriptionUploadCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.blue.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(
              Icons.upload_file,
              color: Theme.of(context).primaryColor,
              size: 36,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upload Prescription',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Upload your prescription to order medicines that require one',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: () => _uploadPrescription(context),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Theme.of(context).primaryColor),
              ),
              child: Text(
                'Upload',
                style: TextStyle(color: Theme.of(context).primaryColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _uploadPrescription(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Upload Prescription'),
        content: const Text('Choose prescription upload method:'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement actual image picker
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Prescription uploaded')),
              );
            },
            child: const Text('UPLOAD'),
          ),
        ],
      ),
    );
  }
}

// Categories Bar Component
class CategoriesBar extends StatelessWidget {
  const CategoriesBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);

    return Column(
      children: [
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: provider.categories.length,
            itemBuilder: (context, index) {
              return CategoryItem(
                category: provider.categories[index],
                isSelected: index == provider.selectedCategoryIndex,
                onTap: () => provider.setSelectedCategory(index),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}

// Category Item Component
class CategoryItem extends StatelessWidget {
  final MedicineCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).primaryColor : Colors.grey[100],
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              category.icon,
              color: isSelected ? Colors.white : Colors.grey[700],
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              category.name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? Colors.white : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Medicine Grid Component
class MedicineGrid extends StatelessWidget {
  const MedicineGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);
    final medicines = provider.filteredMedicines;

    if (medicines.isEmpty) {
      return const EmptyState();
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: medicines.length,
        itemBuilder: (context, index) {
          return MedicineCard(medicine: medicines[index]);
        },
      ),
    );
  }
}

// Medicine Card Component
class MedicineCard extends StatelessWidget {
  final Medicine medicine;

  const MedicineCard({super.key, required this.medicine});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);
    final isInCart = medicine.cartQuantity > 0;
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: CachedNetworkImage(
                  imageUrl: medicine.imageUrl,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) => Center(
                    child: Icon(
                      Icons.medication,
                      size: 40,
                      color: Colors.grey[400],
                    ),
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              if (medicine.requiresPrescription)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Rx',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              if (medicine.isExpiringSoon)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Expiring Soon',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${medicine.discountPercentage.toStringAsFixed(0)}% OFF',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medicine.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  medicine.brandName,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${medicine.type} • ${medicine.quantity}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      '₹${medicine.discountPrice.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: theme.primaryColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '₹${medicine.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        decoration: TextDecoration.lineThrough,
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (isInCart) {
                        provider.removeFromCart(medicine);
                      } else {
                        provider.addToCart(medicine);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      elevation: 0,
                      backgroundColor:
                          isInCart ? Colors.green : theme.primaryColor,
                    ),
                    child: Text(
                      isInCart ? 'ADDED (${medicine.cartQuantity})' : 'ADD',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Empty State Component
class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No medicines found',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey[700],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try a different search or category',
            style: TextStyle(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}

// Cart Screen (simplified version)
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);
    final cartItems = provider.cartItems;
    final totalAmount = cartItems.fold(
      0.0,
      (sum, item) => sum + (item.discountPrice * item.cartQuantity),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
      ),
      body: Column(
        children: [
          Expanded(
            child: cartItems.isEmpty
                ? const Center(
                    child: Text('Your cart is empty'),
                  )
                : ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return ListTile(
                        leading: CachedNetworkImage(
                          imageUrl: item.imageUrl,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              const CircularProgressIndicator(),
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.error),
                        ),
                        title: Text(item.name),
                        subtitle:
                            Text('₹${item.discountPrice.toStringAsFixed(2)}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () => provider.removeFromCart(item),
                            ),
                            Text('${item.cartQuantity}'),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () => provider.addToCart(item),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          if (cartItems.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Savings:'),
                      Text(
                        '₹${provider.totalSavings.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total:'),
                      Text(
                        '₹${totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        try {
                          provider.clearCart();
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Order placed successfully!')),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Failed to place order. Please try again.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      child: const Text('PLACE ORDER'),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
