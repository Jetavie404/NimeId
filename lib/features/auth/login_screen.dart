import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../core/theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.firebaseReady});
  final bool firebaseReady;
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _loading = false;

  Future<void> _signIn() async {
    if (!widget.firebaseReady) {
      _show('Firebase NimeID belum dikonfigurasi. Login belum dapat digunakan pada build ini.');
      return;
    }
    setState(() => _loading = true);
    try {
      final account = await GoogleSignIn().signIn();
      if (account == null) return;
      final auth = await account.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: auth.accessToken,
        idToken: auth.idToken,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
    } catch (e) {
      _show('Login gagal: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _show(String value) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(value), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(children: [
      const Positioned.fill(child: DecoratedBox(
        decoration: BoxDecoration(gradient: RadialGradient(
          center: Alignment.topLeft, radius: 1.2,
          colors: [Color(0xFF173A78), AppColors.background, AppColors.background],
        )),
      )),
      SafeArea(child: Center(child: SingleChildScrollView(
        padding: const EdgeInsets.all(26),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(width: 94, height: 94,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              color: Colors.white.withOpacity(.08),
              border: Border.all(color: Colors.white.withOpacity(.22)),
            ),
            child: const Icon(Icons.play_circle_fill_rounded, size: 55, color: AppColors.primary)),
          const SizedBox(height: 24),
          const Text('NimeID', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          const Text('Satu akun untuk dunia anime favoritmu',
            textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
          const SizedBox(height: 38),
          ClipRRect(borderRadius: BorderRadius.circular(26),
            child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
              child: Container(width: double.infinity, padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(color: Colors.white.withOpacity(.07),
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: Colors.white.withOpacity(.18))),
                child: Column(children: [
                  const Text('Selamat datang!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('Masuk untuk menyimpan anime favorit dan melanjutkan tontonanmu.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.muted, height: 1.5)),
                  const SizedBox(height: 22),
                  SizedBox(width: double.infinity, height: 52,
                    child: FilledButton.icon(
                      onPressed: _loading ? null : _signIn,
                      icon: _loading
                        ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.g_mobiledata_rounded, size: 28),
                      label: Text(_loading ? 'Menghubungkan...' : 'Lanjutkan dengan Google'),
                      style: FilledButton.styleFrom(backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17))),
                    )),
                  if (!widget.firebaseReady) ...[
                    const SizedBox(height: 14),
                    const Text('Firebase belum dikonfigurasi untuk build ini.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFFFC857), fontSize: 11)),
                  ],
                ]),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Dengan masuk, kamu menyetujui ketentuan penggunaan NimeID.',
            textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted, fontSize: 10)),
        ]),
      ))),
    ]),
  );
}
