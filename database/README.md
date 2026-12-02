# Cơ sở dữ liệu dùng chung

Toàn bộ ứng dụng dùng một database MySQL duy nhất: **`tuyen_sinh_10`**.

## Cài đặt trên máy thành viên

1. Khởi động MySQL trong XAMPP.
2. Mở phpMyAdmin → **Import** → chọn `database/tuyen_sinh_10.sql`.
3. Trong `includes/config.php`, cấu hình `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASS` theo máy. Tên database đã thống nhất là `tuyen_sinh_10`.

File `tuyen_sinh_10.sql` là schema và dữ liệu test đầy đủ cho Module 1–5. Đây là file duy nhất cần import trên máy mới; không import các script schema riêng theo module.

Khi có thay đổi schema, cập nhật trực tiếp file `tuyen_sinh_10.sql` rồi commit để cả nhóm dùng cùng cấu trúc.

## Database cũ

`standardize_existing_db.sql` chỉ dùng để chuyển database legacy sang tên cột chuẩn. Sao lưu trước khi chạy; sau đó import lại `tuyen_sinh_10.sql` để bổ sung schema các module.

Module 4 có các bảng nghiệp vụ mang tiền tố `M4_`, nhưng vẫn ở trong database `tuyen_sinh_10`. Mọi PHP module lấy kết nối từ `getDatabaseConnection()` trong `includes/config.php`.
