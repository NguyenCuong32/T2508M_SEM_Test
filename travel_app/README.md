# Travel App

## Backend và MySQL

Mở Docker Desktop. Trong PowerShell, chuyển đến thư mục travel_backend. Tạo file .env trước khi khởi động MySQL lần đầu. Giữ nguyên file này khi sử dụng lại volume cũ.

```powershell
if (!(Test-Path .env)) { "DB_PASSWORD=$([guid]::NewGuid().ToString('N'))" | Set-Content .env -Encoding ascii }
docker compose up -d --wait
.\mvnw.cmd spring-boot:run
```

Hoặc mở travel_backend bằng IntelliJ IDEA, dùng JDK 21 và chạy TravelApplication từ thư mục travel_backend. Chỉ chạy một backend trên cổng 8080.

MySQL 8.4 dùng 127.0.0.1:3306, database travel_db, tài khoản travel. Mật khẩu nằm trong file .env của máy này. Không chia sẻ file đó.

Dữ liệu nằm trong volume travel_data. Hibernate tạo bảng places. Khi khởi động, src/main/resources/data.sql thêm 8 địa điểm nếu bảng trống. Trường image là tên file ảnh.

- Kiểm tra API bằng trình duyệt tại http://127.0.0.1:8080/api/places/getAllPlace
- Android Emulator dùng http://10.0.2.2:8080/api/places/getAllPlace
- Chạy kiểm thử độc lập trên H2 bằng `.\mvnw.cmd test`.
- Dừng MySQL bằng `docker compose stop` sau khi dừng backend.

## Flutter

Mở thư mục travel_app trong Android Studio, chọn máy ảo Android và chạy lib/main.dart.
Chạy kiểm thử bằng lệnh `flutter test` trong thư mục travel_app.
Chạy bản debug trên Android Emulator khi backend đang hoạt động. HomePage gọi GET /api/places/getAllPlace. Nếu mất kết nối, khởi động backend rồi nhấn Try again. Có thể đổi máy chủ bằng tham số --dart-define=API_URL=http://10.0.2.2:8080.

Trang HOME hiển thị danh sách cuộn hai cột. Tìm theo tên hoặc chọn biểu tượng kính lúp ở thanh dưới để lọc theo City, Nature, Beach. Chọn All để trở về danh sách đầy đủ. Hotels và Flights mở hai danh sách mẫu, mỗi danh sách có 4 mục. Chọn Lowest price để sắp xếp giá tăng dần. Dữ liệu trong lib/models/travel_offer.dart chỉ để minh họa, ảnh là ảnh điểm đến. Ứng dụng chưa hỗ trợ đặt phòng hoặc mua vé. Biểu tượng cặp mở danh sách Saved. Nhấn trái tim để thay đổi danh sách Saved trong phiên hiện tại. Khi mở lại ứng dụng, trạng thái yêu thích lấy từ MySQL. Phân loại được đặt trong lib/models/place.dart dựa trên tên ảnh vì API chưa có trường category.

Ảnh lưu trong assets/images. Xem thông tin bản quyền tại assets/credits.txt hoặc biểu tượng người ở thanh dưới.
