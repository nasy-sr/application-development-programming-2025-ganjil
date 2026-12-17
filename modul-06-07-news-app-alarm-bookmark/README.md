# Modul 6 & 7 - News App: Notifikasi Terjadwal & Bookmark

Mata kuliah: Application Development / Programming (Kelas 3A, Periode 2025/2026 Ganjil)
Dosen pengajar: Elika Thea Kirana, S.T., M.Kom.

Tugas:
- **Modul 6:** menambahkan notifikasi terjadwal pada News App (`AndroidAlarmManager`, `BackgroundService`, `NotificationHelper`, `SchedulingProvider`, `DateTimeHelper`).
- **Modul 7:** menambahkan fitur Bookmark berita dengan SQLite (`DatabaseHelper`, `DatabaseProvider`) dan pengaturan Dark Theme menggunakan `SharedPreferences` (`PreferencesHelper`, `PreferencesProvider`).

## Isi

| Folder / File | Keterangan |
|---|---|
| `news_app_bookmark/` | Proyek Flutter lengkap (API News, Provider, Alarm Manager, Local Notification, SQLite Bookmark, SharedPreferences) |
| `laporan/LAP07_2354.pdf` | Laporan alur kerja, hubungan antar kelas, & hasil testing |

*(Catatan keamanan: API Key pada `news_app_bookmark/lib/data/api/api_service.dart` diganti menjadi `YOUR_NEWS_API_KEY`.)*

## Cara menjalankan
1. Clone repository ini dan masuk ke folder `news_app_bookmark/`.
2. Isi `_apiKey` pada `lib/data/api/api_service.dart` dengan API Key dari [newsapi.org](https://newsapi.org/).
3. Jalankan `flutter pub get` lalu `flutter run`.
