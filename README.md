# TASC Travel Application (Flutter + Spring Boot)

## Project Structure
- `backend/`: Spring Boot REST API providing `getAllPlace` (`/api/places/getAllPlace` and `/getAllPlace`) with JPA + H2 database and automatic seed data.
- `frontend/`: Flutter mobile application featuring `HomePage` (`lib/pages/home_page.dart`) with scrollable `Popular Destinations` loaded dynamically from `getAllPlace`.

## Running the Backend (Spring Boot)
```bash
cd backend
./gradlew bootRun
```
API endpoints:
- `GET http://localhost:8080/api/places/getAllPlace`
- `GET http://localhost:8080/getAllPlace`
- `GET http://localhost:8080/api/places/{id}`
- `GET http://localhost:8080/api/places/category/{category}`
- `GET http://localhost:8080/api/places/search?keyword=...`
- `PATCH http://localhost:8080/api/places/{id}/favorite`

## Running the Frontend (Flutter)
```bash
cd frontend
flutter pub get
flutter run
```
- On Android Emulator, `ApiConstants.baseUrl` automatically targets `http://10.0.2.2:8080`.
- On Web/Desktop/iOS Simulator, `ApiConstants.baseUrl` targets `http://localhost:8080`.
