# TASC Travel

Flutter client and Spring Boot REST API for the SEM4 practical paper. Destinations load from `GET /api/places` and appear in a scrollable two-column grid. `GET /api/getAllPlace` remains available as the exam endpoint alias.

## Requirements

- Flutter 3.50 or newer
- Docker Desktop

## Start the database

From this directory, build and start PostgreSQL and the API:

```bash
docker compose up -d --build
```

PostgreSQL listens on port `5432` and the API listens on port `8080`. The compose file contains local development credentials and seeds six Vietnamese destinations.

## API routes

- `GET /api/places` or `GET /api/getAllPlace` returns every destination.
- `POST /api/places` creates a destination.
- `PUT /api/places/{id}` edits a destination.
- `PUT /api/places/{id}/favorite?favorite=true|false` changes its saved state.
- `DELETE /api/places/{id}` deletes a destination.

The Spring code is separated into entity, repository interface, service interface/implementation, and controller layers. `data.sql` seeds the sample destinations.

## Start the Flutter app

```bash
cd flutter_app
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8080
```

The default API URL targets the Android emulator. For an Android emulator, run `flutter run` without `-d chrome`. For a physical phone or a different host, pass the API machine's reachable address:

```bash
flutter run --dart-define=API_BASE_URL=http://192.168.1.10:8080
```

Use `http://localhost:8080` for an iOS simulator or Flutter web on the same computer. Keep the API running while using the app.

Search, favorites, and destination CRUD use the API. Hotel/flight booking and profile sign-in/register/account screens are demo UI flows only; they do not create reservations or authenticate a real account.
