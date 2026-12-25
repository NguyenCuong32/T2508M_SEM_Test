# TASC Travel Mobile App

Full-stack travel application built with **Spring Boot 3 (Java 17+)** and **Flutter**.

## Project Structure

```text
.
├── backend/                     # Spring Boot 3 REST API (Maven + H2 + JPA)
│   └── src/main/java/com/tasc/travel/
│       ├── config/DataSeeder.java
│       ├── controller/PlaceController.java
│       ├── model/Place.java
│       ├── repository/PlaceRepository.java
│       └── service/
│           ├── PlaceService.java
│           └── impl/PlaceServiceImpl.java
├── frontend/                    # Flutter Mobile/Web App
│   └── lib/
│       ├── main.dart
│       ├── models/place_model.dart
│       ├── pages/home_page.dart
│       ├── services/place_service.dart
│       └── widgets/
│           ├── category_item.dart
│           └── destination_card.dart
└── README.md
```

## 1. Run Backend (Spring Boot)

Requires **Java 17+** (Maven Wrapper is included, so global Maven is not required).

### Windows (PowerShell / CMD)
```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

### macOS / Linux
```bash
cd backend
./mvnw spring-boot:run
```

- Server starts at `http://localhost:8080`
- Test API endpoint: `GET http://localhost:8080/api/places/getAllPlace`
- H2 Console (optional): `http://localhost:8080/h2-console` (JDBC URL: `jdbc:h2:mem:tasc_travel_db`, User: `sa`, Password: empty)

## 2. Run Frontend (Flutter)

Requires **Flutter SDK**.

```powershell
cd frontend
flutter pub get
flutter run
```

To run on Chrome (Web):
```powershell
flutter run -d chrome
```

### API URL Configuration
`lib/services/place_service.dart` automatically selects the right host:
- **Android Emulator**: `http://10.0.2.2:8080/api/places/getAllPlace`
- **Web / iOS Simulator / Desktop**: `http://localhost:8080/api/places/getAllPlace`
- **Physical Device**: pass your machine's LAN IP via `PlaceService(customBaseUrl: 'http://<YOUR_LAN_IP>:8080/api/places')`.
