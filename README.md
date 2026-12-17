# Application Development/Programming (2025/2026 Odd Semester)

Archive of assignments, lab exercises, projects, and documentation for the **Application Development/Programming** course.

* **Class:** 3A
* **Academic Period:** 2025/2026 Odd Semester (Ganjil)
* **Lecturer:** Elika Thea Kirana, S.T., M.Kom.
* **Language / Framework:** Dart, Flutter
* **Author:** Nasywa Salsabiila Romadhona

---

## Live Demo

* **Wisata Jawa Timur (Flutter Web):** [https://nasy-sr.github.io/application-development-programming-2025-ganjil/](https://nasy-sr.github.io/application-development-programming-2025-ganjil/)
* **`setState` (`setstate2354`):** [https://nasy-sr.github.io/application-development-programming-2025-ganjil/modul-04/setstate/](https://nasy-sr.github.io/application-development-programming-2025-ganjil/modul-04/setstate/)
* **`Provider` (`provider_2354`):** [https://nasy-sr.github.io/application-development-programming-2025-ganjil/modul-04/provider/](https://nasy-sr.github.io/application-development-programming-2025-ganjil/modul-04/provider/)
* **`Redux` (`redux2354`):** [https://nasy-sr.github.io/application-development-programming-2025-ganjil/modul-04/redux/](https://nasy-sr.github.io/application-development-programming-2025-ganjil/modul-04/redux/)

---

## Course Sessions & Projects

| Folder | Topic / Project | Description |
| :--- | :--- | :--- |
| `modul-04-state-management/` | Module 4: State Management | Assignment covering Flutter state management approaches: `setState`, `Provider`, and `Redux`. |
| `modul-05-news-app/` | Module 5: News App | Flutter news application consuming an API with `Provider` state management. |
| `sesi-05-06-aplikasi-wisata/` | Wisata Jawa Timur App (`wisatasampit_2354`) | Flutter application featuring tourism destinations in East Java (combined Part 01 & Part 02), deployed to GitHub Pages. |

---

## Repository Structure

```text
application-development-programming-2025-ganjil/
├── .github/workflows/          # GitHub Actions workflow for automated GitHub Pages deployment
├── modul-04-state-management/  # Module 4 assignment (setState, Provider, Redux)
├── modul-05-news-app/          # Module 5 assignment (News App with API & Provider)
├── sesi-05-06-aplikasi-wisata/ # Sessions 5–6 Flutter project (wisatasampit_2354)
└── README.md                   # Repository documentation
```

---

## Tech Stack & Deployment

* **Framework:** Flutter (Dart)
* **Target Platforms:** Android, iOS, Web, Windows, Linux, macOS
* **CI/CD & Hosting:** GitHub Actions & GitHub Pages (`deploy-wisata-web.yml`)

---

## How to Run Locally

1. Clone this repository to your local machine:
   ```bash
   git clone [https://github.com/nasy-sr/application-development-programming-2025-ganjil.git](https://github.com/nasy-sr/application-development-programming-2025-ganjil.git)
   ```
2. Navigate to the Flutter project directory (e.g., `sesi-05-06-aplikasi-wisata/wisatasampit_2354`):
   ```bash
   cd application-development-programming-2025-ganjil/sesi-05-06-aplikasi-wisata/wisatasampit_2354
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the application on an emulator, physical device, or Chrome:
   ```bash
   flutter run
   # or for web:
   flutter run -d chrome
   ```
