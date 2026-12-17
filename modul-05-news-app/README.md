# Module 5 - News App (REST API & Provider)

* **Course:** Application Development / Programming (Class 3A, 2025/2026 Odd Semester / *Ganjil*)
* **Lecturer:** Elika Thea Kirana, S.T., M.Kom.
* **Assignment:** Build a Flutter News App consuming the [newsapi.org](https://newsapi.org/) REST API using the `http` package and `Provider` (`NewsProvider`) state management, along with a written report.

---

## Repository Contents

| Folder / File | Description |
| :--- | :--- |
| `newsapp_2354/` | Flutter News App project (`api_service.dart`, `article.dart`, `news_provider.dart`, and article list/detail/WebView screens) |
| `laporan/LAP05_2354.pdf` | Module 5 report |

> **Security Note:** The API key in `newsapp_2354/lib/data/api/api_service.dart` has been replaced with the placeholder `YOUR_NEWS_API_KEY`.

---

## How to Run Locally

1. Clone this repository and navigate to the project directory:
   ```bash
   cd modul-05-news-app/newsapp_2354
   ```
2. Replace `YOUR_NEWS_API_KEY` in `lib/data/api/api_service.dart` (`_apiKey`) with your own API key from [newsapi.org](https://newsapi.org/).
3. Install dependencies and run the application:
   ```bash
   flutter pub get
   flutter run
   ```
