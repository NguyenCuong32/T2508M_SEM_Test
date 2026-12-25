# T2508M_SEM2_Test — TASC Travel App

Full-stack travel mobile application built with **Spring Boot (H2 in-memory)** and **Flutter** for the *Introduction to Dart Programming* practical exam.

## Project Structure

```text
T2508M_SEM_Test/
├── backend/                  # Spring Boot 4.0.6 + Spring Data JPA + H2 REST API
│   ├── mvnw.cmd              # Maven Wrapper (Windows)
│   ├── pom.xml
│   └── src/
│       ├── main/java/com/tasc/travel/
│       │   ├── TascTravelApplication.java
│       │   ├── config/
│       │   │   ├── CorsConfig.java
│       │   │   └── DataSeeder.java
│       │   ├── controller/
│       │   │   └── PlaceController.java
│       │   ├── model/
│       │   │   └── Place.java
│       │   ├── repository/
│       │   │   └── PlaceRepository.java
│       │   └── service/
│       │       ├── PlaceService.java
│       │       └── impl/PlaceServiceImpl.java
│       ├── main/resources/application.properties
│       └── test/java/com/tasc/travel/controller/PlaceControllerTest.java
└── frontend/                 # Flutter mobile app (clean modular architecture)
    ├── pubspec.yaml
    ├── analysis_options.yaml
    ├── lib/
    │   ├── main.dart
    │   ├── core/constants/api_constants.dart
    │   ├── models/place.dart
    │   ├── services/place_service.dart
    │   ├── pages/home_page.dart
    │   └── widgets/
    │       ├── category_bar.dart
    │       ├── home_bottom_nav.dart
    │       ├── home_header.dart
    │       └── place_card.dart
    └── test/home_page_test.dart
```

---

## 1. Backend (Spring Boot + H2 In-Memory)

### Run the Backend

```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

### Run Backend Tests

```powershell
cd backend
.\mvnw.cmd test
```

### Endpoints

- `GET http://localhost:8080/api/places/getAllPlace`
- `GET http://localhost:8080/api/getAllPlace` (alias)

### H2 Console

- URL: `http://localhost:8080/h2-console`
- JDBC URL: `jdbc:h2:mem:tasc_travel_db`
- Username: `sa`
- Password: *(empty)*

Sample data (8 destinations starting with **Hoi An (4.0)** and **Sai Gon (4.5)**) is automatically seeded on startup via `DataSeeder`.

---

## 2. Frontend (Flutter)

> **Note:** On the machine where this repo was scaffolded, Flutter SDK was not found at `C:\src\flutter\bin`. Once Flutter SDK is installed and available in `PATH`, run the commands below inside `frontend/`.

### First-Time Setup & Run

```powershell
cd frontend
# Generate platform folders (android, web, etc.) without overwriting lib/ or test/
flutter create . --platforms=android,web
flutter pub get
flutter test
flutter analyze
```

### Run App

- **Web (Chrome):**
  ```powershell
  flutter run -d chrome
  ```
- **Android Emulator:**
  `ApiConstants` automatically targets `http://10.0.2.2:8080` on Android. Make sure cleartext HTTP traffic is permitted in `android/app/src/main/AndroidManifest.xml` inside `<application>`:
  ```xml
  android:usesCleartextTraffic="true"
  ```
  Then run:
  ```powershell
  flutter run
  ```

### Features Implemented

- Purple rounded header with `Hi Guy!`, `Where are you going next?`, and floating search bar.
- Category filter cards (`Hotels`, `Flights`, `All`).
- Scrollable 2-column `Popular Destinations` grid (`Expanded` + `GridView.builder` + pull-to-refresh).
- Dynamic API integration with `getAllPlace`, including loading, error/retry, and empty states.
- Interactive search filtering, category filtering, and favorite heart toggle.
- Bottom navigation bar matching the exam mockup.
