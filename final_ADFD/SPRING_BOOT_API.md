# TASC Travel App — Spring Boot Backend & Flutter Frontend (SOLID Architecture)

Dự án hoàn thiện đầy đủ 3 yêu cầu bài thi cùng toàn bộ luồng tương tác (tìm kiếm, lọc, sắp xếp, yêu thích, đặt chuyến, hủy đặt, đồng bộ backend):
1. **Create `home_page`** với vùng **Popular Destinations** cuộn được (`GridView` trong `Expanded` + `RefreshIndicator`), khớp mockup đề thi.
2. **Create API `getAllPlace`**: `GET /api/places/getAllPlace` cùng các endpoint mở rộng `/api/places/search`, `/api/places/{id}`, và `/api/bookings`.
3. **Call API `getAllPlace` to load dynamic data for `home_page`** từ Flutter theo kiến trúc **SOLID + Dependency Injection**.

---

## API Endpoints (Spring Boot Backend — cổng `8080`)

| Method | Endpoint | Mô tả |
|--------|----------|-------|
| `GET` | `/api/places/getAllPlace` | Lấy danh sách toàn bộ 6 địa điểm (Task 2) |
| `GET` | `/api/places/search?category=...&keyword=...` | Lọc theo danh mục và từ khóa (tên/vị trí) |
| `GET` | `/api/places/{id}` | Xem chi tiết địa điểm theo ID (`404` nếu không có) |
| `GET` | `/api/bookings` | Lấy danh sách đơn đặt chuyến |
| `POST` | `/api/bookings` | Tạo đơn đặt chuyến mới (`201 Created`, tự tính `totalPrice`) |
| `DELETE` | `/api/bookings/{id}` | Hủy đơn đặt chuyến (`204 No Content`) |

---

## Các màn hình Flutter Frontend (4 Tab hoàn chỉnh)

1. **HOME**: Khớp mockup bài thi (`Hi Guy!`, `Where are you going next?`, thanh tìm kiếm có nút xóa nhanh, 3 danh mục `Hotels`/`Flights`/`All`, **Popular Destinations** cuộn độc lập trong `Expanded` kèm kéo-để-làm-mới).
2. **SEARCH**: Tìm kiếm theo tên hoặc vị trí, lọc theo danh mục, sắp xếp (`Featured`, `Top Rated`, `Lowest Price`, `A-Z`), đếm kết quả và nút `Reset Filters`.
3. **BOOKING**: Chuyển đổi giữa **My Bookings** (xem danh sách, hủy đặt chuyến) và **Favorites** (lưới địa điểm đã thả tim).
4. **PROFILE**: Hiển thị thống kê trực tiếp (`Destinations`, `Favorites`, `Bookings`), trạng thái kết nối Spring Boot API, nút **Sync with Backend**, và lối tắt điều hướng nhanh.

### Luồng chi tiết & đặt chỗ
- Nhấn thẻ địa điểm → mở **PlaceDetailDialog** (ảnh, vị trí, đánh giá, danh mục, giá/đêm, mô tả, nút thả tim, nút **Book Now**).
- Nhấn **Book Now** → mở **BookingFormDialog** (nhập tên khách, chọn ngày check-in bằng `DatePicker`, tăng/giảm số khách, tính tổng tiền tự động) → gửi `POST /api/bookings`.

---

## Kiểm thử & Chạy ứng dụng

### Flutter
```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=5555
```
Chạy trên Android Emulator (`Pixel_7_Pro`):
```bash
flutter run -d android
```

### Spring Boot Backend
```bash
cd backend
mvn spring-boot:run
mvn test
```
*(Nếu dùng JDK/JBR thủ công khi chưa cài Maven, chọn JDK 17+ như `E:\Adroid\jbr`.)*
