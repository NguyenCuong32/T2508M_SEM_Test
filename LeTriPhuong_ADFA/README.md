# TASC Travel

Bài thi thực hành Introduction to Dart Programming: Flutter + Spring Boot.

## Yêu cầu

- JDK 17 trở lên (không cần cài Maven, không cần database)
- Flutter 3.47 trở lên và một máy ảo Android

## 1. Chạy backend

```powershell
cd LeTriPhuong_ADFA/backend
.\mvnw.cmd spring-boot:run
```

API:

- <http://localhost:8080/api/places/getAllPlace> (yêu cầu của đề)
- <http://localhost:8080/api/hotels/getAllHotel> (làm thêm)
- <http://localhost:8080/api/flights/getAllFlight> (làm thêm)

Dữ liệu nằm trong H2 (bộ nhớ), được nạp lại từ `data.sql` mỗi lần khởi động.

## 2. Chạy ứng dụng

```powershell
cd LeTriPhuong_ADFA/frontend
flutter run
```

Mặc định ứng dụng gọi `http://10.0.2.2:8080` (máy tính chủ, nhìn từ máy ảo Android).

Chạy trên Chrome hoặc thiết bị khác thì đổi địa chỉ:

```powershell
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8080
```

Chức năng làm thêm ngoài đề: màn hình Hotels và Flights, bấm tim để thích địa điểm
(giữ đến khi đóng ứng dụng), tìm địa điểm theo tên.

## 3. Kiểm thử

```powershell
cd LeTriPhuong_ADFA/backend
.\mvnw.cmd test
```

```powershell
cd LeTriPhuong_ADFA/frontend
flutter analyze
flutter test
```
