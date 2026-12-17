# Modules 6 & 7 - News App: Scheduled Notifications & Bookmark

* **Course:** Application Development / Programming (Class 3A, 2025/2026 Odd Semester / *Ganjil*)
* **Lecturer:** Elika Thea Kirana, S.T., M.Kom.
* **Assignment:**
  * **Module 6:** Add scheduled notifications to the News App (`AndroidAlarmManager`, `BackgroundService`, `NotificationHelper`, `SchedulingProvider`, `DateTimeHelper`).
  * **Module 7:** Add news bookmarking with SQLite (`DatabaseHelper`, `DatabaseProvider`) and a Dark Theme setting using `SharedPreferences` (`PreferencesHelper`, `PreferencesProvider`).

---

## Repository Contents

| Folder / File | Description |
| :--- | :--- |
| `news_app_bookmark/` | Complete Flutter project (News API, `Provider`, Alarm Manager, Local Notifications, SQLite Bookmark, `SharedPreferences`) |
| `laporan/LAP07_2354.pdf` | Workflow, class relationships, and testing report |

> **Security Note:** The API key in `news_app_bookmark/lib/data/api/api_service.dart` has been replaced with the placeholder `YOUR_NEWS_API_KEY`.

---

## How to Run Locally

1. Clone this repository and navigate to the `news_app_bookmark/` directory.
2. Replace `YOUR_NEWS_API_KEY` in `lib/data/api/api_service.dart` (`_apiKey`) with your own API key from [newsapi.org](https://newsapi.org/).
3. Run `flutter pub get`, then run `flutter run`.
