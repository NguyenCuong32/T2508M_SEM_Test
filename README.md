# TASC Travel

Bài thực hành Flutter và Spring Boot. Trang chủ tải danh sách từ API `getAllPlace` và hiển thị các điểm đến phổ biến trong lưới cuộn dọc. Có thể tìm theo tên hoặc địa danh, lọc gợi ý, xem mô tả và lưu điểm đến trong phiên đang mở.

## Chạy project

Cần JDK 17 trở lên và Flutter SDK 3.50.3 (Dart 3.14.3). Maven Wrapper nằm sẵn trong thư mục `backend`. Dữ liệu mẫu và ảnh minh họa tạo bằng ImageGen được đóng gói cùng backend, nên có thể chạy ngay mà không cần cài cơ sở dữ liệu.

### 1. Khởi động Spring Boot

Mở terminal tại thư mục gốc rồi chạy:

```powershell
cd backend
.\mvnw.cmd spring-boot:run
```

Mở [API getAllPlace](http://localhost:8080/api/places/getAllPlace) để xem danh sách JSON. Trên macOS hoặc Linux, dùng `sh ./mvnw spring-boot:run`.

### 2. Chạy Flutter

Mở terminal thứ hai tại thư mục gốc:

```powershell
cd mobile
flutter pub get
flutter run -d chrome
```

Để chạy trên Android Emulator, mở máy ảo, xem ID với `flutter devices` rồi chạy `flutter run -d <device-id>`. Ứng dụng dùng `http://10.0.2.2:8080` trên máy ảo Android và `http://localhost:8080` trên Chrome.

Khi dùng điện thoại Android thật, cho máy tính và điện thoại vào cùng mạng rồi truyền địa chỉ IP của máy tính. Ví dụ:

```powershell
flutter run -d <device-id> --dart-define=API_BASE_URL=http://192.168.1.10:8080
```

Thay IP mẫu bằng IP của máy tính. Cấu hình Android cho phép HTTP nội bộ ở bản debug. Nếu triển khai bản release Android, cấu hình `API_BASE_URL` tới máy chủ HTTPS.

## Cấu trúc dự án

```text
mobile/
  lib/
    main.dart                          Điểm khởi chạy Flutter
    app/travel_app.dart                MaterialApp và theme
    features/places/
      data/                            Place và HTTP client PlaceApi
      presentation/pages/              Trang chủ
      presentation/widgets/            Thẻ điểm đến và chi tiết
  android/                             Cấu hình build Android
  web/                                 Cấu hình build web

backend/
  src/main/java/com/tasc/travel/
    TravelApplication.java             Điểm khởi chạy Spring Boot
    config/                            Cấu hình CORS
    place/
      controller/                      HTTP endpoint
      service/                         Đọc và cung cấp danh sách điểm đến
      model/                           Kiểu dữ liệu Place
  src/main/resources/
    data/places.json                   Dữ liệu điểm đến
    static/images/                     Ảnh phục vụ qua HTTP
```

## Luồng dữ liệu

1. Spring Boot đọc `backend/src/main/resources/data/places.json` khi khởi động.
2. `GET /api/places/getAllPlace` trả mảng JSON với `id`, `name`, `location`, `description`, `imagePath` và `categories`. Ảnh được phục vụ dưới `/images/`.
3. Flutter gọi API qua `PlaceApi`, chuyển JSON thành `Place` rồi hiển thị bằng lưới trong `HomePage`. Kéo xuống để tải lại hoặc dùng nút **Thử lại** nếu kết nối lỗi.

Các mục **Khách sạn** và **Chuyến bay** lọc các gợi ý đã được gắn nhãn trong dữ liệu mẫu. Khi sửa danh sách điểm đến hoặc đường dẫn ảnh, khởi động lại backend rồi tải lại trang để xem thay đổi.
