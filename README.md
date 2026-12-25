# DỰ ÁN TASC TRAVEL APP (FLUTTER + SPRING BOOT)

Dự án được phân chia rõ ràng 2 phần: **Front-end (Flutter)** và **Back-end (Spring Boot)**, áp dụng chuẩn thiết kế **Clean Architecture & SOLID**.

---

## 1. Cấu trúc Dự án (Folder Structure)

```text
E:\C#\finalC#\T2508M_SEM2_Test\
 ├── final_ADFD/                 <--- FRONT-END (Flutter App)
 │    ├── lib/
 │    │    ├── models/           (Place Model)
 │    │    ├── repositories/     (IPlaceRepository, ApiPlaceRepository, MockPlaceRepository)
 │    │    ├── controllers/      (PlaceController - State Management)
 │    │    ├── ui/               (HomePage, Place Cards, Categories, BottomNav)
 │    │    └── main.dart         (Dependency Injection)
 │    └── test/                  (Unit & Widget Tests)
 │
 └── final_backend_2/            <--- BACK-END (Spring Boot REST API)
      ├── src/main/java/com/example/demo/
      │    ├── models/Place.java
      │    ├── controllers/PlaceController.java  (API /api/places/getAllPlace)
      │    └── DemoApplication.java
      ├── src/test/java/com/example/demo/
      │    └── PlaceControllerTest.java
      ├── pom.xml
      └── build.gradle
```

---

## 2. Phần Back-end (Spring Boot API)
* **Thư mục:** `final_backend_2`
* **Công nghệ:** Java 17, Spring Boot 3
* **API Endpoint:** `GET http://localhost:8080/api/places/getAllPlace`
* **Cấu hình CORS:** Đã bật `@CrossOrigin(origins = "*")` cho phép Flutter kết nối không bị chặn.

### Cách chạy Back-end:
Mở dự án `final_backend_2` trong IntelliJ / Eclipse hoặc chạy terminal:
```bash
cd final_backend_2
# Nếu dùng Maven:
mvn spring-boot:run

# Hoặc Run trực tiếp file DemoApplication.java trong IDE
```

---

## 3. Phần Front-end (Flutter App)
* **Thư mục:** `final_ADFD`
* **Công nghệ:** Flutter, Dart, Clean Architecture & SOLID Principles.
* **Tương tác UI:**
  - Danh sách địa điểm dạng **Scrollable Grid**.
  - Bấm chọn danh mục (Hotels, Flights, All).
  - Bấm vào Card địa điểm mở Modal xem chi tiết.
  - Bấm vào biểu tượng Trái tim để chọn Yêu thích.
  - Chuyển tab dưới thanh Bottom Navigation.
  - **Tự động Fallback:** Nếu chưa bật Backend Spring Boot, Flutter tự chuyển sang Dữ liệu mẫu (Mock) để ứng dụng không bị Crash hay báo lỗi!

### Cách chạy Front-end:
```bash
cd final_ADFD
flutter run
```

---

## 4. Áp dụng Nguyên lý SOLID
1. **S (Single Responsibility):** Tách biệt Model, Repository, Controller và UI.
2. **O (Open/Closed):** Dễ dàng mở rộng thêm phương thức tải dữ liệu mới mà không sửa mã nguồn Controller hay UI.
3. **L (Liskov Substitution):** `ApiPlaceRepository` và `MockPlaceRepository` có thể thay thế hoàn toàn cho nhau qua `IPlaceRepository`.
4. **I (Interface Segregation):** Interface chỉ chứa đúng hàm `getAllPlaces()` cần thiết.
5. **D (Dependency Inversion):** Controller phụ thuộc vào abstraction (`IPlaceRepository`), không phụ thuộc vào class cụ thể.
