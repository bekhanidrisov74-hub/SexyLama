import 'package:flutter/material.dart';

class Language {
  final String name;
  final String nativeName;
  final String greeting;

  Language({required this.name, required this.nativeName, required this.greeting});
}

class LanguageProvider with ChangeNotifier {
  final List<Language> _languages = [
    Language(name: 'Arabic', nativeName: 'العربية', greeting: 'مرحباً'),
    Language(name: 'Farsi', nativeName: 'فارسی', greeting: 'خوش آمدی'),
    Language(name: 'Russian', nativeName: 'Русский', greeting: 'Добро пожаловать'),
    Language(name: 'English', nativeName: 'English', greeting: 'Welcome'),
  ];

  late Language _selectedLanguage;

  LanguageProvider() {
    _selectedLanguage = _languages.first;
  }

  List<Language> get languages => _languages;
  Language get selectedLanguage => _selectedLanguage;

  void selectLanguage(Language language) {
    _selectedLanguage = language;
    notifyListeners();
  }
}
