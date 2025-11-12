import 'package:amtshilfe_app/providers/theme_provider.dart';
import 'package:amtshilfe_app/screens/personal_information_screen.dart';
import 'package:amtshilfe_app/util/fade_page_route.dart';
import 'package:amtshilfe_app/widgets/form_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _slideAnimation = Tween<Offset>(begin: const Offset(0.0, 0.2), end: Offset.zero).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Amtshilfe'),
        leading: const Icon(Icons.help_outline),
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          ),
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Which form can we help you with?',
              style: Theme.of(context).textTheme.headlineMedium,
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
              ),
            ),
          ),
          FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: FormCard(
                category: 'Tax',
                title: 'L1 - Arbeitnehmerveranlagung',
                description: 'For your annual employee tax return.',
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCXtoXAf3LqIszUsRCPD3uyiS1Jka2UxwPGXhTMqCsuBTWkcDCb4qFlOFV4-dtS9-zkGLdJQzuwzZVFXE_PAzpigqnpr_ACgw8zPT51dM_PD6xngV-FvF5ICRQ3RcfAlwnwYwfnV-bATuItoxU2CzjKkKYL7T98avQp2V0PGrB6FAa-uWojUXyDortKdtEvzGcdyB8wh3cEgpUxLrLWZVJMGVxeRCYpeA0jLKKTlu6UelrP7p_IXhHFvE8pDe-jaHREEmgi22I9AoVK',
                onPressed: () {
                  Navigator.of(context).push(
                    FadePageRoute(
                      child: const PersonalInformationScreen(),
                    ),
                  );
                },
              ),
            ),
          ),
          FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: FormCard(
                category: 'Family',
                title: 'Kinderbetreuungsgeld',
                description: 'Application for childcare benefit.',
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuByzHI1gSYm0uRcTczGOqjzw3L0yAKDU45PJWkHQAPhwTZ47HEI6RR9qJyCglNGKz8NJSQ5TwcySCq3iHUFsMKnN9Jyr_vxGPZ02SbkUmV0xBPqvzcAnDqJkzfeGQpjoUhUIdGiuLJSQADEcpQm-P9Ik3eT27p1cn39KzfRzaXCkIJqSwzMblq7-FaN8GK7TwTgdgwxFQWr7tbBX2z6GEE4esARr482J_-_I3h3r2kiE2nOLgZEcr6_xGEFXXLzvOtFTPfiL-bnkZh0',
                onPressed: () {
                  Navigator.of(context).push(
                    FadePageRoute(
                      child: const PersonalInformationScreen(),
                    ),
                  );
                },
              ),
            ),
          ),
          FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: FormCard(
                category: 'Housing',
                title: 'Wohnbeihilfe',
                description: 'Application for housing benefit.',
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBhRQjjbU4sFKm7UX2iqXRS4pb9jJzJjFmabVr53-AshnwxRm5mjzVIrnJoHI2YKl1K2H7WbKB-iXwp1Nnm0fUI4ugFzfxlrVsEx2Tog_1zedWazpFk4Nt0cF_RTvOIm7AdVCfxz4w4hISLCoUoGnzJhmoX4xIdAxQJVkvQ0eLovHYjyKyGIyPYdDv1fydje0c1Zw-8lWkWmfWFuHT7HSOKjj3ZE9m1waIjVdIr7RjQlnOaT3htXjKsYXJfLnZ_f85o9Kr9shZ5fn39',
                onPressed: () {
                  Navigator.of(context).push(
                    FadePageRoute(
                      child: const PersonalInformationScreen(),
                    ),
                  );
                },
              ),
            ),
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
