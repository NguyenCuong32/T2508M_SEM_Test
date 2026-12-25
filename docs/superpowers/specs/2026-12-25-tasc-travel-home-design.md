# Thiết kế: TASC Travel, màn hình `home_page`

## Mục đích

Bài thi thực hành Introduction to Dart Programming (60 phút, 15 điểm). Công ty TASC muốn một
ứng dụng di động Flutter + Spring Boot. Người chấm phải clone về và chạy được ngay.

| Điểm | Tiêu chí |
|---|---|
| 3 | API `getAllPlace` |
| 5 | Giao diện `home_page`, Popular Destinations cuộn được |
| 5 | Gọi `getAllPlace`, hiển thị dữ liệu động |
| 2 | Quy chuẩn viết code |

## Mục tiêu và ngoài phạm vi

**Mục tiêu:** đạt đủ bốn tiêu chí, không cần cài database, chạy trên máy ảo Android.

**Không làm:** tìm kiếm, lọc theo danh mục, lưu yêu thích, các tab khác, đăng nhập, API thêm/sửa/xóa.
Các phần đó chỉ là giao diện.

**Coi là thất bại nếu:** phải cấu hình gì thêm mới chạy được, ảnh phụ thuộc link ngoài,
hoặc dữ liệu trên màn hình bị viết cứng trong Flutter.

## Ràng buộc

- Máy hiện có Flutter 3.47.6, Dart 3.13.5, Java 17. Chưa cài Maven nên dùng Maven wrapper.
- Chưa có ảnh giao diện mẫu; dựng theo mô tả trong file đề.

## Các phương án đã cân nhắc

| Phương án | Được | Mất |
|---|---|---|
| **A. H2 trong bộ nhớ (đã chọn)** | Clone là chạy | Dữ liệu nạp lại mỗi lần khởi động |
| B. MySQL (XAMPP) | Giống dự án thật | Người chấm phải bật MySQL và import `.sql` |
| C. Danh sách viết cứng | Nhanh nhất | API quá sơ sài, dễ bị trừ điểm |

Chọn A vì đề không yêu cầu database cụ thể.

## Cấu trúc thư mục

```
LeTriPhuong_ADFA/
  backend/    Spring Boot (Maven wrapper, Java 17)
  frontend/   Flutter
  README.md   cách chạy
```

## Backend

- Endpoint: `GET /api/places/getAllPlace`, trả `200` và mảng JSON sắp theo `id`.
- Mỗi phần tử: `{ "id": 1, "name": "Hoi An", "rating": 4.0, "imageUrl": "/images/hoi-an.png" }`.
  `imageUrl` là đường dẫn tương đối.
- Lớp: `PlaceController`, `PlaceService`, `PlaceRepository` (Spring Data JPA), `Place` (entity).
- Dữ liệu mẫu nạp bằng `data.sql`, 6 địa điểm để lưới đủ dài mà cuộn: Hoi An (4.0), Sai Gon (4.5),
  Ha Noi (4.7), Da Nang (4.6), Da Lat (4.4), Phu Quoc (4.8).
- Ảnh đặt ở `resources/static/images/`. Ảnh là hình minh họa tự tạo, không tải từ mạng.
- Cho phép CORS trên endpoint này và trên `/images/**` để chạy được cả bản web.

## Frontend

```
lib/
  main.dart
  config/api_config.dart       địa chỉ server
  models/place.dart            fromJson
  services/place_service.dart  getAllPlace()
  pages/home_page.dart
  widgets/                     home_header, search_box, category_item, place_card, bottom_nav
```

- Bố cục từ trên xuống: header tím bo góc dưới ("Hi Guy!", "Where are you going next?"),
  ô tìm kiếm đè mép header, 3 nút Hotels (cam nhạt), Flights (hồng nhạt), All (xanh ngọc nhạt),
  tiêu đề "Popular Destinations", lưới 2 cột, thanh điều hướng 4 icon (HOME đang chọn).
- Chỉ lưới địa điểm cuộn; header, ô tìm kiếm và danh mục đứng yên.
- Card: ảnh bo góc, tim ở góc trên phải, tên và sao + điểm ở góc dưới trái.
- Trạng thái: đang tải (vòng xoay), lỗi (thông báo + nút thử lại), rỗng (thông báo),
  ảnh lỗi (ô màu thay thế).
- Địa chỉ server mặc định `http://10.0.2.2:8080`, đổi được bằng `--dart-define=API_BASE_URL=...`.
- Android phải cho phép HTTP không mã hóa và quyền INTERNET.
- Thư viện ngoài duy nhất: `http`. Quản lý trạng thái bằng `FutureBuilder`/`setState`.

## Quy chuẩn và kiểm thử

- Java theo quy ước Spring; Dart qua `dart format` và `flutter analyze` không lỗi.
- Test backend: `getAllPlace` trả đủ 6 địa điểm, đúng trường.
- Test Flutter: `Place.fromJson`; `home_page` với service giả (hiện danh sách, hiện lỗi).
- Nghiệm thu: chạy server, chạy app trên máy ảo, chụp màn hình và cuộn thử.

## Người làm tự quyết

Phiên bản Spring Boot 3.x, mã màu cụ thể, kích thước và khoảng cách, cách vẽ ảnh minh họa.

## Bổ sung: Hotels và Flights (đã duyệt phương án A)

Ngoài phạm vi chấm điểm, chỉ để xem (không đặt phòng, đặt vé). Đã cân nhắc: (A) màn hình riêng
lấy dữ liệu từ API mới, đã chọn; (B) dữ liệu viết sẵn trong Flutter; (C) lọc lưới địa điểm.

- `GET /api/hotels/getAllHotel` → `{id,name,city,stars,pricePerNight}` sắp theo `id`, 4 khách sạn.
- `GET /api/flights/getAllFlight` → `{id,airline,origin,destination,departureTime,price}`, 4 chuyến.
- Giá là số nguyên VND. Tên khách sạn và hãng bay là tên giả.
- Bấm Hotels/Flights trên trang chủ mở màn hình danh sách, có nút quay lại. Nút All giữ nguyên.
- Ba màn hình dùng chung phần đang tải, lỗi + Retry, rỗng.
- Bấm tim trên thẻ để thích hoặc bỏ thích (tim đỏ). Chỉ giữ đến khi đóng ứng dụng, không lưu lên server.
- Ô tìm kiếm lọc lưới địa điểm theo tên khi gõ (không phân biệt hoa thường, dấu, khoảng trắng).
