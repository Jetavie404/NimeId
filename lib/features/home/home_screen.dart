import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  static const labels = ['Home', 'Jadwal', 'Movie', 'Notifikasi', 'Profile'];
  static const icons = [Icons.home_rounded, Icons.calendar_month_rounded,
    Icons.movie_creation_outlined, Icons.notifications_none_rounded,
    Icons.person_outline_rounded];

  @override
  Widget build(BuildContext context) => Scaffold(
    extendBody: true,
    body: SafeArea(
      bottom: false,
      child: CustomScrollView(slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 140),
          sliver: SliverList.list(children: [
            Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  'assets/nimeid_icon.jpg',
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              const Text('NimeID', style: TextStyle(fontSize: 32,
                fontWeight: FontWeight.w900, letterSpacing: -1.2)),
            ]),
            const SizedBox(height: 5),
            const Text('Temukan dunia anime favoritmu',
              style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 24),
            _search(),
            const SizedBox(height: 25),
            _heading('Jelajahi anime', 'Lihat semua'),
            const SizedBox(height: 13),
            _categories(),
            const SizedBox(height: 25),
            _hero(),
            const SizedBox(height: 28),
            _heading('Sedang populer', 'Lihat semua'),
            const SizedBox(height: 13),
            _posterPlaceholders(),
            const SizedBox(height: 26),
            _heading('Episode terbaru', 'Lihat semua'),
            const SizedBox(height: 13),
            _posterPlaceholders(),
            const SizedBox(height: 22),
            const Center(child: Text('Anime API by OmnifyLabs • App by KyamzzDev',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.muted, fontSize: 10))),
          ]),
        ),
      ]),
    ),
    bottomNavigationBar: _navigation(),
  );

  Widget _search() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    decoration: BoxDecoration(color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppColors.border)),
    child: const Row(children: [
      Icon(Icons.search, color: AppColors.muted),
      SizedBox(width: 10),
      Text('Cari anime, movie, donghua...',
        style: TextStyle(color: AppColors.muted)),
    ]),
  );

  Widget _heading(String title, String action) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: const TextStyle(fontSize: 19,
        fontWeight: FontWeight.w800)),
      Text(action, style: const TextStyle(color: AppColors.primary,
        fontSize: 12, fontWeight: FontWeight.w700)),
    ],
  );

  Widget _categories() => SizedBox(height: 43, child: ListView(
    scrollDirection: Axis.horizontal,
    children: ['Semua', 'Anime', 'Movie', 'Donghua', 'Ongoing'].map((label) {
      final active = label == 'Semua';
      return Container(
        margin: const EdgeInsets.only(right: 9),
        padding: const EdgeInsets.symmetric(horizontal: 19),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.border)),
        child: Text(label, style: TextStyle(fontWeight: FontWeight.w700,
          color: active ? Colors.white : AppColors.muted)),
      );
    }).toList(),
  ));

  Widget _hero() => Container(
    height: 245,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(25),
      gradient: const LinearGradient(
        begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [Color(0xFF294B83), Color(0xFF171D2D), Color(0xFF090A10)]),
      border: Border.all(color: AppColors.border)),
    child: Stack(children: [
      Positioned(right: -18, top: -35,
        child: Icon(Icons.auto_awesome, size: 190,
          color: Colors.white.withOpacity(.06))),
      Positioned(left: 20, right: 20, bottom: 20,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(padding: const EdgeInsets.symmetric(
            horizontal: 11, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFFFFC83D),
              borderRadius: BorderRadius.circular(20)),
            child: const Text('NIMEID PICKS', style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.w900,
              fontSize: 10, letterSpacing: .7))),
          const SizedBox(height: 12),
          const Text('Your next anime\nadventure starts here.',
            style: TextStyle(fontSize: 25, height: 1.12,
              fontWeight: FontWeight.w900)),
          const SizedBox(height: 15),
          FilledButton.icon(onPressed: () {},
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Jelajahi sekarang'),
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary)),
        ])),
    ]),
  );

  Widget _posterPlaceholders() => SizedBox(height: 174,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: 5,
      separatorBuilder: (_, __) => const SizedBox(width: 12),
      itemBuilder: (_, index) => Container(
        width: 112,
        decoration: BoxDecoration(color: AppColors.surface,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: AppColors.border)),
        child: Column(children: [
          Expanded(child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(17)),
              gradient: LinearGradient(colors: [
                AppColors.surfaceLight, AppColors.surface])),
            child: const Center(child: Icon(Icons.movie_outlined,
              size: 32, color: AppColors.muted)))),
          const Padding(padding: EdgeInsets.all(9),
            child: Text('Memuat katalog', maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10, color: AppColors.muted))),
        ]),
      ),
    ),
  );

  Widget _navigation() => SafeArea(
    minimum: const EdgeInsets.fromLTRB(15, 0, 15, 12),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(
            color: const Color(0xDD171A25),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withOpacity(.22))),
          child: Row(children: List.generate(labels.length, (i) {
            final active = _tab == i;
            return Expanded(child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => setState(() => _tab = i),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15, vertical: 7),
                  decoration: BoxDecoration(
                    color: active ? AppColors.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(22)),
                  child: Icon(icons[i], size: 21,
                    color: active ? Colors.white : AppColors.muted)),
                const SizedBox(height: 3),
                Text(labels[i], style: TextStyle(fontSize: 9,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                  color: active ? Colors.white : AppColors.muted)),
              ]),
            ));
          })),
        ),
      ),
    ),
  );
}
