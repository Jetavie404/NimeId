import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/home/home_screen.dart';

class NimeIdApp extends StatelessWidget {
  const NimeIdApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'NimeID',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.dark,
    home: const _AuthGate(),
  );
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();
  @override
  Widget build(BuildContext context) {
    if (Firebase.apps.isEmpty) return const LoginScreen(firebaseReady: false);
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: AppColors.background,
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return snapshot.data == null
          ? const LoginScreen(firebaseReady: true)
          : const HomeScreen();
      },
    );
  }
}
