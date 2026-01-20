import 'package:flutter/material.dart';

class AwarenessScreen extends StatefulWidget {
  const AwarenessScreen({super.key});

  @override
  State<AwarenessScreen> createState() => _AwarenessScreenState();
}

class _AwarenessScreenState extends State<AwarenessScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final List<Map<String, dynamic>> _awarenessPosts = [
    {
      'title': 'COVID-19 Prevention Guidelines',
      'summary': 'Stay updated with the latest prevention measures',
      'image': 'assets/images/covid.jpg',
      'type': 'COVID-19',
      'date': 'Feb 15, 2025',
      'content': '''
# COVID-19 Prevention Guidelines

The Ministry of Health recommends the following guidelines to prevent the spread of COVID-19:

## Vaccination
- Complete your primary vaccination series
- Get booster doses as recommended

## Preventive Measures
- Wear a mask in crowded places
- Maintain physical distance when possible
- Wash hands frequently with soap and water
- Use hand sanitizer with at least 60% alcohol
- Cover coughs and sneezes with a tissue or your elbow

## If You Have Symptoms
- Stay home if you feel unwell
- Get tested if you have symptoms
- Follow isolation guidelines if you test positive

Remember, these precautions help protect not only you but also vulnerable members of our community.
      '''
    },
    {
      'title': 'Mental Health Awareness Month',
      'summary': 'Understanding the importance of mental wellbeing',
      'image': 'assets/images/mental_health.jpg',
      'type': 'Mental Health',
      'date': 'Jan 10, 2025',
      'content': '''
# Mental Health Matters: Breaking the Stigma

Mental health is an essential component of our overall wellbeing. This Mental Health Awareness Month, we focus on breaking stigmas and supporting each other.

## Common Mental Health Conditions
- Depression
- Anxiety disorders
- Post-traumatic stress disorder (PTSD)
- Bipolar disorder

## Warning Signs
- Persistent sadness or irritability
- Excessive fears or worries
- Extreme mood changes
- Withdrawal from social activities
- Significant changes in eating or sleeping patterns

## How You Can Help
- Check in with friends and family
- Listen without judgment
- Encourage seeking professional help when needed
- Educate yourself about mental health conditions

Remember: Seeking help is a sign of strength, not weakness. If you're struggling, reach out to a mental health professional.
      '''
    },
    {
      'title': 'Understanding Diabetes Risk Factors',
      'summary': 'Learn about type 2 diabetes prevention',
      'image': 'assets/images/diabetes.jpg',
      'type': 'Chronic Disease',
      'date': 'Jan 28, 2025',
      'content': '''
# Understanding Type 2 Diabetes

Type 2 diabetes is a chronic condition that affects how your body metabolizes sugar. With early detection and proper management, people with diabetes can live healthy lives.

## Risk Factors
- Being overweight or obese
- Physical inactivity
- Family history of diabetes
- Age (risk increases after 45)
- History of gestational diabetes
- Prediabetes

## Prevention Strategies
- Maintain a healthy weight
- Exercise regularly (at least 150 minutes per week)
- Eat a balanced diet rich in vegetables, fruits, and whole grains
- Limit refined carbohydrates and added sugars
- Regular health check-ups to monitor blood glucose levels

## Warning Signs
- Increased thirst and urination
- Fatigue
- Blurred vision
- Slow-healing sores
- Unexplained weight loss

Early detection through regular screening is crucial for those with risk factors.
      '''
    },
    {
      'title': 'World AIDS Day: Know Your Status',
      'summary': 'Importance of HIV testing and prevention',
      'image': 'assets/images/aids.jpg',
      'type': 'Infectious Disease',
      'date': 'Dec 1, 2024',
      'content': '''
# World AIDS Day: Facts About HIV

HIV (Human Immunodeficiency Virus) is a virus that attacks the body's immune system. With proper treatment, people with HIV can live long, healthy lives.

## Transmission
HIV can be transmitted through:
- Unprotected sexual contact with someone who has HIV
- Sharing needles or syringes
- From mother to child during pregnancy, birth, or breastfeeding (without medical intervention)

HIV is NOT transmitted through:
- Casual contact like hugging or shaking hands
- Mosquitoes or insect bites
- Sharing food or drinks

## Prevention
- Use condoms consistently and correctly
- PrEP (pre-exposure prophylaxis) for people at high risk
- Regular testing, especially if you're sexually active
- Treatment for people living with HIV (treatment as prevention)

## Testing
- Everyone between ages 13-64 should get tested at least once
- Those with risk factors should get tested more frequently
- Many testing options are available including home test kits

Remember: Knowing your status empowers you to take control of your health.
      '''
    },
    {
      'title': 'Heart Health: Know Your Numbers',
      'summary': 'Understanding key indicators for cardiovascular health',
      'image': 'assets/images/heart.jpg',
      'type': 'Heart Health',
      'date': 'Feb 5, 2025',
      'content': '''
# Know Your Heart Health Numbers

Cardiovascular disease remains the leading cause of death globally. Understanding and monitoring your key health indicators can help prevent heart problems.

## Five Key Numbers to Monitor

### 1. Blood Pressure
- Ideal: Less than 120/80 mm Hg
- Elevated: 120-129/less than 80 mm Hg
- Hypertension Stage 1: 130-139/80-89 mm Hg
- Hypertension Stage 2: 140+/90+ mm Hg

### 2. Cholesterol Levels
- Total Cholesterol: Less than 200 mg/dL
- LDL ("bad" cholesterol): Less than 100 mg/dL
- HDL ("good" cholesterol): 60 mg/dL or higher
- Triglycerides: Less than 150 mg/dL

### 3. Blood Sugar
- Fasting blood glucose: Less than 100 mg/dL
- A1C: Below 5.7%

### 4. Body Mass Index (BMI)
- Healthy weight: 18.5 to 24.9

### 5. Waist Circumference
- Men: Less than 40 inches
- Women: Less than 35 inches

## Heart-Healthy Habits
- Physical activity (150+ minutes/week)
- Balanced diet rich in fruits, vegetables, whole grains, and lean proteins
- Limited sodium, saturated fats, and added sugars
- No smoking
- Moderate alcohol consumption, if any
- Stress management
- Adequate sleep (7-9 hours)

Talk to your healthcare provider about how often you should check these numbers based on your age and risk factors.
      '''
    },
  ];

  final List<String> _categories = [
    'All',
    'COVID-19',
    'Mental Health',
    'Heart Health',
    'Infectious Disease',
    'Chronic Disease',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _categories.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Awareness'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Theme.of(context).primaryColor,
          unselectedLabelColor: Colors.grey[600],
          indicatorColor: Theme.of(context).primaryColor,
          tabs: _categories.map((category) => Tab(text: category)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _categories.map((category) {
          final filteredPosts = category == 'All'
              ? _awarenessPosts
              : _awarenessPosts.where((post) => post['type'] == category).toList();
          
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filteredPosts.length,
            itemBuilder: (context, index) {
              return _buildAwarenessCard(filteredPosts[index]);
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAwarenessCard(Map<String, dynamic> post) {
    return GestureDetector(
      onTap: () => _showAwarenessDetails(post),
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image placeholder
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: _getCategoryColor(post['type']).withOpacity(0.2),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: Center(
                child: Icon(
                  _getCategoryIcon(post['type']),
                  size: 64,
                  color: _getCategoryColor(post['type']),
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(post['type']).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          post['type'],
                          style: TextStyle(
                            color: _getCategoryColor(post['type']),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        post['date'],
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 12),
                  
                  Text(
                    post['title'],
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  Text(
                    post['summary'],
                    style: TextStyle(
                      color: Colors.grey[700],
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _sharePost(post),
                        icon: const Icon(Icons.share, size: 16),
                        label: const Text('Share'),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Theme.of(context).primaryColor),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _showAwarenessDetails(post),
                        icon: const Icon(Icons.arrow_forward, size: 16),
                        label: const Text('Read More'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'COVID-19':
        return Colors.red;
      case 'Mental Health':
        return Colors.purple;
      case 'Heart Health':
        return Colors.pink;
      case 'Infectious Disease':
        return Colors.orange;
      case 'Chronic Disease':
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }
  
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'COVID-19':
        return Icons.coronavirus;
      case 'Mental Health':
        return Icons.psychology;
      case 'Heart Health':
        return Icons.favorite;
      case 'Infectious Disease':
        return Icons.health_and_safety;
      case 'Chronic Disease':
        return Icons.medical_services;
      default:
        return Icons.article;
    }
  }
  
  void _sharePost(Map<String, dynamic> post) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: ${post['title']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
  
  void _showAwarenessDetails(Map<String, dynamic> post) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AwarenessDetailScreen(post: post),
      ),
    );
  }
}

class AwarenessDetailScreen extends StatelessWidget {
  final Map<String, dynamic> post;
  
  const AwarenessDetailScreen({
    super.key,
    required this.post,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(post['type']),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Sharing: ${post['title']}'),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header image
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: _getCategoryColor(post['type']).withOpacity(0.2),
              ),
              child: Center(
                child: Icon(
                  _getCategoryIcon(post['type']),
                  size: 80,
                  color: _getCategoryColor(post['type']),
                ),
              ),
            ),
            
            // Article content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(post['type']).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          post['type'],
                          style: TextStyle(
                            color: _getCategoryColor(post['type']),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Published: ${post['date']}',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  Text(
                    post['title'],
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  Text(
                    post['summary'],
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Markdown content rendered as simple text for now
                  // In a real app, you would use a markdown renderer
                  Text(
                    post['content'],
                    style: const TextStyle(
                      height: 1.6,
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Call to action
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Want to learn more?',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Consult with our healthcare professionals for personalized advice.',
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              // Navigate to consultation booking
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text('Book Consultation',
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
          ],
        ),
      ),
    );
  }
  
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'COVID-19':
        return Colors.red;
      case 'Mental Health':
        return Colors.purple;
      case 'Heart Health':
        return Colors.pink;
      case 'Infectious Disease':
        return Colors.orange;
      case 'Chronic Disease':
        return Colors.teal;
      default:
        return Colors.blue;
    }
  }
  
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'COVID-19':
        return Icons.coronavirus;
      case 'Mental Health':
        return Icons.psychology;
      case 'Heart Health':
        return Icons.favorite;
      case 'Infectious Disease':
        return Icons.health_and_safety;
      case 'Chronic Disease':
        return Icons.medical_services;
      default:
        return Icons.article;
    }
  }
}