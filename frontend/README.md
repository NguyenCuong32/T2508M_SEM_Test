# TASC Travel Mobile App (Flutter)

## Structure
- `lib/constants/`: API endpoints, color palette, shared text styles.
- `lib/models/`: Data models (`Place`).
- `lib/services/`: API client (`PlaceService`) calling `getAllPlace`.
- `lib/widgets/`: Reusable UI components (`HomeHeader`, `CategorySelector`, `PlaceCard`, `PopularDestinationsSection`, `HomeBottomNavBar`).
- `lib/pages/`: Screens (`HomePage`, `PlaceDetailPage`).
- `lib/main.dart`: Application entry point.

## Run
```bash
flutter pub get
flutter run
```
