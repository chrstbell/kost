# kost_app

A new Flutter project.

## Konfigurasi Supabase

Key Supabase **tidak lagi disimpan di source code**. Nilainya dibaca saat
build lewat `--dart-define`:

1. Salin `env.example.json` menjadi `env.json` (file ini sudah di-`.gitignore`).
2. Isi `SUPABASE_KEY` dengan publishable key dari dashboard Supabase
   (Project Settings -> API Keys).
3. Jalankan / build dengan:

   ```bash
   flutter run --dart-define-from-file=env.json
   flutter build apk --dart-define-from-file=env.json
   ```

Untuk workflow GitHub Actions `Supabase Keep-Alive`, tambahkan repository
secret `SUPABASE_KEY` di Settings -> Secrets and variables -> Actions.

> Catatan keamanan: publishable key memang bersifat publik dan tetap bisa
> diambil dari APK. Yang benar-benar mengunci data adalah Row Level Security.
> Jalankan `supabase/lock-rls.sql` di SQL Editor Supabase.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
