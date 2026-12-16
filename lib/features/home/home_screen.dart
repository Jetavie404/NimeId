import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../core/config/app_config.dart';
import '../../core/theme/app_theme.dart';
import '../profile/profile_screen.dart';

class _Anime {
  const _Anime(this.id, this.title, this.poster, this.subtitle);
  final String id, title, poster, subtitle;
  factory _Anime.from(Map raw) => _Anime(
    (raw['id'] ?? '').toString(),
    (raw['title'] ?? raw['name'] ?? 'Tanpa judul').toString(),
    (raw['poster'] ?? raw['poster_url'] ?? raw['image'] ?? '').toString(),
    (raw['type'] ?? raw['status'] ?? 'Anime').toString(),
  );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Dio _dio;
  List<_Anime> _popular = [], _latest = [], _movies = [], _donghua = [];
  bool _loading = true;
  String? _error;
  int _tab = 0;
  int _category = 0;
  final _search = TextEditingController();
  static const _categories = ['Semua', 'Anime', 'Movie', 'Donghua'];

  @override
  void initState() {
    super.initState();
    _dio = Dio(BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 12),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json', 'X-App-Id': AppConfig.appId},
    ));
    _load();
  }

  @override
  void dispose() { _search.dispose(); _dio.close(); super.dispose(); }

  List<_Anime> _parse(dynamic payload) {
    dynamic data = payload is Map ? payload['data'] : null;
    if (data is Map) {
      for (final k in ['items', 'results', 'anime', 'data', 'list']) {
        if (data[k] is List) { data = data[k]; break; }
      }
    }
    if (data is! List) return [];
    return data.whereType<Map>().map(_Anime.from)
      .where((a) => a.title.isNotEmpty && a.id.isNotEmpty).toList();
  }

  Future<List<_Anime>> _request(String path) async {
    final user = FirebaseAuth.instance.currentUser;
    final token = await user?.getIdToken();
    final response = await _dio.get(path,
      queryParameters: {'page': 1, 'per_page': 12},
      options: Options(headers: {
        if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      }),
    );
    return _parse(response.data);
  }

  Future<void> _load() async {
    setState(() { _loading = true; _error = null; });
    try {
      final values = await Future.wait([
        _request('/anime/popular'),
        _request('/anime/latest'),
        _request('/anime/movies'),
        _request('/anime/donghua'),
      ]);
      if (!mounted) return;
      setState(() {
        _popular = values[0]; _latest = values[1];
        _movies = values[2]; _donghua = values[3]; _loading = false;
      });
      if (_popular.isEmpty && _latest.isEmpty) {
        setState(() => _error = 'Server belum mengembalikan katalog anime.');
      }
    } on DioException catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.response?.statusCode == 401
          ? 'Sesi API ditolak. Pastikan akun dan App ID sudah terhubung.'
          : 'Tidak dapat memuat katalog. Periksa koneksi internet lalu coba lagi.';
      });
    } catch (_) {
      if (mounted) setState(() { _loading = false; _error = 'Terjadi kesalahan saat memuat katalog.'; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final shelves = _category == 2 ? _movies : _category == 3 ? _donghua : _popular;
    return Scaffold(
      extendBody: true,
      body: SafeArea(bottom: false, child: RefreshIndicator(
        onRefresh: _load,
        color: AppColors.primary,
        child: CustomScrollView(slivers: [
          SliverPadding(padding: const EdgeInsets.fromLTRB(22, 20, 22, 140),
            sliver: SliverList.list(children: [
              Row(children: [
                const Expanded(child: Text('NimeID', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1.2))),
                IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
                  icon: const Icon(Icons.account_circle_outlined, size: 28)),
              ]),
              const Text('Temukan dunia anime favoritmu', style: TextStyle(color: AppColors.muted)),
              const SizedBox(height: 22),
              _glass(child: Row(children: [
                const Icon(Icons.search, color: AppColors.muted),
                const SizedBox(width: 10),
                Expanded(child: TextField(controller: _search,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Cari anime, movie, donghua...',
                    hintStyle: TextStyle(color: AppColors.muted),
                    border: InputBorder.none, isDense: true,
                  ),
                  onSubmitted: (q) => _message('Pencarian "$q" akan dibuka pada pembaruan katalog berikutnya.'),
                )),
              ])),
              const SizedBox(height: 26),
              _sectionTitle('Jelajahi anime'),
              const SizedBox(height: 13),
              SizedBox(height: 44, child: ListView(scrollDirection: Axis.horizontal,
                children: List.generate(_categories.length, (i) => Padding(
                  padding: const EdgeInsets.only(right: 9),
                  child: ChoiceChip(label: Text(_categories[i]), selected: _category == i,
                    onSelected: (_) => setState(() => _category = i),
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    side: BorderSide(color: AppColors.border),
                    labelStyle: TextStyle(color: _category == i ? Colors.white : AppColors.muted)),
                )))),
              const SizedBox(height: 24),
              _heroCard(),
              const SizedBox(height: 28),
              _sectionTitle(_category == 2 ? 'Movie anime' : _category == 3 ? 'Donghua populer' : 'Sedang populer'),
              const SizedBox(height: 13),
              if (_loading) _skeleton()
              else if (_error != null) _errorCard()
              else _posterRail(shelves),
              const SizedBox(height: 27),
              _sectionTitle('Episode terbaru'),
              const SizedBox(height: 13),
              if (_loading) _skeleton()
              else if (_error != null) _errorCard()
              else _posterRail(_latest),
            ])),
        ]),
      )),
      bottomNavigationBar: _navigation(),
    );
  }

  Widget _glass({required Widget child}) => ClipRRect(
    borderRadius: BorderRadius.circular(22),
    child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
      child: Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(color: const Color(0xB91B2030),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white.withOpacity(.18))), child: child)),
  );

  Widget _sectionTitle(String title) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      TextButton(onPressed: _load, child: const Text('Muat ulang'))]);

  Widget _heroCard() => Container(height: 220,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(27),
      gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [Color(0xFF244B88), Color(0xFF171D2D), Color(0xFF0A0B11)]),
      border: Border.all(color: Colors.white.withOpacity(.18))),
    child: Stack(children: [
      const Positioned(right: 12, top: 10, child: Icon(Icons.auto_awesome, size: 130, color: Color(0x20FFFFFF))),
      Positioned(left: 20, right: 20, bottom: 20, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('NIMEID PICKS', style: TextStyle(color: Color(0xFFFFC83D), fontWeight: FontWeight.w900, letterSpacing: 1)),
        const SizedBox(height: 10),
        const Text('Your next anime\nadventure starts here.', style: TextStyle(fontSize: 25, height: 1.12, fontWeight: FontWeight.w900)),
        const SizedBox(height: 14),
        FilledButton.icon(onPressed: _load, icon: const Icon(Icons.explore_rounded), label: const Text('Jelajahi sekarang')),
      ])),
    ]));

  Widget _posterRail(List<_Anime> items) => SizedBox(height: 190,
    child: items.isEmpty
      ? const Center(child: Text('Belum ada katalog yang tersedia.', style: TextStyle(color: AppColors.muted)))
      : ListView.separated(scrollDirection: Axis.horizontal, itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => SizedBox(width: 118, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(17),
            child: Container(color: AppColors.surface, width: 118,
              child: items[i].poster.isNotEmpty
                ? CachedNetworkImage(imageUrl: items[i].poster, fit: BoxFit.cover,
                    placeholder: (_, __) => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                    errorWidget: (_, __, ___) => const Icon(Icons.broken_image_outlined, color: AppColors.muted))
                : const Icon(Icons.movie_outlined, color: AppColors.muted)))),
          const SizedBox(height: 7),
          Text(items[i].title, maxLines: 2, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
        ]))));

  Widget _skeleton() => SizedBox(height: 180, child: ListView.separated(
    scrollDirection: Axis.horizontal, itemCount: 4,
    separatorBuilder: (_, __) => const SizedBox(width: 12),
    itemBuilder: (_, __) => Container(width: 118,
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(17),
        border: Border.all(color: AppColors.border)),
      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)))));

  Widget _errorCard() => _glass(child: Column(children: [
    const Icon(Icons.cloud_off_rounded, size: 30, color: AppColors.muted),
    const SizedBox(height: 8), Text(_error!, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)),
    const SizedBox(height: 10), FilledButton.tonalIcon(onPressed: _load, icon: const Icon(Icons.refresh), label: const Text('Coba lagi')),
  ]));

  Widget _navigation() => SafeArea(minimum: const EdgeInsets.fromLTRB(15, 0, 15, 12),
    child: ClipRRect(borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(color: const Color(0xD9181C29),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withOpacity(.23))),
          child: Row(children: [
            _navItem(0, Icons.home_rounded, 'Home'),
            _navItem(1, Icons.calendar_month_rounded, 'Jadwal'),
            _navItem(2, Icons.movie_creation_outlined, 'Movie'),
            _navItem(3, Icons.notifications_none_rounded, 'Notifikasi'),
            _navItem(4, Icons.person_outline_rounded, 'Profile'),
          ])))));

  Widget _navItem(int index, IconData icon, String label) => Expanded(child: InkWell(
    onTap: () {
      setState(() => _tab = index);
      if (index == 4) Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
      else if (index != 0) _message('$label akan segera tersedia.');
    },
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      AnimatedContainer(duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        decoration: BoxDecoration(color: _tab == index ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(22)),
        child: Icon(icon, size: 21, color: _tab == index ? Colors.white : AppColors.muted)),
      const SizedBox(height: 3),
      Text(label, style: TextStyle(fontSize: 9, color: _tab == index ? Colors.white : AppColors.muted)),
    ]),
  ));

  void _message(String message) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
