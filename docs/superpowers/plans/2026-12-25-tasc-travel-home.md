# TASC Travel home_page Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ứng dụng Flutter hiện `home_page` với địa điểm lấy từ API `getAllPlace` của Spring Boot.

**Architecture:** Backend Spring Boot + H2 trong bộ nhớ, nạp `data.sql`, phục vụ luôn ảnh tĩnh. App Flutter gọi API qua `PlaceService`, hiển thị bằng `FutureBuilder`.

**Tech Stack:** Java 17, Spring Boot 3.x, Spring Data JPA, H2, Maven wrapper; Flutter 3.47.6, package `http`.

**Spec:** `docs/superpowers/specs/2026-12-25-tasc-travel-home-design.md`

## Global Constraints

- Thư mục: `LeTriPhuong_ADFA/backend`, `LeTriPhuong_ADFA/frontend`, `LeTriPhuong_ADFA/README.md`.
- `GET /api/places/getAllPlace` → 200, mảng `{id,name,rating,imageUrl}` sắp theo `id`; `imageUrl` tương đối.
- Địa chỉ server mặc định `http://10.0.2.2:8080`, đổi bằng `--dart-define=API_BASE_URL=...`.
- Thư viện Flutter ngoài duy nhất: `http`. Ảnh tự tạo, không link ngoài.
- Chỉ lưới Popular Destinations cuộn.
- Không commit khi người dùng chưa yêu cầu.

## Review Focus

- Server tắt: màn hình báo lỗi, nút "Retry" gọi lại được (Task 3).
- Server treo: hết 10 giây thì báo lỗi, không xoay mãi (Task 3, `timeout`).
- `rating` là số nguyên trong JSON (`4`): không được lỗi ép kiểu (Task 3).
- Màn hình nhỏ 360x640: không tràn layout (Task 3).
- Mở bàn phím ở ô tìm kiếm: không tràn layout (Task 3).

---

### Task 1: Backend `getAllPlace`

**Files:** `backend/pom.xml`, wrapper, `src/main/java/com/tasc/travel/{TravelApplication,entity/Place,repository/PlaceRepository,service/PlaceService,controller/PlaceController,config/WebConfig}.java`, `src/main/resources/{application.properties,data.sql}`, test `src/test/java/com/tasc/travel/controller/PlaceControllerTest.java`

**Interfaces (Produces):** `Place(Long id, String name, double rating, String imageUrl)`; `List<Place> PlaceService.getAllPlace()`; ảnh tại `/images/{hoi-an,sai-gon,ha-noi,da-nang,da-lat,phu-quoc}.png`.

- [ ] Viết test `getAllPlace_returnsSixPlacesOrderedById`: status 200, `$.length()==6`, `$[0].name=="Hoi An"`, `$[0].rating==4.0`, `$[0].imageUrl=="/images/hoi-an.png"`, `$[1].name=="Sai Gon"`, `$[1].rating==4.5`; test `getAllPlace_allowsCors`.
- [ ] Chạy `./mvnw test`, thấy FAIL.
- [ ] Viết entity, repository (`findAll(Sort.by("id"))`), service, controller, `WebConfig` (CORS `/api/**`, `/images/**`), `data.sql` với `spring.jpa.defer-datasource-initialization=true`.
- [ ] `./mvnw test` PASS.

### Task 2: Ảnh minh họa

**Files:** `backend/src/main/resources/static/images/*.png` (6 ảnh 600x800), script sinh ảnh để trong scratchpad.

- [ ] Vẽ bằng Pillow, mỗi địa điểm một cảnh riêng; phần dưới đủ tối để chữ trắng đọc được.
- [ ] Mở xem lại ảnh; chạy server và `GET /images/hoi-an.png` trả 200 `image/png`.

### Task 3: App Flutter

**Files:** `frontend/lib/{main.dart,config/api_config.dart,models/place.dart,services/place_service.dart,pages/home_page.dart,widgets/{home_header,search_box,category_item,place_card,bottom_nav}.dart}`, `android/app/src/main/AndroidManifest.xml`, tests `test/{place_test,place_service_test,home_page_test}.dart`

**Interfaces:** `Place.fromJson(Map<String,dynamic>)`; `PlaceService({http.Client? client, String? baseUrl})` với `Future<List<Place>> getAllPlace()` (ném `Exception` khi không phải 200; timeout 10 giây); `HomePage({PlaceService? placeService})`.

- [ ] `flutter create --platforms=android,web --org com.tasc --project-name tasc_travel frontend`, `flutter pub add http`.
- [ ] Viết test: `fromJson` nhận `rating: 4` → `4.0`; service trả danh sách khi 200, ném lỗi khi 500; `home_page` hiện "Hoi An" và "4.0"; hiện "Retry" khi lỗi, bấm thì tải lại được; rỗng hiện "No destinations yet"; 360x640 và bàn phím mở không overflow.
- [ ] `flutter test`, thấy FAIL.
- [ ] Viết model, service, widget, trang; thêm quyền `INTERNET` và `usesCleartextTraffic="true"`.
- [ ] `flutter test` PASS, `flutter analyze` không lỗi, `dart format` sạch.

### Task 4: Nghiệm thu và README

- [ ] Chạy backend, mở máy ảo `Pixel_7_Pro`, `flutter run`; chụp màn hình, cuộn lưới, chụp lại.
- [ ] Tắt server, mở lại app: thấy lỗi; bật server, bấm Retry: thấy dữ liệu.
- [ ] README: lệnh chạy backend, app, test.
