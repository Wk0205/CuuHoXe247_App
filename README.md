# Ứng dụng Cứu Hộ Xe Máy & Ô Tô 24/7

Dự án ứng dụng di động hỗ trợ cứu hộ xe máy & ô tô 24/7 kết nối giữa **Khách hàng** và **Thợ cứu hộ / Gara**, sử dụng **Flutter** (Frontend) và **Node.js + Express + MySQL** (Backend).

## Tiến độ theo tuần

### Tuần 2 — Khởi tạo project & Màn hình đầu tiên
- Khởi tạo kiến trúc `FE_Flutter` và `BE`, bộ theme/màu sắc chuẩn (`AppColors`, `AppTheme`), `DioClient`, `TokenStorage`, `AuthProvider`.
- Dựng bộ màn hình khởi động & xác thực: **Splash**, **Welcome**, **Sign-in (Đăng nhập)**, **Sign-up (Đăng ký Khách hàng / Thợ Gara)**.
- Khởi tạo Backend API (`/api/v1/health`, `/api/v1/auth`).

### Tuần 3 — Dựng khung sườn điều hướng & Các màn hình chính trong app
- **Khung sườn điều hướng (`CustomerShell`)**: Thanh điều hướng dưới (`NavigationBar`) 4 tab (*Khám phá*, *Xe của tôi*, *Lịch sử SOS*, *Tài khoản*) dùng `IndexedStack` giữ nguyên trạng thái khi chuyển tab.
- **Màn hình Trang chủ / Khám phá (`CustomerHomeScreen`)**: Banner gọi cứu hộ khẩn cấp SOS 24/7, lưới chọn nhanh loại sự cố (tải từ API danh mục), danh sách đội cứu hộ & Gara nổi bật.
- **Màn hình Quản lý phương tiện (`MyVehiclesScreen`)**: Hiển thị danh sách xe máy/ô tô, thêm/sửa/xóa phương tiện qua BottomSheet, đặt xe mặc định khi gọi SOS.
- **Màn hình Lịch sử cứu hộ (`CustomerHistoryScreen`)**: Khung danh sách các chuyến cứu hộ kèm bộ lọc trạng thái (*Tất cả*, *Đang xử lý*, *Hoàn thành*, *Đã hủy*).
- **Màn hình Tài khoản & Hồ sơ (`ProfileScreen`)**: Thông tin cá nhân, vai trò, BottomSheet cập nhật hồ sơ, đổi mật khẩu và đăng xuất.
- **Backend mở rộng (`BE/`)**: Thêm các module API `/api/v1/users`, `/api/v1/vehicles`, `/api/v1/catalog` và bảng `vehicle_types`, `user_vehicles`, `incident_categories`, `service_pricings`.

## Cấu trúc thư mục
```text
CuuHoXe247_App/
├── BE/                         # Backend Node.js + Express + MySQL
│   ├── src/
│   │   ├── config/
│   │   ├── controllers/        # auth, user, vehicle, catalog
│   │   ├── middlewares/
│   │   ├── models/             # User, RescuerProfile, VehicleType, UserVehicle, IncidentCategory, ServicePricing
│   │   ├── routes/
│   │   ├── services/
│   │   ├── utils/
│   │   ├── validations/
│   │   ├── app.js
│   │   ├── database.sql
│   │   └── server.js
│   ├── .env.example
│   └── package.json
├── FE_Flutter/                 # Frontend Flutter
│   ├── lib/
│   │   ├── core/
│   │   ├── data/               # models & services (auth, catalog, vehicle)
│   │   ├── features/
│   │   │   ├── auth/           # Splash, Welcome, Login, Register
│   │   │   ├── customer/       # CustomerShell, Home, MyVehicles, History
│   │   │   └── shared/         # ProfileScreen
│   │   └── main.dart
│   ├── test/
│   └── pubspec.yaml
└── docs/screenshots/           # Ảnh chụp các màn hình
```

## Hướng dẫn chạy
```bash
# 1. Backend
cd BE
npm install
npm run dev

# 2. Frontend
cd FE_Flutter
flutter pub get
flutter run
```
