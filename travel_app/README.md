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

Trang HOME hiển thị danh sách cuộn hai cột. Tìm theo tên hoặc chọn biểu tượng kính lúp ở thanh dưới để lọc theo City, Nature, Beach. Chọn All để trở về danh sách đầy đủ. Hotels hiển thị 16 khách sạn mẫu từ MySQL. Flights hiển thị 16 chuyến bay mẫu từ MySQL. Biểu tượng cặp mở danh sách Saved. Nhấn trái tim để thay đổi danh sách Saved trong phiên hiện tại. Khi mở lại ứng dụng, trạng thái yêu thích lấy từ MySQL. Phân loại được đặt trong lib/models/place.dart dựa trên tên ảnh vì API chưa có trường category.

Ảnh lưu trong assets/images. Xem thông tin bản quyền tại assets/credits.txt hoặc biểu tượng người ở thanh dưới.

## Đặt phòng mô phỏng

Chọn một địa điểm rồi bấm Book a room, hoặc chọn khách sạn trong Hotels, chọn ngày nhận và trả phòng cùng số khách, xem tổng tiền rồi bấm Confirm booking. Mỗi phòng chứa tối đa 2 khách. Mỗi đơn có thể đặt 1 đến 8 khách trong 1 đến 30 đêm. Ngày nhận phòng tính theo giờ Việt Nam.

GET /api/places/getAllPlace trả kèm danh sách hotels của từng địa điểm. POST /api/bookings kiểm tra giá, tính lại tổng tiền và lưu vào bảng bookings. Khi gửi lại cùng yêu cầu, giữ nguyên requestId để tránh đơn trùng. Đây là tính năng mô phỏng, không kiểm tra tồn phòng thực tế, không thu tiền và không liên hệ khách sạn.

## Đặt vé máy bay mô phỏng

Chạm vào địa điểm rồi chọn Book a flight để xem hai chuyến đến khu vực đó. Mục Flights hiển thị tất cả chuyến. Chọn chuyến, ngày bay và số hành khách (1–9), kiểm tra tổng tiền rồi nhấn Confirm flight. Các chuyến mẫu lặp lại hằng ngày trong vòng 365 ngày theo giờ Việt Nam. Nếu thành phố hạ cánh khác điểm đến, hành khách tự di chuyển chặng còn lại.

GET /api/places/getAllPlace trả về flights cho từng địa điểm. POST /api/flight-bookings kiểm tra ngày, giờ, số khách và giá, sau đó lưu vào flight_bookings. Gửi lại cùng requestId và thông tin sẽ trả về cùng một mã. Không phát hành vé thật hoặc thu tiền.
