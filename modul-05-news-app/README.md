# Modul 5 - News App dengan API & Provider

Mata kuliah: Application Development / Programming (Kelas 3A, Periode 2025/2026 Ganjil)
Dosen pengajar: Elika Thea Kirana, S.T., M.Kom.

Tugas: membangun aplikasi News App menggunakan REST API (`newsapi.org` + package `http`) dan manajemen state `Provider` (`NewsProvider`), serta menyusun laporan.

## Isi

| Folder / File | Keterangan |
|---|---|
| `newsapp_2354/` | Proyek Flutter News App (`api_service.dart`, `article.dart`, `news_provider.dart`, halaman daftar/detail/WebView berita) |
| `laporan/LAP05_2354.pdf` | Laporan Modul 5 |

*(Catatan keamanan: API Key pada `newsapp_2354/lib/data/api/api_service.dart` diganti menjadi `YOUR_NEWS_API_KEY`.)*

## Cara menjalankan
1. Clone repository ini dan masuk ke folder `newsapp_2354/`.
2. Isi `_apiKey` pada `lib/data/api/api_service.dart` dengan API Key dari [newsapi.org](https://newsapi.org/).
3. Jalankan `flutter pub get` lalu `flutter run`.
