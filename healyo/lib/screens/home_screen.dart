import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lab_test_provider.dart';
import '../models/lab_test_model.dart';
import '../widgets/category_chip.dart';
import '../widgets/custom_search_bar.dart';
import '../routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HealYO'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, Routes.profile);
            },
          ),
        ],
      ),
      body: Consumer<LabTestProvider>(
        builder: (context, labTestProvider, child) {
          final tests = labTestProvider.filteredTests;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomSearchBar(
                  onChanged: (value) {
                    labTestProvider.searchTests(value);
                  },
                ),
              ),
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    CategoryChip(
                      label: 'All',
                      isSelected: labTestProvider.selectedCategory == 'All',
                      onTap: () => labTestProvider.setCategory('All'),
                    ),
                    const SizedBox(width: 8),
                    CategoryChip(
                      label: 'Blood Tests',
                      isSelected:
                          labTestProvider.selectedCategory == 'Blood Tests',
                      onTap: () => labTestProvider.setCategory('Blood Tests'),
                    ),
                    const SizedBox(width: 8),
                    CategoryChip(
                      label: 'Urine Tests',
                      isSelected:
                          labTestProvider.selectedCategory == 'Urine Tests',
                      onTap: () => labTestProvider.setCategory('Urine Tests'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: tests.isEmpty
                    ? const Center(child: Text('No tests found'))
                    : ListView.builder(
                        itemCount: tests.length,
                        itemBuilder: (context, index) {
                          final test = tests[index];
                          return ListTile(
                            title: Text(test.name),
                            subtitle: Text(test.category),
                            onTap: () {
                              Navigator.pushNamed(
                                  context, Routes.labTestDetails,
                                  arguments: test);
                            },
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
