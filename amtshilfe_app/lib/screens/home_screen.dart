import 'package:amtshilfe_app/screens/personal_information_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Amtshilfe'),
        leading: const Icon(Icons.help_outline),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Which form can we help you with?',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search forms (e.g., L1, Kinderbetreuungsgeld)',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),
          FormCard(
            category: 'Tax',
            title: 'L1 - Arbeitnehmerveranlagung',
            description: 'For your annual employee tax return.',
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCXtoXAf3LqIszUsRCPD3uyiS1Jka2UxwPGXhTMqCsuBTWkcDCb4qFlOFV4-dtS9-zkGLdJQzuwzZVFXE_PAzpigqnpr_ACgw8zPT51dM_PD6xngV-FvF5ICRQ3RcfAlwnwYwfnV-bATuItoxU2CzjKkKYL7T98avQp2V0PGrB6FAa-uWojUXyDortKdtEvzGcdyB8wh3cEgpUxLrLWZVJMGVxeRCYpeA0jLKKTlu6UelrP7p_IXhHFvE8pDe-jaHREEmgi22I9AoVK',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const PersonalInformationScreen(),
                ),
              );
            },
          ),
          FormCard(
            category: 'Family',
            title: 'Kinderbetreuungsgeld',
            description: 'Application for childcare benefit.',
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuByzHI1gSYm0uRcTczGOqjzw3L0yAKDU45PJWkHQAPhwTZ47HEI6RR9qJyCglNGKz8NJSQ5TwcySCq3iHUFsMKnN9Jyr_vxGPZ02SbkUmV0xBPqvzcAnDqJkzfeGQpjoUhUIdGiuLJSQADEcpQm-P9Ik3eT27p1cn39KzfRzaXCkIJqSwzMblq7-FaN8GK7TwTgdgwxFQWr7tbBX2z6GEE4esARr482J_-_I3h3r2kiE2nOLgZEcr6_xGEFXXLzvOtFTPfiL-bnkZh0',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const PersonalInformationScreen(),
                ),
              );
            },
          ),
          FormCard(
            category: 'Housing',
            title: 'Wohnbeihilfe',
            description: 'Application for housing benefit.',
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBhRQjjbU4sFKm7UX2iqXRS4pb9jJzJjFmabVr53-AshnwxRm5mjzVIrnJoHI2YKl1K2H7WbKB-iXwp1Nnm0fUI4ugFzfxlrVsEx2Tog_1zedWazpFk4Nt0cF_RTvOIm7AdVCfxz4w4hISLCoUoGnzJhmoX4xIdAxQJVkvQ0eLovHYjyKyGIyPYdDv1fydje0c1Zw-8lWkWmfWFuHT7HSOKjj3ZE9m1waIjVdIr7RjQlnOaT3htXjKsYXJfLnZ_f85o9Kr9shZ5fn39',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const PersonalInformationScreen(),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.document_scanner),
      ),
    );
  }
}

class FormCard extends StatelessWidget {
  const FormCard({
    Key? key,
    required this.category,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.onPressed,
  }) : super(key: key);

  final String category;
  final String title;
  final String description;
  final String imageUrl;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              category,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(description),
            const SizedBox(height: 16),
            Image.network(imageUrl),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onPressed,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Start Form'),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
