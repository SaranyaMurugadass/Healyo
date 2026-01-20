import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lab_test_provider.dart';
import '../models/lab_test_model.dart';
import '../widgets/lab_test_card.dart';
import '../widgets/category_chip.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/cart_bottom_sheet.dart';

class LabTestScreen extends StatefulWidget {
  const LabTestScreen({Key? key}) : super(key: key);

  @override
  State<LabTestScreen> createState() => _LabTestScreenState();
}

class _LabTestScreenState extends State<LabTestScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Fetch lab tests when screen loads
    Future.microtask(() => context.read<LabTestProvider>().fetchLabTests());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab Tests'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) => const CartBottomSheet(),
                  );
                },
              ),
              Consumer<LabTestProvider>(
                builder: (context, provider, child) {
                  final cartCount = provider.getCartItems().length;
                  if (cartCount == 0) return const SizedBox();
                  return Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        cartCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      body: Consumer<LabTestProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomSearchBar(
                  controller: _searchController,
                  onChanged: provider.setSearchQuery,
                ),
              ),

              // Categories
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  children: [
                    CategoryChip(
                      label: 'All',
                      isSelected: provider.selectedCategory == 'All',
                      onTap: () => provider.setSelectedCategory('All'),
                    ),
                    const SizedBox(width: 8),
                    CategoryChip(
                      label: 'Health Packages',
                      isSelected:
                          provider.selectedCategory == 'Health Packages',
                      onTap: () =>
                          provider.setSelectedCategory('Health Packages'),
                    ),
                    const SizedBox(width: 8),
                    CategoryChip(
                      label: 'Diabetes',
                      isSelected: provider.selectedCategory == 'Diabetes',
                      onTap: () => provider.setSelectedCategory('Diabetes'),
                    ),
                    const SizedBox(width: 8),
                    CategoryChip(
                      label: 'Thyroid',
                      isSelected: provider.selectedCategory == 'Thyroid',
                      onTap: () => provider.setSelectedCategory('Thyroid'),
                    ),
                    const SizedBox(width: 8),
                    CategoryChip(
                      label: 'COVID-19',
                      isSelected: provider.selectedCategory == 'COVID-19',
                      onTap: () => provider.setSelectedCategory('COVID-19'),
                    ),
                    const SizedBox(width: 8),
                    CategoryChip(
                      label: 'Blood Tests',
                      isSelected: provider.selectedCategory == 'Blood Tests',
                      onTap: () => provider.setSelectedCategory('Blood Tests'),
                    ),
                  ],
                ),
              ),

              // Lab Tests List
              Expanded(
                child: provider.filteredTests.isEmpty
                    ? const Center(
                        child: Text('No tests found'),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16.0),
                        itemCount: provider.filteredTests.length,
                        itemBuilder: (context, index) {
                          final test = provider.filteredTests[index];
                          return LabTestCard(
                            test: test,
                            onAddToCart: () => provider.addToCart(test),
                            onRemoveFromCart: () =>
                                provider.removeFromCart(test),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
