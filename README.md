# T2508M_SEM_Test

Ứng dụng du lịch gồm API Spring Boot và giao diện Flutter.

## Chạy backend

```powershell
cd backend
mvn spring-boot:run
```

API: `http://localhost:8080/api/places/getAllPlace`

## Chạy frontend

Nếu chưa có các thư mục nền tảng `android` và `web`, chạy một lần trong `frontend`:

```powershell
flutter create --platforms=android,web .
```

```powershell
cd frontend
flutter run
```

Với Flutter Web, chạy `flutter run -d chrome`. Backend phải đang hoạt động trước khi mở ứng dụng.
