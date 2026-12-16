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
Aplikasi mengirim App ID Omnify melalui HTTP header `X-App-Id`. App ID NimeID sudah dikonfigurasi pada aplikasi dan workflow build.

Base URL: `https://anime.omnifylabs.sbs`

## Firebase
1. Buat Firebase project sendiri.
2. Tambahkan aplikasi Android dengan package ID `id.kyamzzdev.nime_id`.
3. Aktifkan Google provider pada Firebase Authentication.
4. Buat Cloud Firestore.
5. Tambahkan SHA-1 debug dari GitHub Actions ke pengaturan aplikasi Android Firebase.
6. Konfigurasi file Firebase Android melalui GitHub Actions sebelum mengaktifkan autentikasi di build produksi.
7. Deploy aturan Firestore dari file `firestore.rules`.

Jangan pernah memasukkan service-account key atau kredensial admin ke aplikasi.

## Branding
Artwork di `assets/nimeid_icon.jpg.base64` dipulihkan oleh GitHub Actions menjadi aset gambar, lalu digunakan sebagai launcher icon Android dan logo pada halaman Home.

## Credits
- Anime API: OmnifyLabs — https://anime.omnifylabs.sbs
- Reference project: Omnime — https://github.com/omnifyproject/omnime-app
- Developer: KyamzzDev

NimeID adalah proyek klien independen dan tidak berafiliasi dengan OmnifyLabs.
