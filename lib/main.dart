import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/hero_section.dart';
import 'widgets/features_section.dart';
import 'widgets/cta_section.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Landing Page - Axel',
      theme: _isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('AXEL YANDOBA PEBORO'),
          actions: [
            Switch(
              value: _isDarkMode,
              onChanged: (value) {
                setState(() {
                  _isDarkMode = value;
                });
              },
            ),
          ],
        ),
        body: const SingleChildScrollView(
          child: Column(
            children: [HeroSection(), FeaturesSection(), CtaSection()],
          ),
        ),
      ),
    );
  }
}
