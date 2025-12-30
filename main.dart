import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/recipe_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ImageState()),
        ChangeNotifierProvider(create: (_) => RecipeProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class ImageState extends ChangeNotifier {
  File? _image;

  File? get image => _image;

  void setImage(File? file) {
    _image = file;
    notifyListeners();
  }

  void clear() {
    _image = null;
    notifyListeners();
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    const sage = Color(0xFF9FBF9D);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MindMenu AI',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: sage),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAF9F6),
      ),
      home: const HomeScreen(),
    );
  }
}
