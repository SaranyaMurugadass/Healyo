import 'package:flutter/material.dart';

class LabTestScreen extends StatefulWidget {
  const LabTestScreen({super.key});

  @override
  State<LabTestScreen> createState() => _LabTestScreenState();
}

class _LabTestScreenState extends State<LabTestScreen> {
  final List<Map<String, dynamic>> _testCategories = [
    {
      'name': 'Popular Tests',
      'icon': Icons.star,
    },
    {
      'name': 'Health Packages',
      'icon': Icons.medical_services,
    },
    {
      'name': 'Diabetes',
      'icon': Icons.monitor_heart,
    },
    {
      'name': 'Thyroid',
      'icon': Icons.health_and_safety,
    },
    {
      'name': 'COVID-19',
      'icon': Icons.coronavirus,
    },
  ];

  int _selectedCategoryIndex = 0;
  
  final List<Map<String, dynamic>> _labTests = [
    {
      'title': 'Complete Body Checkup',
      'description': 'Comprehensive health analysis with 70+ parameters',
      'price': '₹1999',
      'discountPrice': '₹1499',
      'discount': '25% OFF',
      'timeRequired': '24 hours',
      'homeCollection': true,
      'popular': true,
    },
    {
      'title': 'Blood Glucose Fasting',
      'description': 'Check your blood sugar levels',
      'price': '₹399',
      'discountPrice': '₹299',
      'discount': '25% OFF',
      'timeRequired': '6 hours',
      'homeCollection': true,
      'popular': true,
    },
    {
      'title': 'Blood Pressure Test',
      'description': 'Monitor your blood pressure',
      'price': '₹299',
      'discountPrice': '₹199',
      'discount': '33% OFF',
      'timeRequired': '30 mins',
      'homeCollection': true,
      'popular': true,
    },
    {
      'title': 'Thyroid Profile Test',
      'description': 'T3, T4 & TSH analysis',
      'price': '₹899',
      'discountPrice': '₹699',
      'discount': '22% OFF',
      'timeRequired': '12 hours',
      'homeCollection': true,
      'popular': true,
    },
    {
      'title': 'Liver Function Test',
      'description': 'Complete liver health assessment',
      'price': '₹799',
      'discountPrice': '₹649',
      'discount': '18% OFF',
      'timeRequired': '24 hours',
      'homeCollection': true,
      'popular': false,
    },
    {
      'title': 'Lipid Profile',
      'description': 'Cholesterol levels and heart health',
      'price': '₹599',
      'discountPrice': '₹449',
      'discount': '25% OFF',
      'timeRequired': '12 hours',
      'homeCollection': true,
      'popular': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab Tests'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              // Navigate to cart
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for tests...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
              ),
            ),
          ),
          
          // Categories
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _testCategories.length,
              itemBuilder: (context, index) {
                return _buildCategoryItem(index);
              },
            ),
          ),
          
          // Tests List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _labTests.length,
              itemBuilder: (context, index) {
                // Show only popular tests for the first category
                if (_selectedCategoryIndex == 0 && !_labTests[index]['popular']) {
                  return const SizedBox.shrink();
                }
                return _buildTestItem(_labTests[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(int index) {
    final bool isSelected = _selectedCategoryIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategoryIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Theme.of(context).primaryColor : Colors.grey[300]!,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Theme.of(context).primaryColor.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(
              _testCategories[index]['icon'],
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 22,
            ),
            const SizedBox(width: 8),
            Text(
              _testCategories[index]['name'],
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[800],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestItem(Map<String, dynamic> test) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Discount tag
          if (test['discount'] != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Text(
                test['discount'],
                style: TextStyle(
                  color: Colors.green[800],
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and description
                Text(
                  test['title'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  test['description'],
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Features row
                Row(
                  children: [
                    _featureChip(
                      icon: Icons.timer_outlined,
                      label: test['timeRequired'],
                    ),
                    const SizedBox(width: 12),
                    if (test['homeCollection'])
                      _featureChip(
                        icon: Icons.home_outlined,
                        label: 'Home Collection',
                      ),
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Price and book button
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          test['discountPrice'],
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        Text(
                          test['price'],
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () {
                        // Add to cart functionality
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: const Text('Book Now',
                      style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.info_outline, size: 20),
                      onPressed: () {
                        _showTestDetails(test);
                      },
                      color: Colors.grey[600],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureChip({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: Colors.grey[700],
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[800],
            ),
          ),
        ],
      ),
    );
  }

  void _showTestDetails(Map<String, dynamic> test) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        expand: false,
        builder: (context, scrollController) {
          return SingleChildScrollView(
            controller: scrollController,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with test name
                  Center(
                    child: Container(
                      width: 60,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    test['title'],
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    test['description'],
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[700],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Test details section
                  _buildDetailSection(
                    title: 'Test Details',
                    content: [
                      _buildDetailItem(
                        icon: Icons.science_outlined,
                        title: 'Sample Type',
                        description: 'Blood',
                      ),
                      _buildDetailItem(
                        icon: Icons.access_time,
                        title: 'Report Time',
                        description: test['timeRequired'],
                      ),
                      _buildDetailItem(
                        icon: Icons.food_bank_outlined,
                        title: 'Fasting Required',
                        description: 'Yes, 8-10 hours fasting',
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Lab information
                  _buildDetailSection(
                    title: 'Lab Information',
                    content: [
                      _buildDetailItem(
                        icon: Icons.local_hospital_outlined,
                        title: 'Lab Name',
                        description: 'HealYo Diagnostic Labs',
                      ),
                      _buildDetailItem(
                        icon: Icons.verified_outlined,
                        title: 'Certifications',
                        description: 'NABL, ISO 9001:2015',
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Parameters included
                  Text(
                    'Parameters Included',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _parameterChip('Complete Blood Count'),
                      _parameterChip('Liver Function'),
                      _parameterChip('Kidney Function'),
                      _parameterChip('Lipid Profile'),
                      _parameterChip('Thyroid Function'),
                      _parameterChip('Diabetes Profile'),
                      _parameterChip('Electrolytes'),
                      _parameterChip('Vitamin Levels'),
                    ],
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Price and booking section
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              test['discountPrice'],
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  test['price'],
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.green[100],
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    test['discount'],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.green[800],
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 120,
                          child: ElevatedButton(
                            onPressed: () {
                              // Add to cart functionality
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: const Text('Book Now',
                            style: TextStyle(
                            color: Colors.white,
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
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailSection({
    required String title,
    required List<Widget> content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        ...content,
      ],
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: Colors.grey[700],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _parameterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: Colors.blue[800],
        ),
      ),
    );
  }
}