import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';

class NimeIdApp extends StatelessWidget {
  const NimeIdApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'NimeID',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.dark,
    home: const HomeScreen(),
  );
}
