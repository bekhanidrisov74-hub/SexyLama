import 'package:amtshilfe_app/providers/language_provider.dart';
import 'package:amtshilfe_app/providers/theme_provider.dart';
import 'package:amtshilfe_app/screens/language_selection_screen.dart';
import 'package:amtshilfe_app/util/themes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Amtshilfe App',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeProvider.themeMode,
      home: const LanguageSelectionScreen(),
    );
  }
}
