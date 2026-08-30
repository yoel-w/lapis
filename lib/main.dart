import 'package:flutter/material.dart';

import 'data/database.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(MainApp(database: AppDatabase()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.database});

  final AppDatabase database;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lapis',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: HomeScreen(database: database),
    );
  }
}
print('hello world')