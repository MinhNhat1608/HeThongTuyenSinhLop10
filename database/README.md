# CSDL dùng chung

Toàn hệ thống dùng database `tuyen_sinh_10`.

## Máy mới

Import `database/tuyen_sinh_10.sql` trong phpMyAdmin.

Để nạp đúng bản chụp dữ liệu hiện tại của MySQL, import `database/tuyen_sinh_10_export.sql`. File này gồm schema, dữ liệu, view và stored procedure đã dump từ `tuyen_sinh_10`.

## Máy đã có database

Chọn `tuyen_sinh_10` trong phpMyAdmin, mở tab SQL và chạy:

```text
database/migrations/20261203_hcm_school_locality.sql
```

Migration bổ sung bảng địa bàn `PHUONG_XA` với đầy đủ 168 phường, xã, đặc khu của TP.HCM; thêm khóa `TRUONG_THPT.maPhuongXa`; và nhập danh mục trường THPT đầy đủ. Có thể chạy lại an toàn.

Danh mục địa bàn gồm 113 phường, 54 xã và 1 đặc khu. Danh sách trường lấy từ MySQL, không viết cứng trong PHP. Sức chứa trường nằm trong khoảng 300–500; bốn trường `THPT01`, `THPT02`, `THPT03`, `HCM79_227` lần lượt có sức chứa 300, 350, 400, 450 và được để trống chỉ tiêu KH2027 để tự cấu hình. Các trường còn lại được tạo sẵn chỉ tiêu Hệ Thường bằng sức chứa của trường trong `CHI_TIEU_TUYEN_SINH`.
