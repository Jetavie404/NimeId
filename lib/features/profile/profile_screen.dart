import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _role = 'Wibu Gratis';

  @override
  void initState() {
    super.initState();
    _loadRole();
  }

  Future<void> _loadRole() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    try {
      final claims = (await user.getIdTokenResult(true)).claims ?? {};
      final role = (claims['role'] ?? '').toString().toLowerCase();
      final next = claims['isAdmin'] == true || role == 'admin'
        ? 'Wibu Admin'
        : claims['isPremium'] == true || role == 'premium'
          ? 'Wibu Premium' : 'Wibu Gratis';
      if (mounted) setState(() => _role = next);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final displayName = user?.displayName?.trim().isNotEmpty == true
      ? user!.displayName! : 'Pengguna NimeID';
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        ClipRRect(borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
            child: Container(padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(color: Colors.white.withOpacity(.07),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: Colors.white.withOpacity(.18))),
              child: Column(children: [
                CircleAvatar(radius: 43,
                  backgroundColor: AppColors.surfaceLight,
                  backgroundImage: user?.photoURL != null ? NetworkImage(user!.photoURL!) : null,
                  child: user?.photoURL == null ? const Icon(Icons.person_rounded, size: 42) : null),
                const SizedBox(height: 14),
                Text(displayName, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
                const SizedBox(height: 5),
                Text(user?.email ?? '', style: const TextStyle(color: AppColors.muted)),
                const SizedBox(height: 14),
                Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(color: AppColors.primary.withOpacity(.2),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.primary.withOpacity(.6))),
                  child: Text(_role, style: const TextStyle(fontWeight: FontWeight.w800))),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 18),
        _info('UID', user?.uid ?? '-'),
        _info('Email', user?.email ?? '-'),
        _info('Role', _role),
        const SizedBox(height: 22),
        OutlinedButton.icon(
          onPressed: () async {
            await FirebaseAuth.instance.signOut();
            if (context.mounted) Navigator.of(context).popUntil((route) => route.isFirst);
          },
          icon: const Icon(Icons.logout_rounded), label: const Text('Keluar dari akun')),
        const SizedBox(height: 12),
        const Text('Role Premium dan Admin dibaca dari custom claims Firebase yang dikelola server.',
          textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted, fontSize: 11)),
      ]),
    );
  }

  Widget _info(String label, String value) => Container(
    margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: AppColors.surface,
      borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
      const SizedBox(height: 4), SelectableText(value, style: const TextStyle(fontWeight: FontWeight.w600)),
    ]),
  );
}
