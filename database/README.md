# Database dùng chung của nhóm

Toàn bộ ứng dụng kết nối vào **một database MySQL: `tuyen_sinh_10`**. Không tạo database riêng cho từng module.

## Cài đặt máy mới

1. Khởi động MySQL trong XAMPP.
2. Mở phpMyAdmin, chọn **Import**.
3. Import `database/team_shared_schema_seed.sql`.
4. Trong `includes/config.php`, chỉ cấu hình `DB_HOST`, `DB_PORT`, `DB_USER` và `DB_PASS` theo máy. Tên database thống nhất là `tuyen_sinh_10`.

File tổng hợp tạo schema và dữ liệu test cho Module 1–5. Các file `module*_schema_seed.sql` và `module4.sql` là phần nguồn theo module; không import riêng lẻ trên máy mới.

Khi cập nhật một phần schema, sửa file nguồn tương ứng rồi chạy:

```powershell
powershell -ExecutionPolicy Bypass -File database/build_team_shared_schema.ps1
```

Sau đó commit cả file nguồn đã sửa và file tổng hợp mới. Các thành viên chỉ cần import lại `team_shared_schema_seed.sql` trên database test mới. Script dùng `CREATE IF NOT EXISTS`/`INSERT IGNORE` ở các seed chính; khi cần làm sạch dữ liệu test, sao lưu rồi xóa database test trước khi import lại.

## Database cũ

`standardize_existing_db.sql` chỉ dành cho database legacy của nhóm cần đổi tên cột để khớp schema chuẩn. Sao lưu database trước khi chạy migration. Migration không phải bước cài đặt máy mới.

## Quy tắc nhóm

- Tất cả module dùng `getDatabaseConnection()` trong `includes/config.php` và database `tuyen_sinh_10`.
- Không thêm một tên database hoặc kết nối riêng trong backend module.
- Module 4 có các bảng nghiệp vụ tiền tố `M4_`, nhưng chúng vẫn nằm trong database chung `tuyen_sinh_10`.
- `modules/module4.php` chỉ là URL tương thích cũ và chuyển tiếp đến `modules/module4/index.php`.
- Tài khoản mẫu/mật khẩu kiểm thử được ghi trong các file schema; không dùng chúng khi triển khai thật.
