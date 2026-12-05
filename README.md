# Ứng dụng Cứu Hộ Xe Máy & Ô Tô 24/7 (Bài tập Tuần 2)

## 1. Giới thiệu
Dự án xây dựng ứng dụng di động hỗ trợ cứu hộ xe máy & ô tô 24/7 kết nối giữa **Khách hàng** và **Thợ cứu hộ / Gara**, sử dụng **Flutter** (Frontend) và **Node.js + Express + MySQL** (Backend).

Trong **Tuần 2 (Bài tập số 2)**, nhóm đã hoàn thành việc khởi tạo cấu trúc project, thiết lập bộ giao diện chuẩn (`AppColors`, `AppTheme`) và xây dựng các màn hình đầu tiên cùng luồng xác thực cơ bản:
- **Splash Screen (`splash_screen.dart`)**: Màn hình khởi động hiển thị logo, tên thương hiệu *CỨU HỘ 24/7* và trạng thái kiểm tra phiên đăng nhập.
- **Welcome Screen (`welcome_screen.dart`)**: Màn hình chào mừng giới thiệu tính năng cốt lõi và điều hướng sang Đăng nhập / Đăng ký.
- **Sign-in Screen (`login_screen.dart`)**: Màn hình đăng nhập bằng Số điện thoại hoặc Email + Mật khẩu, kiểm tra hợp lệ biểu mẫu (validation), hiển thị/ẩn mật khẩu, ghi nhớ đăng nhập.
- **Sign-up Screen (`register_screen.dart`)**: Màn hình đăng ký tài khoản theo vai trò (*Khách hàng* hoặc *Thợ / Gara* kèm biểu mẫu hồ sơ KYC đối tác).
- **Backend Auth Starter (`BE/`)**: Khởi tạo Express API (`/api/v1/health`, `/api/v1/auth/register`, `/api/v1/auth/login`, `/api/v1/auth/me`), Sequelize ORM & MySQL (`users`, `rescuer_profiles`).

## 2. Cấu trúc thư mục
```text
CuuHoXe247_BaiTap2/
├── BE/                         # Backend Node.js + Express + MySQL (Auth & Health)
│   ├── src/
│   │   ├── config/
│   │   ├── controllers/
│   │   ├── middlewares/
│   │   ├── models/
│   │   ├── routes/
│   │   ├── services/
│   │   ├── utils/
│   │   ├── validations/
│   │   ├── app.js
│   │   ├── database.sql
│   │   └── server.js
│   ├── .env.example
│   └── package.json
└── FE_Flutter/                 # Frontend Flutter
    ├── lib/
    │   ├── core/               # Theme, Colors, Dio client, TokenStorage, Common widgets
    │   ├── data/               # UserModel, RescuerProfileModel, AuthService
    │   ├── features/
    │   │   ├── auth/           # AuthProvider, Splash, Welcome, Login, Register
    │   │   └── home/           # Màn hình sau đăng nhập (Placeholder Tuần 2)
    │   └── main.dart
    ├── test/
    └── pubspec.yaml
```

## 3. Hướng dẫn chạy nhanh
### Backend (`BE/`)
1. Tạo database từ `BE/src/database.sql` trong MySQL.
2. Tạo file `BE/.env` từ `BE/.env.example` và điền thông tin MySQL.
3. Chạy:
   ```bash
   cd BE
   npm install
   npm run dev
   ```

### Frontend (`FE_Flutter/`)
```bash
cd FE_Flutter
flutter pub get
flutter run
```
