# NimeID

Aplikasi Android streaming anime, movie, dan donghua berbasis Flutter dengan Omnify Anime API.

## Stack
- Flutter & Dart
- Omnify Anime API
- Firebase Authentication (Google) dan Cloud Firestore
- Riverpod, Dio, dan video_player
- Dark AMOLED + Liquid Glass UI

## Status
v0.1.0 — fondasi awal. Struktur Flutter, tema awal, konfigurasi API, dan aturan Firestore sudah disiapkan. Integrasi autentikasi, pemetaan respons API, katalog dinamis, detail, dan pemutar akan dikerjakan bertahap.

## Konfigurasi API
Dapatkan X-App-Id melalui kanal resmi OmnifyLabs dan hubungkan Mobile App Auth dengan Firebase Project ID milik aplikasi. Jangan memakai App ID milik aplikasi lain.

Jalankan:
flutter pub get
flutter run --dart-define=OMNIFY_BASE_URL=https://anime.omnifylabs.sbs --dart-define=OMNIFY_APP_ID=app_your_own_id

Rute endpoint awal mengacu pada referensi API. Parameter dan skema respons perlu diverifikasi terhadap dokumentasi/akses API aktual sebelum UI katalog dihubungkan.

## Firebase
1. Buat Firebase project sendiri.
2. Tambahkan aplikasi Android dengan package ID id.kyamzzdev.nimeid.
3. Aktifkan Google provider pada Firebase Authentication.
4. Buat Cloud Firestore.
5. Jalankan flutterfire configure untuk menghasilkan konfigurasi Firebase.
6. Simpan google-services.json di android/app/ dan jangan commit file tersebut.
7. Deploy aturan dengan firebase deploy --only firestore:rules.

Jangan pernah memasukkan service-account key atau kredensial admin ke aplikasi.

## Credits
- Anime API: OmnifyLabs — https://anime.omnifylabs.sbs
- Reference project: Omnime — https://github.com/omnifyproject/omnime-app
- Developer: KyamzzDev

NimeID adalah proyek klien independen dan tidak berafiliasi dengan OmnifyLabs.
