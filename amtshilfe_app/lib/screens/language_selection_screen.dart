import 'package:amtshilfe_app/providers/language_provider.dart';
import 'package:amtshilfe_app/screens/home_screen.dart';
import 'package:amtshilfe_app/util/fade_page_route.dart';
import 'package:amtshilfe_app/widgets/language_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final languages = languageProvider.languages;
    final selectedLanguage = languageProvider.selectedLanguage;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48.0),
              child: Column(
                children: [
                  Text(
                    'Select Language',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose your preferred language for the application.',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: languages.length,
                itemBuilder: (context, index) {
                  final language = languages[index];
                  return GestureDetector(
                    onTap: () {
                      languageProvider.selectLanguage(language);
                    },
                    child: LanguageTile(
                      language: language.name,
                      nativeLanguage: language.nativeName,
                      greeting: language.greeting,
                      isSelected: language == selectedLanguage,
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    FadePageRoute(
                      child: const HomeScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
