# TASC Travel Application (Flutter + Spring Boot)

Full-stack travel mobile application built with **Spring Boot 3** (`backend/`) and **Flutter** (`frontend/`).

## Project Structure

```text
.
├── backend/
│   ├── pom.xml
│   ├── mvnw / mvnw.cmd
│   └── src/
│       ├── main/java/com/tasc/travel/
│       │   ├── TravelBackendApplication.java
│       │   ├── config/
│       │   │   ├── CorsConfig.java
│       │   │   └── DataSeeder.java
│       │   ├── controller/
│       │   │   └── PlaceController.java
│       │   ├── dto/
│       │   │   └── PlaceResponse.java
│       │   ├── entity/
│       │   │   └── Place.java
│       │   ├── exception/
│       │   │   ├── GlobalExceptionHandler.java
│       │   │   └── ResourceNotFoundException.java
│       │   ├── repository/
│       │   │   └── PlaceRepository.java
│       │   └── service/
│       │       ├── PlaceService.java
│       │       └── impl/PlaceServiceImpl.java
│       ├── main/resources/
│       │   ├── application.properties
│       │   └── static/images/
│       └── test/java/com/tasc/travel/
└── frontend/
    ├── pubspec.yaml
    ├── analysis_options.yaml
    ├── android/
    ├── web/
    ├── assets/images/
    ├── lib/
    │   ├── main.dart
    │   ├── config/api_config.dart
    │   ├── models/place.dart
    │   ├── services/place_service.dart
    │   ├── pages/
    │   │   ├── home_page.dart
    │   │   ├── place_detail_page.dart
    │   │   ├── saved_places_page.dart
    │   │   └── profile_page.dart
    │   └── widgets/
    │       ├── category_item.dart
    │       ├── destination_card.dart
    │       ├── home_bottom_nav.dart
    │       ├── home_header.dart
    │       ├── popular_destinations_grid.dart
    │       └── state_message_view.dart
    └── test/
```

## 1. Run Backend (Spring Boot)

```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

- Server runs at `http://localhost:8080`
- API `getAllPlace`: `GET http://localhost:8080/api/places/getAllPlace`
- Search API: `GET http://localhost:8080/api/places/search?keyword=Hoi`
- Place detail API: `GET http://localhost:8080/api/places/{id}`
- H2 Console: `http://localhost:8080/h2-console` (`jdbc:h2:mem:tasc_travel_db`, username: `sa`, password: empty)

## 2. Run Frontend (Flutter)

```powershell
cd frontend
flutter pub get
flutter run
```

- Android Emulator connects to `http://10.0.2.2:8080/api/places/getAllPlace`
- Web / Desktop connects to `http://localhost:8080/api/places/getAllPlace`
- Custom API host override: `flutter run --dart-define=API_BASE_URL=http://<LAN_IP>:8080`
