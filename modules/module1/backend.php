<?php
// modules/module1/backend.php
// Tầng Control, Entity & Xử lý Excel - Module 1: Hồ sơ & Nguyện vọng

$configPath = __DIR__ . '/../../includes/config.php';
if (file_exists($configPath)) {
    require_once $configPath;
} elseif (session_status() === PHP_SESSION_NONE) {
    session_start();
}

function getModule1PDO(): PDO
{
    return getDatabaseConnection();
}

function m1GenerateShortId(string $prefix): string
{
    $maxLen = max(1, 10 - strlen($prefix));
    $rand = strtoupper(substr(bin2hex(random_bytes(5)), 0, $maxLen));
    return $prefix . $rand;
}

/**
 * Tạo bộ sinh mã tuần tự dạng <prefix><số đệm 0>, bỏ qua mã ngẫu nhiên dài >= 5 chữ số.
 */
function m1CreateSequentialGenerator(PDO $db, string $table, string $column, string $prefix, int $padWidth, bool $caseInsensitive = false): Closure
{
    $existing = [];
    foreach ($db->query("SELECT {$column} FROM {$table}")->fetchAll(PDO::FETCH_COLUMN) as $val) {
        $key = $caseInsensitive ? strtolower((string)$val) : (string)$val;
        $existing[$key] = true;
    }
    $nextNum = 1;
    $pattern = '/^' . preg_quote($prefix, '/') . '(\d{2,4})$/' . ($caseInsensitive ? 'i' : '');
    foreach (array_keys($existing) as $val) {
        if (preg_match($pattern, $val, $m)) {
            $nextNum = max($nextNum, ((int)$m[1]) + 1);
        }
    }

    return static function () use (&$existing, &$nextNum, $prefix, $padWidth, $caseInsensitive): string {
        do {
            $candidate = $prefix . str_pad((string)($nextNum++), $padWidth, '0', STR_PAD_LEFT);
            $key = $caseInsensitive ? strtolower($candidate) : $candidate;
        } while (isset($existing[$key]));
        $existing[$key] = true;
        return $candidate;
    };
}

function m1ColumnExists(PDO $db, string $table, string $column): bool
{
    static $cache = [];
    $key = $table . '.' . $column;
    if (array_key_exists($key, $cache)) {
        return $cache[$key];
    }
    $stmt = $db->prepare(
        "SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
         WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ? AND COLUMN_NAME = ?"
    );
    $stmt->execute([$table, $column]);
    $cache[$key] = ((int)$stmt->fetchColumn()) > 0;
    return $cache[$key];
}

function m1TableExists(PDO $db, string $table): bool
{
    static $cache = [];
    if (array_key_exists($table, $cache)) {
        return $cache[$table];
    }
    $stmt = $db->prepare(
        "SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES
         WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = ?"
    );
    $stmt->execute([$table]);
    $cache[$table] = ((int)$stmt->fetchColumn()) > 0;
    return $cache[$table];
}

/* ============================================================================
 * CÁC LỚP ENTITY THEO ĐẶC TẢ MODULE 1
 * ============================================================================ */

class M1_KeHoachTuyenSinh
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function getDanhSachKeHoach(): array
    {
        return $this->db->query(
            "SELECT * FROM KE_HOACH_TUYEN_SINH ORDER BY namTuyenSinh DESC, maKeHoach DESC"
        )->fetchAll();
    }

    public function getKeHoachTuyenSinh(?string $maKeHoach = null): ?array
    {
        if ($maKeHoach !== null && $maKeHoach !== '') {
            $stmt = $this->db->prepare("SELECT * FROM KE_HOACH_TUYEN_SINH WHERE maKeHoach = ? LIMIT 1");
            $stmt->execute([$maKeHoach]);
            $row = $stmt->fetch();
            if ($row) {
                return $row;
            }
        }
        $row = $this->db->query(
            "SELECT * FROM KE_HOACH_TUYEN_SINH
             ORDER BY CASE WHEN trangThai IN ('Đang mở', 'Đã ban hành', 'Đang diễn ra') THEN 0 ELSE 1 END,
                      namTuyenSinh DESC, maKeHoach DESC
             LIMIT 1"
        )->fetch();
        return $row ?: null;
    }
}

class M1_TruongTHPT
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function getDanhSachTruongTHPT(): array
    {
        return $this->db->query(
            "SELECT maTruongTHPT, tenTruong, diaChi, khaNangTiepNhan
             FROM TRUONG_THPT
             ORDER BY maTruongTHPT ASC"
        )->fetchAll();
    }
}

class M1_HeXetTuyen
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function getDanhSachHeXetTuyen(): array
    {
        return $this->db->query(
            "SELECT maHeXetTuyen, tenHeXetTuyen, moTa
             FROM HE_XET_TUYEN
             ORDER BY FIELD(maHeXetTuyen, 'HE_THUONG', 'HE_CHUYEN', 'HE_TICHHOP'), maHeXetTuyen ASC"
        )->fetchAll();
    }
}

class M1_ChiTieuTuyenSinh
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function getChiTieuTheoKeHoach(string $maKeHoach): array
    {
        $stmt = $this->db->prepare(
            "SELECT maChiTieu, maTruongTHPT, maHeXetTuyen, soLuongChiTieu, trangThaiPheDuyet
             FROM CHI_TIEU_TUYEN_SINH
             WHERE maKeHoach = ?"
        );
        $stmt->execute([$maKeHoach]);
        $grouped = [];
        foreach ($stmt->fetchAll() as $row) {
            $t = $row['maTruongTHPT'];
            if (!isset($grouped[$t])) {
                $grouped[$t] = [
                    'chiTieuLopThuong' => 0,
                    'chiTieuChuyen' => 0,
                    'chiTieuTichHop' => 0,
                    'trangThaiPheDuyet' => $row['trangThaiPheDuyet'],
                ];
            }
            if ($row['maHeXetTuyen'] === 'HE_THUONG') {
                $grouped[$t]['chiTieuLopThuong'] = (int)$row['soLuongChiTieu'];
            } elseif ($row['maHeXetTuyen'] === 'HE_CHUYEN') {
                $grouped[$t]['chiTieuChuyen'] = (int)$row['soLuongChiTieu'];
            } elseif ($row['maHeXetTuyen'] === 'HE_TICHHOP') {
                $grouped[$t]['chiTieuTichHop'] = (int)$row['soLuongChiTieu'];
            }
            if ($row['trangThaiPheDuyet'] === 'Đã phê duyệt') {
                $grouped[$t]['trangThaiPheDuyet'] = 'Đã phê duyệt';
            }
        }
        return $grouped;
    }

    public function luuChiTieuDaDuyet(
        string $maChiTieu,
        string $maTruong,
        int $namTuyenSinh,
        int $chiTieuLopThuong,
        int $chiTieuChuyen,
        int $chiTieuTichHop,
        string $trangThaiPheDuyet = 'Đã phê duyệt',
        ?string $maKeHoach = null
    ): bool {
        if ($maKeHoach === null || $maKeHoach === '') {
            $stmtKH = $this->db->prepare("SELECT maKeHoach FROM KE_HOACH_TUYEN_SINH WHERE namTuyenSinh = ? LIMIT 1");
            $stmtKH->execute([$namTuyenSinh]);
            $maKeHoach = (string)$stmtKH->fetchColumn();
        }
        if ($maKeHoach === '') {
            throw new RuntimeException("Không tìm thấy kế hoạch tuyển sinh cho năm {$namTuyenSinh}.");
        }

        // Đảm bảo có đủ 3 hệ xét tuyển chuẩn trước khi lưu chỉ tiêu
        $this->db->exec("
            INSERT IGNORE INTO HE_XET_TUYEN (maHeXetTuyen, tenHeXetTuyen, moTa) VALUES
            ('HE_THUONG', 'Hệ Thường', 'Xét tuyển lớp 10 công lập đại trà'),
            ('HE_CHUYEN', 'Hệ Chuyên', 'Xét tuyển lớp 10 chuyên'),
            ('HE_TICHHOP', 'Hệ Tích Hợp', 'Xét tuyển lớp 10 chương trình tiếng Anh tích hợp')
        ");

        $mapHe = [
            'HE_THUONG' => $chiTieuLopThuong,
            'HE_CHUYEN' => $chiTieuChuyen,
            'HE_TICHHOP' => $chiTieuTichHop,
        ];

        $stmtFind = $this->db->prepare(
            "SELECT maChiTieu, trangThaiPheDuyet FROM CHI_TIEU_TUYEN_SINH
             WHERE maTruongTHPT = ? AND maKeHoach = ? AND maHeXetTuyen = ? LIMIT 1"
        );
        $stmtUpd = $this->db->prepare(
            "UPDATE CHI_TIEU_TUYEN_SINH SET soLuongChiTieu = ?, trangThaiPheDuyet = ? WHERE maChiTieu = ?"
        );
        $stmtIns = $this->db->prepare(
            "INSERT INTO CHI_TIEU_TUYEN_SINH (maChiTieu, maTruongTHPT, maKeHoach, maHeXetTuyen, soLuongChiTieu, trangThaiPheDuyet)
             VALUES (?, ?, ?, ?, ?, ?)"
        );

        foreach ($mapHe as $maHe => $soLuong) {
            $stmtFind->execute([$maTruong, $maKeHoach, $maHe]);
            $existing = $stmtFind->fetch();
            if ($existing) {
                if ($existing['trangThaiPheDuyet'] === 'Đã phê duyệt') {
                    continue;
                }
                $stmtUpd->execute([$soLuong, $trangThaiPheDuyet, $existing['maChiTieu']]);
            } else {
                $newId = ($maHe === 'HE_THUONG' && $maChiTieu !== '') ? $maChiTieu : m1GenerateShortId('CT');
                $stmtIns->execute([$newId, $maTruong, $maKeHoach, $maHe, $soLuong, $trangThaiPheDuyet]);
            }
        }
        return true;
    }
}

class M1_NhatKyHeThong
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function capNhatNhatKy(
        $maNhatKy,
        string $maCanBo,
        string $thoiGian,
        string $thaoTac,
        string $noiDung,
        string $doiTuongTacDong = 'CHI_TIEU_TUYEN_SINH',
        ?string $maBanGhi = null
    ): void {
        $stmt = $this->db->prepare(
            "INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thoiGian, thaoTac, noiDung, doiTuongTacDong, maBanGhi)
             VALUES (?, ?, ?, ?, ?, ?)"
        );
        $stmt->execute([$maCanBo, $thoiGian, $thaoTac, $noiDung, $doiTuongTacDong, $maBanGhi]);
    }

    public function ghiVetNhatKyHeThong(
        $maNhatKy,
        string $maNguoiDung,
        string $thoiGian,
        string $thaoTac = 'CAP_NHAT_NGUYEN_VONG',
        string $noiDung = '',
        ?string $maThiSinh = null
    ): void {
        $this->capNhatNhatKy(
            $maNhatKy,
            $maNguoiDung,
            $thoiGian,
            $thaoTac,
            $noiDung,
            'NGUYEN_VONG',
            $maThiSinh
        );
    }
}

class M1_DoiTuongUuTien
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layDoiTuongUuTien(?string $maDoiTuong = null): array
    {
        if ($maDoiTuong !== null && $maDoiTuong !== '') {
            $stmt = $this->db->prepare("SELECT * FROM DOI_TUONG_UU_TIEN WHERE maDoiTuong = ? LIMIT 1");
            $stmt->execute([$maDoiTuong]);
            $row = $stmt->fetch();
            return $row ?: [];
        }
        return $this->db->query("SELECT * FROM DOI_TUONG_UU_TIEN ORDER BY maDoiTuong ASC")->fetchAll();
    }
}

class M1_ThiSinh
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layTheoNguoiDung(string $maNguoiDung): ?array
    {
        $stmt = $this->db->prepare(
            "SELECT ts.*, thcs.tenTruong AS tenTruongTHCS
             FROM THI_SINH ts
             LEFT JOIN TRUONG_THCS thcs ON thcs.maTruongTHCS = ts.maTruongTHCS
             WHERE ts.maNguoiDung = ?
             LIMIT 1"
        );
        $stmt->execute([$maNguoiDung]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function layThongTinThiSinh(string $cccdMaDinhDanh): ?array
    {
        $stmt = $this->db->prepare("SELECT * FROM THI_SINH WHERE cccdMaDinhDanh = ? LIMIT 1");
        $stmt->execute([$cccdMaDinhDanh]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function taoThiSinh(array $data): string
    {
        $maThiSinh = m1GenerateShortId('TS');
        $stmt = $this->db->prepare(
            "INSERT INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
        );
        $stmt->execute([
            $maThiSinh,
            $data['cccdMaDinhDanh'],
            $data['hoTen'],
            $data['ngaySinh'],
            $data['gioiTinh'],
            $data['diaChi'],
            $data['maTruongTHCS'],
            $data['maNguoiDung'],
        ]);
        return $maThiSinh;
    }
}

class M1_KetQuaHocTap
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layKetQuaHocTap(string $maThiSinh): array
    {
        $stmt = $this->db->prepare(
            "SELECT maKetQuaHocTap, maThiSinh, namHoc, diemHocTap, xepLoai
             FROM KET_QUA_HOC_TAP
             WHERE maThiSinh = ?
             ORDER BY namHoc DESC"
        );
        $stmt->execute([$maThiSinh]);
        return $stmt->fetchAll();
    }

    public function luuKetQuaHocTap(string $maThiSinh, string $namHoc, float $diemHocTap, string $xepLoai): string
    {
        $maKQ = m1GenerateShortId('KQ');
        $stmt = $this->db->prepare(
            "INSERT INTO KET_QUA_HOC_TAP (maKetQuaHocTap, maThiSinh, namHoc, diemHocTap, xepLoai)
             VALUES (?, ?, ?, ?, ?)"
        );
        $stmt->execute([$maKQ, $maThiSinh, $namHoc, $diemHocTap, $xepLoai]);
        return $maKQ;
    }
}

class M1_HoSoDuThi
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function layTheoThiSinhVaKyThi(string $maThiSinh, string $maKyThi): ?array
    {
        $stmt = $this->db->prepare(
            "SELECT * FROM HO_SO_DU_THI WHERE maThiSinh = ? AND maKyThi = ? LIMIT 1"
        );
        $stmt->execute([$maThiSinh, $maKyThi]);
        $row = $stmt->fetch();
        return $row ?: null;
    }

    public function taoHoSo(string $maHoSo, string $maThiSinh, string $ngayLap, string $trangThai, string $maKyThi): array
    {
        return [
            'maHoSo' => $maHoSo ?: m1GenerateShortId('HS'),
            'maThiSinh' => $maThiSinh,
            'maKyThi' => $maKyThi,
            'ngayLap' => $ngayLap,
            'trangThai' => $trangThai,
        ];
    }

    public function luuHoSo(string $maHoSo, string $maThiSinh, string $ngayLap, string $trangThai, string $maKyThi): bool
    {
        $ngayDuyet = ($trangThai === 'Đã duyệt') ? $ngayLap : null;
        $stmt = $this->db->prepare(
            "INSERT INTO HO_SO_DU_THI (maHoSo, maThiSinh, maKyThi, ngayLap, trangThai, ngayDuyet, ghiChu)
             VALUES (?, ?, ?, ?, ?, ?, ?)"
        );
        return $stmt->execute([
            $maHoSo,
            $maThiSinh,
            $maKyThi,
            $ngayLap,
            $trangThai,
            $ngayDuyet,
            'Lập hồ sơ dự thi trực tuyến',
        ]);
    }
}

class M1_TaiKhoanThiSinh
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function taoTaiKhoan(
        string $maTaiKhoan,
        string $maThiSinh,
        string $tenDangNhap,
        string $matKhauPlain,
        string $hoTen,
        string $trangThai = 'Hoạt động'
    ): array {
        $maNguoiDung = $maTaiKhoan ?: m1GenerateShortId('ND');
        $tenDangNhapClean = strtolower(trim($tenDangNhap));
        $hash = password_hash($matKhauPlain, PASSWORD_DEFAULT);

        $stmtUser = $this->db->prepare(
            "INSERT INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai)
             VALUES (?, ?, ?, ?, ?, 0)"
        );
        $stmtUser->execute([$maNguoiDung, $tenDangNhapClean, $hash, $hoTen, $trangThai]);

        $stmtRole = $this->db->prepare(
            "INSERT INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES (?, 'VT_TS')"
        );
        $stmtRole->execute([$maNguoiDung]);

        return [
            'maTaiKhoan' => $maNguoiDung,
            'tenDangNhap' => $tenDangNhapClean,
            'matKhauTam' => $matKhauPlain,
            'trangThai' => $trangThai,
        ];
    }
}

class M1_NguyenVong
{
    private PDO $db;

    public function __construct(PDO $db)
    {
        $this->db = $db;
    }

    public function getDanhSachNguyenVong(string $maThiSinh, ?string $maKyThi = null): array
    {
        $sql = "
            SELECT nv.maNguyenVong, nv.maHoSo, nv.maTruongTHPT, nv.maHeXetTuyen,
                   nv.thuTuUuTien, nv.trangThai, nv.thoiGianXacNhan, nv.thoiGianCapNhat,
                   thpt.tenTruong, he.tenHeXetTuyen
            FROM NGUYEN_VONG nv
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = nv.maHoSo
            JOIN TRUONG_THPT thpt ON thpt.maTruongTHPT = nv.maTruongTHPT
            JOIN HE_XET_TUYEN he ON he.maHeXetTuyen = nv.maHeXetTuyen
            WHERE hs.maThiSinh = ?
        ";
        $params = [$maThiSinh];
        if ($maKyThi !== null && $maKyThi !== '') {
            $sql .= " AND hs.maKyThi = ?";
            $params[] = $maKyThi;
        }
        $sql .= " ORDER BY nv.thuTuUuTien ASC";
        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }

    public function LuuNguyenVong(
        string $maNguyenVong,
        string $maThiSinh,
        string $maTruong,
        int $thuTuUuTien,
        string $heXetTuyen,
        string $trangThai = 'Đã xác nhận',
        ?string $thoiGianXacNhan = null,
        ?string $maHoSo = null
    ): bool {
        if ($maHoSo === null || $maHoSo === '') {
            $stmtHS = $this->db->prepare("SELECT maHoSo FROM HO_SO_DU_THI WHERE maThiSinh = ? ORDER BY ngayLap DESC LIMIT 1");
            $stmtHS->execute([$maThiSinh]);
            $maHoSo = (string)$stmtHS->fetchColumn();
        }
        if ($maHoSo === '') {
            throw new RuntimeException('Không tìm thấy hồ sơ dự thi của thí sinh.');
        }

        $stmt = $this->db->prepare(
            "INSERT INTO NGUYEN_VONG (maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan, thoiGianCapNhat)
             VALUES (?, ?, ?, ?, ?, ?, ?, NULL)"
        );
        return $stmt->execute([
            $maNguyenVong ?: m1GenerateShortId('NV'),
            $maHoSo,
            $maTruong,
            $heXetTuyen,
            $thuTuUuTien,
            $trangThai,
            $thoiGianXacNhan,
        ]);
    }

    public function capNhatNguyenVongMoi(array $danhSachNVMoi, string $thoiGianCapNhat, string $maHoSo): bool
    {
        $stmtOld = $this->db->prepare("SELECT thoiGianXacNhan FROM NGUYEN_VONG WHERE maHoSo = ? AND thoiGianXacNhan IS NOT NULL LIMIT 1");
        $stmtOld->execute([$maHoSo]);
        $thoiGianXacNhanCu = $stmtOld->fetchColumn() ?: $thoiGianCapNhat;

        $stmtDel = $this->db->prepare("DELETE FROM NGUYEN_VONG WHERE maHoSo = ?");
        $stmtDel->execute([$maHoSo]);

        $stmtIns = $this->db->prepare(
            "INSERT INTO NGUYEN_VONG (maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan, thoiGianCapNhat)
             VALUES (?, ?, ?, ?, ?, 'Đã xác nhận', ?, ?)"
        );
        foreach ($danhSachNVMoi as $nv) {
            $stmtIns->execute([
                m1GenerateShortId('NV'),
                $maHoSo,
                $nv['maTruongTHPT'],
                $nv['maHeXetTuyen'],
                (int)$nv['thuTuUuTien'],
                $thoiGianXacNhanCu,
                $thoiGianCapNhat,
            ]);
        }
        return true;
    }
}

/* ============================================================================
 * TIỆN ÍCH XỬ LÝ TỆP EXCEL (.XLSX) THUẦN PHP (ZIPARCHIVE + SIMPLEXML)
 * ============================================================================ */

class M1_ExcelHelper
{
    public const MAX_FILE_BYTES = 5242880; // 5 MB

    public const TEMPLATE_HEADERS = [
        'CCCD_MaDinhDanh',
        'HoTen',
        'NgaySinh',
        'GioiTinh',
        'DiaChi',
        'NamHoc',
        'DiemHocTap',
        'XepLoai',
        'MaDoiTuongUuTien',
    ];

    public const FORMAT_GUIDE_ROW = [
        '[Bắt buộc] 9–20 chữ số, không trùng (VD: 079211000101)',
        '[Bắt buộc] Họ tên đầy đủ, <=100 ký tự (VD: Nguyễn Văn A)',
        '[Bắt buộc] YYYY-MM-DD hoặc DD/MM/YYYY (VD: 2011-04-12)',
        '[Bắt buộc] Chỉ nhập: Nam / Nữ / Khác',
        '[Tùy chọn] Địa chỉ thường trú (<=255 ký tự)',
        '[Bắt buộc] YYYY-YYYY (VD: 2025-2026)',
        '[Bắt buộc] Số từ 0.00 đến 10.00 (VD: 8.50)',
        '[Bắt buộc] Chỉ nhập: Giỏi / Khá / Trung bình / Yếu',
        '[Tùy chọn] Mã ở sheet HuongDan_NhapLieu (mặc định: UT00)',
    ];

    public static function taoFileMauXlsx(array $dsUuTien): string
    {
        if (!class_exists('ZipArchive')) {
            throw new RuntimeException('Máy chủ chưa bật extension ZipArchive để tạo tệp Excel (.xlsx).');
        }

        $tmpFile = tempnam(sys_get_temp_dir(), 'm1_tpl_');
        if ($tmpFile === false) {
            throw new RuntimeException('Không thể tạo tệp tạm để xuất mẫu Excel.');
        }

        // Sheet 1 chỉ gồm dòng tiêu đề + dòng hướng dẫn định dạng từng cột; người dùng nhập dữ liệu thật từ dòng 3.
        $sheet1Rows = [
            self::TEMPLATE_HEADERS,
            self::FORMAT_GUIDE_ROW,
        ];

        $sheet2Rows = [
            ['TenCot', 'BatBuoc', 'DinhDang_GiaTriHopLe', 'ViDu', 'GhiChu'],
            ['CCCD_MaDinhDanh', 'Bắt buộc', 'Chuỗi 9–20 chữ số, không chứa khoảng trắng', '079211000101', 'Không trùng trong file và chưa tồn tại trên hệ thống'],
            ['HoTen', 'Bắt buộc', 'Họ và tên đầy đủ, tối đa 100 ký tự', 'Nguyễn Văn A', ''],
            ['NgaySinh', 'Bắt buộc', 'YYYY-MM-DD hoặc DD/MM/YYYY (nhỏ hơn ngày hiện tại)', '2011-04-12', 'Có thể định dạng Text hoặc Date trong Excel'],
            ['GioiTinh', 'Bắt buộc', 'Nam | Nữ | Khác', 'Nam', 'Nhập đúng 1 trong 3 giá trị quy định'],
            ['DiaChi', 'Tùy chọn', 'Văn bản tối đa 255 ký tự', '15 Nguyễn Thị Minh Khai, Q.1', 'Có thể để trống'],
            ['NamHoc', 'Bắt buộc', 'YYYY-YYYY', '2025-2026', 'Năm học lớp 9'],
            ['DiemHocTap', 'Bắt buộc', 'Số thập phân từ 0.00 đến 10.00', '8.75', 'Dùng dấu chấm hoặc dấu phẩy đều được'],
            ['XepLoai', 'Bắt buộc', 'Giỏi | Khá | Trung bình | Yếu', 'Giỏi', 'Nhập đúng 1 trong 4 mức xếp loại'],
            ['MaDoiTuongUuTien', 'Tùy chọn', 'Mã trong bảng bên dưới', 'UT00', 'Bỏ trống hệ thống tự gán UT00 (Không ưu tiên)'],
            [],
            ['DANH SÁCH MÃ ĐỐI TƯỢNG ƯU TIÊN HỢP LỆ', '', '', '', ''],
            ['MaDoiTuongUuTien', 'TenDoiTuong', 'MucUuTien', 'CachDung', ''],
        ];
        foreach ($dsUuTien as $ut) {
            $sheet2Rows[] = [
                (string)$ut['maDoiTuong'],
                (string)$ut['tenDoiTuong'],
                (string)$ut['mucUuTien'],
                'Điền mã này vào cột MaDoiTuongUuTien ở sheet DanhSachHoSo',
                '',
            ];
        }

        $zip = new ZipArchive();
        if ($zip->open($tmpFile, ZipArchive::OVERWRITE) !== true) {
            @unlink($tmpFile);
            throw new RuntimeException('Không thể khởi tạo gói tệp Excel (.xlsx).');
        }

        $zip->addFromString('[Content_Types].xml', self::buildContentTypesXml());
        $zip->addFromString('_rels/.rels', self::buildRootRelsXml());
        $zip->addFromString('xl/workbook.xml', self::buildWorkbookXml());
        $zip->addFromString('xl/_rels/workbook.xml.rels', self::buildWorkbookRelsXml());
        $zip->addFromString('xl/styles.xml', self::buildStylesXml());
        $zip->addFromString(
            'xl/worksheets/sheet1.xml',
            self::buildWorksheetXml($sheet1Rows, true, [28, 28, 28, 20, 28, 22, 22, 26, 30], [0, 2, 5])
        );
        $zip->addFromString(
            'xl/worksheets/sheet2.xml',
            self::buildWorksheetXml($sheet2Rows, false, [24, 34, 38, 28, 42])
        );
        $zip->close();

        $binary = file_get_contents($tmpFile);
        @unlink($tmpFile);
        if ($binary === false) {
            throw new RuntimeException('Không thể đọc dữ liệu tệp mẫu Excel.');
        }
        return $binary;
    }

    public static function docFileXlsx(string $filePath): array
    {
        if (!class_exists('ZipArchive')) {
            throw new RuntimeException('Máy chủ chưa bật extension ZipArchive để đọc tệp Excel.');
        }

        $fh = @fopen($filePath, 'rb');
        $magic = $fh ? fread($fh, 4) : '';
        if ($fh) {
            fclose($fh);
        }
        if ($magic !== "PK\x03\x04") {
            throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
        }

        $zip = new ZipArchive();
        if ($zip->open($filePath) !== true) {
            throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
        }

        try {
            $workbookXml = $zip->getFromName('xl/workbook.xml');
            if ($workbookXml === false) {
                throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
            }

            $sharedStrings = [];
            $sharedXml = $zip->getFromName('xl/sharedStrings.xml');
            if ($sharedXml !== false) {
                $ss = @simplexml_load_string($sharedXml);
                if ($ss !== false) {
                    foreach ($ss->si as $si) {
                        if (isset($si->t)) {
                            $sharedStrings[] = (string)$si->t;
                        } else {
                            $text = '';
                            foreach ($si->r as $r) {
                                $text .= (string)$r->t;
                            }
                            $sharedStrings[] = $text;
                        }
                    }
                }
            }

            $sheetPath = self::resolveFirstWorksheetPath($zip, $workbookXml);
            $sheetXml = $zip->getFromName($sheetPath);
            if ($sheetXml === false) {
                throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
            }

            $sx = @simplexml_load_string($sheetXml);
            if ($sx === false || !isset($sx->sheetData)) {
                throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
            }

            $dateStyleIds = self::extractDateStyleIndexes($zip->getFromName('xl/styles.xml'));

            $rawRows = [];
            foreach ($sx->sheetData->row as $rowNode) {
                $rowNumAttr = isset($rowNode['r']) ? (int)$rowNode['r'] : (count($rawRows) + 1);
                $rowCells = [];
                foreach ($rowNode->c as $cell) {
                    $ref = (string)$cell['r'];
                    $colIdx = self::columnLettersToIndex(preg_replace('/[0-9]+/', '', $ref));
                    $type = (string)$cell['t'];
                    $styleIdx = isset($cell['s']) ? (int)$cell['s'] : -1;

                    $value = '';
                    if ($type === 's') {
                        $idx = (int)$cell->v;
                        $value = $sharedStrings[$idx] ?? '';
                    } elseif ($type === 'inlineStr') {
                        if (isset($cell->is->t)) {
                            $value = (string)$cell->is->t;
                        } else {
                            foreach ($cell->is->r as $r) {
                                $value .= (string)$r->t;
                            }
                        }
                    } elseif ($type === 'b') {
                        $value = ((string)$cell->v === '1') ? '1' : '0';
                    } else {
                        $value = isset($cell->v) ? (string)$cell->v : '';
                        if ($type === '' && $value !== '' && is_numeric($value) && isset($dateStyleIds[$styleIdx])) {
                            $value = self::excelSerialToDate((float)$value);
                        }
                    }
                    $rowCells[$colIdx] = trim($value);
                }
                if (!empty($rowCells)) {
                    $maxCol = max(array_keys($rowCells));
                    $normalized = [];
                    for ($i = 0; $i <= $maxCol; $i++) {
                        $normalized[$i] = $rowCells[$i] ?? '';
                    }
                    if (implode('', $normalized) !== '') {
                        $rawRows[] = ['rowNum' => $rowNumAttr, 'cells' => $normalized];
                    }
                }
            }
        } finally {
            $zip->close();
        }

        if (count($rawRows) < 1) {
            throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
        }

        $headerRow = $rawRows[0]['cells'];
        $headerMap = [];
        foreach ($headerRow as $idx => $colName) {
            $norm = self::normalizeHeader($colName);
            if ($norm !== '') {
                $headerMap[$norm] = $idx;
            }
        }

        $requiredNormalized = array_map([self::class, 'normalizeHeader'], self::TEMPLATE_HEADERS);
        foreach ($requiredNormalized as $req) {
            if (!array_key_exists($req, $headerMap)) {
                throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
            }
        }

        $rows = [];
        for ($r = 1; $r < count($rawRows); $r++) {
            $line = $rawRows[$r]['cells'];
            $item = [];
            foreach (self::TEMPLATE_HEADERS as $colHeader) {
                $idx = $headerMap[self::normalizeHeader($colHeader)];
                $item[$colHeader] = trim((string)($line[$idx] ?? ''));
            }
            if ($r === 1 && self::isFormatGuideRow($item)) {
                continue;
            }
            $item['_excelRow'] = $rawRows[$r]['rowNum'];
            $rows[] = $item;
        }

        if (empty($rows)) {
            throw new RuntimeException('Tệp Excel chưa có dòng dữ liệu thí sinh nào. Vui lòng nhập thông tin thí sinh từ dòng 3 trở đi.');
        }

        return $rows;
    }

    private static function isFormatGuideRow(array $item): bool
    {
        $cccd = $item['CCCD_MaDinhDanh'] ?? '';
        $hoTen = $item['HoTen'] ?? '';
        return strpos($cccd, '[Bắt buộc]') === 0 || strpos($hoTen, '[Bắt buộc]') === 0;
    }

    private static function normalizeHeader(string $header): string
    {
        return strtolower(preg_replace('/[^a-zA-Z0-9]/', '', $header));
    }

    private static function resolveFirstWorksheetPath(ZipArchive $zip, string $workbookXml): string
    {
        $wb = @simplexml_load_string($workbookXml);
        $relsXml = $zip->getFromName('xl/_rels/workbook.xml.rels');
        if ($wb !== false && $relsXml !== false && isset($wb->sheets->sheet[0])) {
            $attrs = $wb->sheets->sheet[0]->attributes('http://schemas.openxmlformats.org/officeDocument/2006/relationships');
            $rId = (string)($attrs['id'] ?? '');
            $rels = @simplexml_load_string($relsXml);
            if ($rels !== false && $rId !== '') {
                foreach ($rels->Relationship as $rel) {
                    if ((string)$rel['Id'] === $rId) {
                        $target = ltrim((string)$rel['Target'], '/');
                        if (strpos($target, 'xl/') !== 0) {
                            $target = 'xl/' . $target;
                        }
                        return $target;
                    }
                }
            }
        }
        return 'xl/worksheets/sheet1.xml';
    }

    private static function extractDateStyleIndexes($stylesXml): array
    {
        $dateStyles = [];
        if ($stylesXml === false) {
            return $dateStyles;
        }
        $sx = @simplexml_load_string($stylesXml);
        if ($sx === false) {
            return $dateStyles;
        }
        $customDateFmtIds = [];
        if (isset($sx->numFmts->numFmt)) {
            foreach ($sx->numFmts->numFmt as $nf) {
                $code = strtolower((string)$nf['formatCode']);
                if (preg_match('/[ymd]/', $code)) {
                    $customDateFmtIds[(int)$nf['numFmtId']] = true;
                }
            }
        }
        $builtinDateIds = [14, 15, 16, 17, 18, 19, 20, 21, 22];
        if (isset($sx->cellXfs->xf)) {
            $idx = 0;
            foreach ($sx->cellXfs->xf as $xf) {
                $numFmtId = (int)$xf['numFmtId'];
                if (in_array($numFmtId, $builtinDateIds, true) || isset($customDateFmtIds[$numFmtId])) {
                    $dateStyles[$idx] = true;
                }
                $idx++;
            }
        }
        return $dateStyles;
    }

    private static function excelSerialToDate(float $serial): string
    {
        $unix = (int)round(($serial - 25569) * 86400);
        return gmdate('Y-m-d', $unix);
    }

    private static function columnLettersToIndex(string $letters): int
    {
        $letters = strtoupper($letters);
        $index = 0;
        for ($i = 0; $i < strlen($letters); $i++) {
            $index = $index * 26 + (ord($letters[$i]) - ord('A') + 1);
        }
        return max(0, $index - 1);
    }

    private static function indexToColumnLetters(int $index): string
    {
        $letters = '';
        $index += 1;
        while ($index > 0) {
            $rem = ($index - 1) % 26;
            $letters = chr(65 + $rem) . $letters;
            $index = intdiv($index - 1, 26);
        }
        return $letters;
    }

    private static function xmlEsc(string $text): string
    {
        return htmlspecialchars($text, ENT_XML1 | ENT_QUOTES, 'UTF-8');
    }

    private static function buildContentTypesXml(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
            . '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
            . '<Default Extension="xml" ContentType="application/xml"/>'
            . '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
            . '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            . '<Override PartName="/xl/worksheets/sheet2.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            . '<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
            . '</Types>';
    }

    private static function buildRootRelsXml(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            . '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
            . '</Relationships>';
    }

    private static function buildWorkbookXml(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
            . 'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
            . '<sheets>'
            . '<sheet name="DanhSachHoSo" sheetId="1" r:id="rId1"/>'
            . '<sheet name="HuongDan_NhapLieu" sheetId="2" r:id="rId2"/>'
            . '</sheets>'
            . '</workbook>';
    }

    private static function buildWorkbookRelsXml(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            . '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
            . '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet2.xml"/>'
            . '<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
            . '</Relationships>';
    }

    private static function buildStylesXml(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
            . '<fonts count="3">'
            . '<font><sz val="11"/><name val="Calibri"/></font>'
            . '<font><b/><sz val="11"/><name val="Calibri"/></font>'
            . '<font><i/><sz val="10"/><color rgb="FF475569"/><name val="Calibri"/></font>'
            . '</fonts>'
            . '<fills count="3">'
            . '<fill><patternFill patternType="none"/></fill>'
            . '<fill><patternFill patternType="solid"><fgColor rgb="FFE8F2FB"/></patternFill></fill>'
            . '<fill><patternFill patternType="solid"><fgColor rgb="FFFFFBEB"/></patternFill></fill>'
            . '</fills>'
            . '<borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>'
            . '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
            . '<cellXfs count="4">'
            . '<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>'
            . '<xf numFmtId="0" fontId="1" fillId="1" borderId="0" xfId="0" applyFont="1" applyFill="1"/>'
            . '<xf numFmtId="0" fontId="2" fillId="2" borderId="0" xfId="0" applyFont="1" applyFill="1" applyAlignment="1"><alignment wrapText="1" vertical="top"/></xf>'
            . '<xf numFmtId="49" fontId="0" fillId="0" borderId="0" xfId="0" applyNumberFormat="1"/>'
            . '</cellXfs>'
            . '</styleSheet>';
    }

    private static function buildWorksheetXml(array $rows, bool $hasGuideRow = false, array $colWidths = [], array $textColIndexes = []): string
    {
        $xml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">';
        if (!empty($colWidths)) {
            $xml .= '<cols>';
            foreach (array_values($colWidths) as $idx => $w) {
                $colNum = $idx + 1;
                $colStyle = in_array($idx, $textColIndexes, true) ? ' style="3"' : '';
                $xml .= '<col min="' . $colNum . '" max="' . $colNum . '" width="' . (int)$w . '" customWidth="1"' . $colStyle . '/>';
            }
            $xml .= '</cols>';
        }
        $xml .= '<sheetData>';
        foreach ($rows as $rIdx => $row) {
            if (empty($row)) {
                continue;
            }
            $rowNum = $rIdx + 1;
            $styleAttr = ($rowNum === 1) ? ' s="1"' : (($hasGuideRow && $rowNum === 2) ? ' s="2"' : '');
            $xml .= '<row r="' . $rowNum . '">';
            foreach (array_values($row) as $cIdx => $val) {
                $cellRef = self::indexToColumnLetters($cIdx) . $rowNum;
                $xml .= '<c r="' . $cellRef . '" t="inlineStr"' . $styleAttr . '>'
                    . '<is><t>' . self::xmlEsc((string)$val) . '</t></is>'
                    . '</c>';
            }
            $xml .= '</row>';
        }
        $xml .= '</sheetData></worksheet>';
        return $xml;
    }
}

/* ============================================================================
 * CONTROL 1: CTRL_PhanBoChiTieu (Use Case: Phân bổ chỉ tiêu tuyển sinh)
 * ============================================================================ */

class CTRL_PhanBoChiTieu
{
    private PDO $db;
    private M1_KeHoachTuyenSinh $keHoachEntity;
    private M1_TruongTHPT $truongEntity;
    private M1_ChiTieuTuyenSinh $chiTieuEntity;
    private M1_NhatKyHeThong $nhatKyEntity;

    public function __construct(PDO $db)
    {
        $this->db = $db;
        $this->keHoachEntity = new M1_KeHoachTuyenSinh($db);
        $this->truongEntity = new M1_TruongTHPT($db);
        $this->chiTieuEntity = new M1_ChiTieuTuyenSinh($db);
        $this->nhatKyEntity = new M1_NhatKyHeThong($db);
    }

    public function layThongTinPhanBoChiTieu(?string $maKeHoach = null): array
    {
        $dsKeHoach = $this->keHoachEntity->getDanhSachKeHoach();
        $keHoach = $this->keHoachEntity->getKeHoachTuyenSinh($maKeHoach);
        $dsTruong = $this->truongEntity->getDanhSachTruongTHPT();
        $chiTieuMap = $keHoach ? $this->chiTieuEntity->getChiTieuTheoKeHoach($keHoach['maKeHoach']) : [];

        return [
            'dsKeHoach' => $dsKeHoach,
            'keHoach' => $keHoach,
            'dsTruong' => $dsTruong,
            'chiTieuMap' => $chiTieuMap,
        ];
    }

    public function kiemTraDinhDangDuLieu($chiTieuLopThuong, $chiTieuChuyen, $chiTieuTichHop): array
    {
        $fields = [
            'chiTieuLopThuong' => ['label' => 'Lớp thường', 'val' => trim((string)$chiTieuLopThuong)],
            'chiTieuChuyen' => ['label' => 'Chuyên', 'val' => trim((string)$chiTieuChuyen)],
            'chiTieuTichHop' => ['label' => 'Tích hợp', 'val' => trim((string)$chiTieuTichHop)],
        ];

        $invalidFields = [];
        $errors = [];
        $parsed = [];

        foreach ($fields as $key => $meta) {
            $raw = $meta['val'];
            if ($raw === '') {
                $invalidFields[] = $key;
                $errors[] = "Trường '{$meta['label']}' không được bỏ trống.";
            } elseif (!preg_match('/^\d+$/', $raw)) {
                $invalidFields[] = $key;
                $errors[] = "Trường '{$meta['label']}' phải là số nguyên không âm.";
            } else {
                $parsed[$key] = (int)$raw;
            }
        }

        return [
            'hopLe' => empty($invalidFields),
            'invalidFields' => $invalidFields,
            'errors' => $errors,
            'parsed' => $parsed,
        ];
    }

    public function kiemTraKhaNangTiepNhan(string $maTruong, int $khaNangTiepNhan, int $tongChiTieu = 0): array
    {
        $vuotTran = $tongChiTieu > $khaNangTiepNhan;
        return [
            'vuotTran' => $vuotTran,
            'maTruong' => $maTruong,
            'tongChiTieu' => $tongChiTieu,
            'khaNangTiepNhan' => $khaNangTiepNhan,
            'canhBao' => $vuotTran
                ? "Tổng chỉ tiêu ({$tongChiTieu}) vượt quá khả năng tiếp nhận tối đa ({$khaNangTiepNhan}) của trường."
                : null,
        ];
    }

    public function kiemTraDuLieu(
        string $maTruong,
        $chiTieuLopThuong,
        $chiTieuChuyen,
        $chiTieuTichHop,
        int $khaNangTiepNhan = 0
    ): array {
        $dinhDang = $this->kiemTraDinhDangDuLieu($chiTieuLopThuong, $chiTieuChuyen, $chiTieuTichHop);
        if (!$dinhDang['hopLe']) {
            return [
                'hopLe' => false,
                'vuotTran' => false,
                'invalidFields' => $dinhDang['invalidFields'],
                'errors' => $dinhDang['errors'],
                'canhBao' => null,
            ];
        }

        $tong = $dinhDang['parsed']['chiTieuLopThuong']
            + $dinhDang['parsed']['chiTieuChuyen']
            + $dinhDang['parsed']['chiTieuTichHop'];
        $checkTran = $this->kiemTraKhaNangTiepNhan($maTruong, $khaNangTiepNhan, $tong);

        return [
            'hopLe' => !$checkTran['vuotTran'],
            'vuotTran' => $checkTran['vuotTran'],
            'invalidFields' => [],
            'errors' => [],
            'canhBao' => $checkTran['canhBao'],
            'parsed' => $dinhDang['parsed'],
            'tong' => $tong,
        ];
    }

    public function xacNhanDuLieuHopLe(string $maTruong): bool
    {
        return $maTruong !== '';
    }

    public function kiemTraDanhSachNhap(string $maKeHoach, array $rowsInput): array
    {
        $info = $this->layThongTinPhanBoChiTieu($maKeHoach);
        if (!$info['keHoach']) {
            throw new RuntimeException('Kế hoạch tuyển sinh chưa được khởi tạo.');
        }
        $truongById = [];
        foreach ($info['dsTruong'] as $t) {
            $truongById[$t['maTruongTHPT']] = $t;
        }
        if (empty($truongById)) {
            throw new RuntimeException('Danh sách trường THPT chưa được khởi tạo.');
        }

        $rowResults = [];
        $hasFormatError = false;
        $hasCapacityWarning = false;

        foreach ($truongById as $maTruong => $truong) {
            $existing = $info['chiTieuMap'][$maTruong] ?? null;
            $isLocked = $existing && ($existing['trangThaiPheDuyet'] === 'Đã phê duyệt');
            $in = $rowsInput[$maTruong] ?? [
                'chiTieuLopThuong' => $existing['chiTieuLopThuong'] ?? '',
                'chiTieuChuyen' => $existing['chiTieuChuyen'] ?? '',
                'chiTieuTichHop' => $existing['chiTieuTichHop'] ?? '',
            ];

            if ($isLocked) {
                $rowResults[$maTruong] = [
                    'locked' => true,
                    'hopLe' => true,
                    'vuotTran' => false,
                    'invalidFields' => [],
                    'errors' => [],
                    'canhBao' => null,
                    'parsed' => [
                        'chiTieuLopThuong' => (int)$existing['chiTieuLopThuong'],
                        'chiTieuChuyen' => (int)$existing['chiTieuChuyen'],
                        'chiTieuTichHop' => (int)$existing['chiTieuTichHop'],
                    ],
                ];
                continue;
            }

            $res = $this->kiemTraDuLieu(
                $maTruong,
                $in['chiTieuLopThuong'] ?? '',
                $in['chiTieuChuyen'] ?? '',
                $in['chiTieuTichHop'] ?? '',
                (int)$truong['khaNangTiepNhan']
            );
            $res['locked'] = false;
            if (!empty($res['invalidFields'])) {
                $hasFormatError = true;
            }
            if (!empty($res['vuotTran'])) {
                $hasCapacityWarning = true;
            }
            $rowResults[$maTruong] = $res;
        }

        return [
            'keHoach' => $info['keHoach'],
            'truongById' => $truongById,
            'rowResults' => $rowResults,
            'hopLe' => !$hasFormatError && !$hasCapacityWarning,
            'hasFormatError' => $hasFormatError,
            'hasCapacityWarning' => $hasCapacityWarning,
        ];
    }

    public function pheDuyetChiTieu(
        $maTruongOrKeHoach,
        $namOrRowsInput,
        $chiTieuLopThuongOrCanBo,
        $chiTieuChuyen = null,
        $chiTieuTichHop = null
    ): array {
        // Hỗ trợ cả chữ ký đơn trường (theo đặc tả) lẫn phê duyệt toàn bộ danh sách trên form
        if (is_array($namOrRowsInput)) {
            $maKeHoach = (string)$maTruongOrKeHoach;
            $rowsInput = $namOrRowsInput;
            $maCanBo = (string)$chiTieuLopThuongOrCanBo;
        } else {
            $maTruong = (string)$maTruongOrKeHoach;
            $namTuyenSinh = (int)$namOrRowsInput;
            $stmtKH = $this->db->prepare("SELECT maKeHoach FROM KE_HOACH_TUYEN_SINH WHERE namTuyenSinh = ? LIMIT 1");
            $stmtKH->execute([$namTuyenSinh]);
            $maKeHoach = (string)$stmtKH->fetchColumn();
            $rowsInput = [
                $maTruong => [
                    'chiTieuLopThuong' => $chiTieuLopThuongOrCanBo,
                    'chiTieuChuyen' => $chiTieuChuyen,
                    'chiTieuTichHop' => $chiTieuTichHop,
                ],
            ];
            $maCanBo = $_SESSION['maNguoiDung'] ?? 'ND_SO01';
        }

        $check = $this->kiemTraDanhSachNhap($maKeHoach, $rowsInput);
        if (!$check['hopLe']) {
            return ['ok' => false, 'check' => $check];
        }

        $keHoach = $check['keHoach'];
        $namTuyenSinh = (int)$keHoach['namTuyenSinh'];
        $soTruongDuyet = 0;

        try {
            $this->db->beginTransaction();

            foreach ($check['rowResults'] as $maTruong => $res) {
                if (!empty($res['locked'])) {
                    continue;
                }
                $p = $res['parsed'];
                $this->chiTieuEntity->luuChiTieuDaDuyet(
                    m1GenerateShortId('CT'),
                    $maTruong,
                    $namTuyenSinh,
                    $p['chiTieuLopThuong'],
                    $p['chiTieuChuyen'],
                    $p['chiTieuTichHop'],
                    'Đã phê duyệt',
                    $maKeHoach
                );
                $soTruongDuyet++;
            }

            if ($soTruongDuyet === 0) {
                throw new RuntimeException('Tất cả trường THPT trong kế hoạch này đã được phê duyệt và khóa dữ liệu.');
            }

            // Đồng bộ trạng thái kế hoạch tuyển sinh sang 'Đã ban hành' khi tất cả trường đã được phê duyệt chỉ tiêu
            $stmtTotalSchools = $this->db->query("SELECT COUNT(*) FROM TRUONG_THPT");
            $totalSchools = (int)$stmtTotalSchools->fetchColumn();
            $stmtApprovedSchools = $this->db->prepare(
                "SELECT COUNT(DISTINCT maTruongTHPT) FROM CHI_TIEU_TUYEN_SINH
                 WHERE maKeHoach = ? AND trangThaiPheDuyet = 'Đã phê duyệt'"
            );
            $stmtApprovedSchools->execute([$maKeHoach]);
            if ($totalSchools > 0 && (int)$stmtApprovedSchools->fetchColumn() >= $totalSchools) {
                $this->db->prepare(
                    "UPDATE KE_HOACH_TUYEN_SINH SET trangThai = 'Đã ban hành' WHERE maKeHoach = ? AND trangThai = 'Dự kiến'"
                )->execute([$maKeHoach]);
            }

            $this->nhatKyEntity->capNhatNhatKy(
                null,
                $maCanBo,
                date('Y-m-d H:i:s'),
                'PHE_DUYET_CHI_TIEU',
                "Phê duyệt chỉ tiêu tuyển sinh năm {$namTuyenSinh} ({$maKeHoach}) cho {$soTruongDuyet} trường THPT.",
                'CHI_TIEU_TUYEN_SINH',
                $maKeHoach
            );

            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }

        return [
            'ok' => true,
            'soTruongDuyet' => $soTruongDuyet,
            'namTuyenSinh' => $namTuyenSinh,
        ];
    }
}

/* ============================================================================
 * CONTROL 2: CTRL_LapHoSoDuThi (Use Case: Lập hồ sơ dự thi)
 * ============================================================================ */

class CTRL_LapHoSoDuThi
{
    private PDO $db;
    private M1_ThiSinh $thiSinhEntity;
    private M1_KetQuaHocTap $kqhtEntity;
    private M1_DoiTuongUuTien $uuTienEntity;
    private M1_HoSoDuThi $hoSoEntity;
    private M1_TaiKhoanThiSinh $taiKhoanEntity;
    private M1_NhatKyHeThong $nhatKyEntity;

    public function __construct(PDO $db)
    {
        $this->db = $db;
        $this->thiSinhEntity = new M1_ThiSinh($db);
        $this->kqhtEntity = new M1_KetQuaHocTap($db);
        $this->uuTienEntity = new M1_DoiTuongUuTien($db);
        $this->hoSoEntity = new M1_HoSoDuThi($db);
        $this->taiKhoanEntity = new M1_TaiKhoanThiSinh($db);
        $this->nhatKyEntity = new M1_NhatKyHeThong($db);
    }

    public function layThongTinCongHoSo(?string $maKyThi = null): array
    {
        $hasCol = m1ColumnExists($this->db, 'KE_HOACH_TUYEN_SINH', 'trangThaiCongHoSo');
        $kt = null;
        if ($maKyThi) {
            $stmtKt = $this->db->prepare("SELECT * FROM KY_THI WHERE maKyThi = ? LIMIT 1");
            $stmtKt->execute([$maKyThi]);
            $kt = $stmtKt->fetch();
        }
        if (!$kt) {
            $kt = $this->db->query(
                "SELECT * FROM KY_THI
                 ORDER BY CASE WHEN trangThai IN ('Đang chuẩn bị', 'Đang mở', 'Đang diễn ra', 'Đang xét tuyển') THEN 0 ELSE 1 END,
                          ngayBatDau DESC LIMIT 1"
            )->fetch();
        }
        $kh = null;
        if ($kt && !empty($kt['ngayBatDau'])) {
            $stmtKh = $this->db->prepare("SELECT * FROM KE_HOACH_TUYEN_SINH WHERE namTuyenSinh = YEAR(?) LIMIT 1");
            $stmtKh->execute([$kt['ngayBatDau']]);
            $kh = $stmtKh->fetch();
        }
        // Chỉ dùng kế hoạch đúng năm của kỳ thi; không mượn trạng thái cổng của kỳ khác.
        $congMo = false;
        if ($hasCol && $kh) {
            $congMo = ($kh['trangThaiCongHoSo'] === 'Đang mở');
        }
        if ($congMo && $kt) {
            // Kỳ ở giai đoạn chuẩn bị vẫn có thể nhận hồ sơ nếu Sở đã mở cổng trong kế hoạch.
            $congMo = in_array($kt['trangThai'], ['Đang chuẩn bị', 'Đang mở', 'Đang diễn ra', 'Đang xét tuyển'], true);
        } elseif (!$kt) {
            $congMo = false;
        }

        return [
            'congMo' => $congMo,
            'keHoach' => $kh ?: null,
            'kyThi' => $kt ?: null,
        ];
    }

    public function yeuCauLapHoSoDuThi(?string $maTruongTHCS = null, ?string $maKyThi = null): array
    {
        $dsTHCS = $this->db->query("SELECT * FROM TRUONG_THCS ORDER BY tenTruong ASC")->fetchAll();
        $dsKyThi = $this->db->query("SELECT * FROM KY_THI ORDER BY ngayBatDau DESC, maKyThi DESC")->fetchAll();
        $dsUuTien = $this->uuTienEntity->layDoiTuongUuTien();
        $cong = $this->layThongTinCongHoSo($maKyThi);

        $selectedKyThi = $maKyThi ?: ($cong['kyThi']['maKyThi'] ?? ($dsKyThi[0]['maKyThi'] ?? ''));
        // Bỏ lọc trường khi cán bộ Sở chưa chọn; cán bộ THCS vẫn truyền trường được gán.
        $selectedTHCS = trim((string)($maTruongTHCS ?? ''));

        $dsHoSoDaLap = [];
        if ($selectedKyThi !== '') {
            $sql = "
                SELECT hs.maHoSo, hs.ngayLap, hs.trangThai,
                       ts.maThiSinh, ts.cccdMaDinhDanh, ts.hoTen, ts.ngaySinh, ts.gioiTinh, ts.maTruongTHCS,
                       thcs.tenTruong AS tenTruongTHCS,
                       nd.tenDangNhap,
                       (SELECT kh.namHoc FROM KET_QUA_HOC_TAP kh
                        WHERE kh.maThiSinh = ts.maThiSinh
                        ORDER BY kh.namHoc DESC, kh.maKetQuaHocTap DESC LIMIT 1) AS namHoc,
                       (SELECT kh.diemHocTap FROM KET_QUA_HOC_TAP kh
                        WHERE kh.maThiSinh = ts.maThiSinh
                        ORDER BY kh.namHoc DESC, kh.maKetQuaHocTap DESC LIMIT 1) AS diemHocTap,
                       (SELECT kh.xepLoai FROM KET_QUA_HOC_TAP kh
                        WHERE kh.maThiSinh = ts.maThiSinh
                        ORDER BY kh.namHoc DESC, kh.maKetQuaHocTap DESC LIMIT 1) AS xepLoai,
                       (SELECT GROUP_CONCAT(DISTINCT dt.tenDoiTuong ORDER BY dt.tenDoiTuong SEPARATOR ', ')
                        FROM THI_SINH_UU_TIEN tsut
                        JOIN DOI_TUONG_UU_TIEN dt ON dt.maDoiTuong = tsut.maDoiTuong
                        WHERE tsut.maThiSinh = ts.maThiSinh) AS tenDoiTuong,
                       (SELECT MAX(dt.mucUuTien)
                        FROM THI_SINH_UU_TIEN tsut
                        JOIN DOI_TUONG_UU_TIEN dt ON dt.maDoiTuong = tsut.maDoiTuong
                        WHERE tsut.maThiSinh = ts.maThiSinh) AS mucUuTien
                FROM HO_SO_DU_THI hs
                JOIN THI_SINH ts ON ts.maThiSinh = hs.maThiSinh
                LEFT JOIN TRUONG_THCS thcs ON thcs.maTruongTHCS = ts.maTruongTHCS
                LEFT JOIN NGUOI_DUNG nd ON nd.maNguoiDung = ts.maNguoiDung
                WHERE hs.maKyThi = ?
            ";
            $params = [$selectedKyThi];
            if ($selectedTHCS !== '') {
                $sql .= " AND ts.maTruongTHCS = ?";
                $params[] = $selectedTHCS;
            }
            $sql .= " ORDER BY hs.ngayLap DESC, ts.hoTen ASC";
            $stmt = $this->db->prepare($sql);
            $stmt->execute($params);
            $dsHoSoDaLap = $stmt->fetchAll();
        }

        return [
            'dsTHCS' => $dsTHCS,
            'dsKyThi' => $dsKyThi,
            'dsUuTien' => $dsUuTien,
            'cong' => $cong,
            'selectedTHCS' => $selectedTHCS,
            'selectedKyThi' => $selectedKyThi,
            'dsHoSoDaLap' => $dsHoSoDaLap,
        ];
    }

    public function yauCauLapHoSoDuThi(?string $maTruongTHCS = null, ?string $maKyThi = null): array
    {
        return $this->yeuCauLapHoSoDuThi($maTruongTHCS, $maKyThi);
    }

    public function taiFileExcel(array $fileExcel): array
    {
        if (empty($fileExcel) || !isset($fileExcel['error']) || $fileExcel['error'] === UPLOAD_ERR_NO_FILE) {
            throw new RuntimeException('Vui lòng chọn tệp Excel (.xlsx) danh sách hồ sơ thí sinh.');
        }

        if ($fileExcel['error'] === UPLOAD_ERR_INI_SIZE || $fileExcel['error'] === UPLOAD_ERR_FORM_SIZE) {
            throw new RuntimeException('Tệp tải lên vượt quá dung lượng tối đa cho phép (tối đa 5 MB).');
        }
        if ($fileExcel['error'] !== UPLOAD_ERR_OK) {
            throw new RuntimeException('Lỗi tải tệp lên máy chủ. Vui lòng thử lại.');
        }

        $size = (int)($fileExcel['size'] ?? 0);
        if ($size <= 0 || $size > M1_ExcelHelper::MAX_FILE_BYTES) {
            throw new RuntimeException('Tệp tải lên vượt quá dung lượng tối đa cho phép (tối đa 5 MB).');
        }

        $ext = strtolower(pathinfo((string)($fileExcel['name'] ?? ''), PATHINFO_EXTENSION));
        if ($ext !== 'xlsx') {
            throw new RuntimeException('Tệp không đúng định dạng quy định hoặc không đúng mẫu template');
        }

        $rawRows = M1_ExcelHelper::docFileXlsx($fileExcel['tmp_name']);
        return $this->kiemTraTinhHopLeDuLieu($rawRows);
    }

    public function kiemTraTinhHopLeDuLieu(array $rows): array
    {
        $uuTienList = $this->uuTienEntity->layDoiTuongUuTien();
        $uuTienMap = [];
        foreach ($uuTienList as $ut) {
            $uuTienMap[$ut['maDoiTuong']] = $ut;
        }

        $existingCccd = [];
        foreach ($this->db->query("SELECT cccdMaDinhDanh FROM THI_SINH")->fetchAll(PDO::FETCH_COLUMN) as $c) {
            $existingCccd[$c] = true;
        }
        $existingUsernames = [];
        foreach ($this->db->query("SELECT tenDangNhap FROM NGUOI_DUNG")->fetchAll(PDO::FETCH_COLUMN) as $u) {
            $existingUsernames[strtolower($u)] = true;
        }

        $seenInFile = [];
        $parsedRows = [];
        $validCount = 0;
        $errorCount = 0;

        foreach ($rows as $idx => $r) {
            $excelRow = (int)($r['_excelRow'] ?? ($idx + 2));
            $cccd = preg_replace('/\s+/', '', (string)($r['CCCD_MaDinhDanh'] ?? ''));
            $hoTen = trim((string)($r['HoTen'] ?? ''));
            $ngaySinhRaw = trim((string)($r['NgaySinh'] ?? ''));
            $gioiTinh = trim((string)($r['GioiTinh'] ?? ''));
            $diaChi = trim((string)($r['DiaChi'] ?? ''));
            $namHoc = trim((string)($r['NamHoc'] ?? ''));
            $diemRaw = str_replace(',', '.', trim((string)($r['DiemHocTap'] ?? '')));
            $xepLoai = trim((string)($r['XepLoai'] ?? ''));
            $maUuTien = trim((string)($r['MaDoiTuongUuTien'] ?? '')) ?: 'UT00';

            $rowErrors = [];
            $badFields = [];

            if (!preg_match('/^[0-9]{9,20}$/', $cccd)) {
                $badFields[] = 'CCCD_MaDinhDanh';
                $rowErrors[] = 'CCCD/Mã định danh phải gồm 9–20 chữ số.';
            } elseif (isset($seenInFile[$cccd])) {
                $badFields[] = 'CCCD_MaDinhDanh';
                $rowErrors[] = "CCCD/Mã định danh bị trùng lặp trong tệp (đã xuất hiện ở dòng {$seenInFile[$cccd]}).";
            } elseif (isset($existingCccd[$cccd]) || isset($existingUsernames[strtolower($cccd)])) {
                $badFields[] = 'CCCD_MaDinhDanh';
                $rowErrors[] = 'CCCD/Mã định danh đã tồn tại trong hệ thống.';
            }
            if ($cccd !== '') {
                $seenInFile[$cccd] = $excelRow;
            }

            if ($hoTen === '' || mb_strlen($hoTen) > 100) {
                $badFields[] = 'HoTen';
                $rowErrors[] = 'Họ tên không được bỏ trống (tối đa 100 ký tự).';
            }

            $ngaySinh = self::parseDateString($ngaySinhRaw);
            if ($ngaySinh === null || $ngaySinh >= date('Y-m-d')) {
                $badFields[] = 'NgaySinh';
                $rowErrors[] = 'Ngày sinh không hợp lệ (định dạng YYYY-MM-DD hoặc DD/MM/YYYY).';
            }

            if (!in_array($gioiTinh, ['Nam', 'Nữ', 'Khác'], true)) {
                $badFields[] = 'GioiTinh';
                $rowErrors[] = 'Giới tính phải là Nam, Nữ hoặc Khác.';
            }

            if (mb_strlen($diaChi) > 255) {
                $badFields[] = 'DiaChi';
                $rowErrors[] = 'Địa chỉ vượt quá 255 ký tự.';
            }

            if (!preg_match('/^\d{4}-\d{4}$/', $namHoc)) {
                $badFields[] = 'NamHoc';
                $rowErrors[] = 'Năm học phải có định dạng YYYY-YYYY (VD: 2025-2026).';
            }

            if ($diemRaw === '' || !is_numeric($diemRaw) || (float)$diemRaw < 0 || (float)$diemRaw > 10) {
                $badFields[] = 'DiemHocTap';
                $rowErrors[] = 'Điểm học tập phải nằm trong khoảng 0.00 đến 10.00.';
            }

            if (!in_array($xepLoai, ['Giỏi', 'Khá', 'Trung bình', 'Yếu'], true)) {
                $badFields[] = 'XepLoai';
                $rowErrors[] = 'Xếp loại phải là Giỏi, Khá, Trung bình hoặc Yếu.';
            }

            if (!isset($uuTienMap[$maUuTien])) {
                $badFields[] = 'MaDoiTuongUuTien';
                $rowErrors[] = "Mã đối tượng ưu tiên '{$maUuTien}' không tồn tại.";
            }

            $hopLe = empty($rowErrors);
            if ($hopLe) {
                $validCount++;
            } else {
                $errorCount++;
            }

            $parsedRows[] = [
                'excelRow' => $excelRow,
                'cccdMaDinhDanh' => $cccd,
                'hoTen' => $hoTen,
                'ngaySinh' => $ngaySinh ?? $ngaySinhRaw,
                'gioiTinh' => $gioiTinh,
                'diaChi' => $diaChi,
                'namHoc' => $namHoc,
                'diemHocTap' => is_numeric($diemRaw) ? round((float)$diemRaw, 2) : $diemRaw,
                'xepLoai' => $xepLoai,
                'maDoiTuong' => $maUuTien,
                'tenDoiTuong' => $uuTienMap[$maUuTien]['tenDoiTuong'] ?? 'Không hợp lệ',
                'mucUuTien' => $uuTienMap[$maUuTien]['mucUuTien'] ?? 0,
                'hopLe' => $hopLe,
                'badFields' => $badFields,
                'errors' => $rowErrors,
            ];
        }

        return [
            'hopLe' => ($errorCount === 0 && $validCount > 0),
            'totalCount' => count($parsedRows),
            'validCount' => $validCount,
            'errorCount' => $errorCount,
            'rows' => $parsedRows,
        ];
    }

    public function taoHoSoDuThi(array $rows, string $maTruongTHCS, string $maKyThi, string $maCanBo): array
    {
        $cong = $this->layThongTinCongHoSo($maKyThi);
        if (!$cong['congMo']) {
            throw new RuntimeException('Cổng tiếp nhận hồ sơ dự thi trực tuyến của Sở GD&ĐT hiện đang đóng cho kỳ thi này.');
        }

        if ($maTruongTHCS === '' || $maKyThi === '') {
            throw new RuntimeException('Vui lòng chọn Trường THCS và Kỳ thi trước khi tạo hồ sơ.');
        }

        $recheckRows = [];
        foreach ($rows as $r) {
            $recheckRows[] = [
                '_excelRow' => $r['excelRow'] ?? 0,
                'CCCD_MaDinhDanh' => $r['cccdMaDinhDanh'] ?? '',
                'HoTen' => $r['hoTen'] ?? '',
                'NgaySinh' => $r['ngaySinh'] ?? '',
                'GioiTinh' => $r['gioiTinh'] ?? '',
                'DiaChi' => $r['diaChi'] ?? '',
                'NamHoc' => $r['namHoc'] ?? '',
                'DiemHocTap' => $r['diemHocTap'] ?? '',
                'XepLoai' => $r['xepLoai'] ?? '',
                'MaDoiTuongUuTien' => $r['maDoiTuong'] ?? 'UT00',
            ];
        }
        $validation = $this->kiemTraTinhHopLeDuLieu($recheckRows);
        if (!$validation['hopLe']) {
            throw new RuntimeException('Dữ liệu trong tệp Excel không hợp lệ hoặc đã tồn tại trong hệ thống. Vui lòng kiểm tra lại.');
        }

        $today = date('Y-m-d');
        $created = [];

        try {
            $this->db->beginTransaction();

            $nextUsername = m1CreateSequentialGenerator($this->db, 'NGUOI_DUNG', 'tenDangNhap', 'ts', 3, true);
            $nextMaHoSo = m1CreateSequentialGenerator($this->db, 'HO_SO_DU_THI', 'maHoSo', 'HS', 2, false);

            $stmtUuTien = $this->db->prepare("INSERT INTO THI_SINH_UU_TIEN (maThiSinh, maDoiTuong) VALUES (?, ?)");

            foreach ($validation['rows'] as $row) {
                $defaultPass = 'Demo@2027';
                $tenDangNhap = $nextUsername();

                $account = $this->taiKhoanEntity->taoTaiKhoan(
                    m1GenerateShortId('ND'),
                    '',
                    $tenDangNhap,
                    $defaultPass,
                    $row['hoTen']
                );

                $maThiSinh = $this->thiSinhEntity->taoThiSinh([
                    'cccdMaDinhDanh' => $row['cccdMaDinhDanh'],
                    'hoTen' => $row['hoTen'],
                    'ngaySinh' => $row['ngaySinh'],
                    'gioiTinh' => $row['gioiTinh'],
                    'diaChi' => $row['diaChi'] ?: null,
                    'maTruongTHCS' => $maTruongTHCS,
                    'maNguoiDung' => $account['maTaiKhoan'],
                ]);

                $this->kqhtEntity->luuKetQuaHocTap(
                    $maThiSinh,
                    $row['namHoc'],
                    (float)$row['diemHocTap'],
                    $row['xepLoai']
                );

                $stmtUuTien->execute([$maThiSinh, $row['maDoiTuong']]);

                $hsInfo = $this->hoSoEntity->taoHoSo(
                    $nextMaHoSo(),
                    $maThiSinh,
                    $today,
                    'Đã duyệt',
                    $maKyThi
                );
                $this->hoSoEntity->luuHoSo(
                    $hsInfo['maHoSo'],
                    $maThiSinh,
                    $today,
                    'Đã duyệt',
                    $maKyThi
                );

                $created[] = [
                    'maHoSo' => $hsInfo['maHoSo'],
                    'maThiSinh' => $maThiSinh,
                    'cccdMaDinhDanh' => $row['cccdMaDinhDanh'],
                    'hoTen' => $row['hoTen'],
                    'tenDangNhap' => $account['tenDangNhap'],
                    'matKhauTam' => $account['matKhauTam'],
                ];
            }

            $this->nhatKyEntity->capNhatNhatKy(
                null,
                $maCanBo,
                date('Y-m-d H:i:s'),
                'LAP_HO_SO_DU_THI',
                'Lập ' . count($created) . " hồ sơ dự thi và cấp tài khoản thí sinh cho trường {$maTruongTHCS} (Kỳ {$maKyThi}).",
                'HO_SO_DU_THI',
                $maTruongTHCS
            );

            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw new RuntimeException('Không thể lưu hồ sơ. Vui lòng thử lại.', 0, $e);
        }

        return [
            'soLuong' => count($created),
            'created' => $created,
        ];
    }

    private static function parseDateString(string $raw): ?string
    {
        if ($raw === '') {
            return null;
        }
        if (preg_match('/^(\d{4})-(\d{2})-(\d{2})$/', $raw, $m)) {
            if (checkdate((int)$m[2], (int)$m[3], (int)$m[1])) {
                return $raw;
            }
            return null;
        }
        if (preg_match('/^(\d{1,2})\/(\d{1,2})\/(\d{4})$/', $raw, $m)) {
            $d = (int)$m[1];
            $mo = (int)$m[2];
            $y = (int)$m[3];
            if (checkdate($mo, $d, $y)) {
                return sprintf('%04d-%02d-%02d', $y, $mo, $d);
            }
            return null;
        }
        return null;
    }
}

/* ============================================================================
 * CONTROL 3: CTRL_DangKyNguyenVong (Use Case: Đăng ký nguyện vọng)
 * ============================================================================ */

class CTRL_DangKyNguyenVong
{
    private PDO $db;
    private M1_TruongTHPT $truongEntity;
    private M1_HeXetTuyen $heEntity;
    private M1_ThiSinh $thiSinhEntity;
    private M1_HoSoDuThi $hoSoEntity;
    private M1_NguyenVong $nguyenVongEntity;
    private M1_NhatKyHeThong $nhatKyEntity;

    public function __construct(PDO $db)
    {
        $this->db = $db;
        $this->truongEntity = new M1_TruongTHPT($db);
        $this->heEntity = new M1_HeXetTuyen($db);
        $this->thiSinhEntity = new M1_ThiSinh($db);
        $this->hoSoEntity = new M1_HoSoDuThi($db);
        $this->nguyenVongEntity = new M1_NguyenVong($db);
        $this->nhatKyEntity = new M1_NhatKyHeThong($db);
    }

    public function kiemTraCongNguyenVong(?string $maKyThi = null): array
    {
        $hasStatusCol = m1ColumnExists($this->db, 'KE_HOACH_TUYEN_SINH', 'trangThaiCongNguyenVong');
        $hasDeadlineCol = m1ColumnExists($this->db, 'KE_HOACH_TUYEN_SINH', 'hanChotNguyenVong');

        $kt = null;
        if ($maKyThi) {
            $stmt = $this->db->prepare("SELECT * FROM KY_THI WHERE maKyThi = ? LIMIT 1");
            $stmt->execute([$maKyThi]);
            $kt = $stmt->fetch();
        }
        if (!$kt) {
            $kt = $this->db->query(
                "SELECT * FROM KY_THI
                 ORDER BY CASE WHEN trangThai IN ('Đang mở', 'Đang diễn ra', 'Đang xét tuyển') THEN 0 ELSE 1 END,
                          ngayBatDau DESC LIMIT 1"
            )->fetch();
        }

        $kh = null;
        if ($kt && !empty($kt['ngayBatDau'])) {
            $stmtKh = $this->db->prepare("SELECT * FROM KE_HOACH_TUYEN_SINH WHERE namTuyenSinh = YEAR(?) LIMIT 1");
            $stmtKh->execute([$kt['ngayBatDau']]);
            $kh = $stmtKh->fetch();
        }
        // Không lấy trạng thái của kế hoạch năm khác nếu kỳ thi chưa có kế hoạch tương ứng.
        $congMo = false;
        $lyDoDong = '';
        $hanChot = null;

        if (!$kt) {
            $lyDoDong = 'Chưa có kỳ thi tuyển sinh được cấu hình.';
        } elseif (!$kh) {
            $lyDoDong = 'Chưa có kế hoạch tuyển sinh cho năm của kỳ thi này.';
        } elseif (!$hasStatusCol) {
            $lyDoDong = 'Cơ sở dữ liệu chưa có cấu hình trạng thái cổng đăng ký nguyện vọng.';
        } elseif ($kh['trangThaiCongNguyenVong'] === 'Đang mở') {
            $congMo = true;
        } else {
            $lyDoDong = 'Cổng đăng ký/điều chỉnh nguyện vọng hiện đang đóng.';
        }
        if ($congMo && $hasDeadlineCol && $kh && !empty($kh['hanChotNguyenVong'])) {
            $hanChot = $kh['hanChotNguyenVong'];
            if (strtotime($hanChot) < time()) {
                $congMo = false;
                $lyDoDong = 'Đã hết thời hạn đăng ký/điều chỉnh nguyện vọng (' . date('d/m/Y H:i', strtotime($hanChot)) . ').';
            }
        }
        if ($congMo && $kt && !in_array($kt['trangThai'], ['Đang chuẩn bị', 'Đang mở', 'Đang diễn ra', 'Đang xét tuyển'], true)) {
            $congMo = false;
            $lyDoDong = 'Kỳ thi hiện không trong thời gian mở đăng ký nguyện vọng.';
        }

        return [
            'congMo' => $congMo,
            'lyDoDong' => $lyDoDong,
            'hanChot' => $hanChot,
            'keHoach' => $kh ?: null,
            'kyThi' => $kt ?: null,
        ];
    }

    public function xacNhanThamGiaDuThi(string $maNguoiDung): array
    {
        $thiSinh = $this->thiSinhEntity->layTheoNguoiDung($maNguoiDung);
        if (!$thiSinh) {
            throw new RuntimeException('Không tìm thấy thông tin thí sinh gắn với tài khoản này.');
        }
        $cong = $this->kiemTraCongNguyenVong();
        if (!$cong['kyThi']) {
            throw new RuntimeException('Hệ thống chưa khởi tạo kỳ thi.');
        }
        $maKyThi = $cong['kyThi']['maKyThi'];
        $existing = $this->hoSoEntity->layTheoThiSinhVaKyThi($thiSinh['maThiSinh'], $maKyThi);
        if ($existing) {
            return $existing;
        }
        $nextMaHoSo = m1CreateSequentialGenerator($this->db, 'HO_SO_DU_THI', 'maHoSo', 'HS', 2, false);
        $maHoSo = $nextMaHoSo();
        $this->hoSoEntity->luuHoSo($maHoSo, $thiSinh['maThiSinh'], date('Y-m-d'), 'Đã duyệt', $maKyThi);
        return $this->hoSoEntity->layTheoThiSinhVaKyThi($thiSinh['maThiSinh'], $maKyThi);
    }

    public function yeuCauDangKyNguyenVong(string $maNguoiDung, ?string $maKyThi = null): array
    {
        $thiSinh = $this->thiSinhEntity->layTheoNguoiDung($maNguoiDung);
        if (($maKyThi === null || $maKyThi === '') && $thiSinh) {
            $stmtLatest = $this->db->prepare(
                "SELECT hs.maKyThi FROM HO_SO_DU_THI hs
                 JOIN KY_THI kt ON kt.maKyThi = hs.maKyThi
                 WHERE hs.maThiSinh = ?
                 ORDER BY kt.ngayBatDau DESC, hs.maHoSo DESC LIMIT 1"
            );
            $stmtLatest->execute([$thiSinh['maThiSinh']]);
            $foundKyThi = $stmtLatest->fetchColumn();
            if ($foundKyThi) {
                $maKyThi = (string)$foundKyThi;
            }
        }
        $cong = $this->kiemTraCongNguyenVong($maKyThi);
        $activeKyThi = $cong['kyThi']['maKyThi'] ?? $maKyThi;

        $hoSo = ($thiSinh && $activeKyThi)
            ? $this->hoSoEntity->layTheoThiSinhVaKyThi($thiSinh['maThiSinh'], $activeKyThi)
            : null;
        $nguyenVongs = ($thiSinh && $activeKyThi)
            ? $this->nguyenVongEntity->getDanhSachNguyenVong($thiSinh['maThiSinh'], $activeKyThi)
            : [];

        $daXacNhan = false;
        foreach ($nguyenVongs as $nv) {
            if ($nv['trangThai'] === 'Đã xác nhận') {
                $daXacNhan = true;
                break;
            }
        }

        return [
            'cong' => $cong,
            'thiSinh' => $thiSinh,
            'hoSo' => $hoSo,
            'nguyenVongs' => $nguyenVongs,
            'daXacNhan' => $daXacNhan,
            'dsTruong' => $this->truongEntity->getDanhSachTruongTHPT(),
            'dsHe' => $this->heEntity->getDanhSachHeXetTuyen(),
        ];
    }

    public function KiemTraTinhHopLe(array $danhSachNguyenVong): array
    {
        $dsTruongIds = array_column($this->truongEntity->getDanhSachTruongTHPT(), 'maTruongTHPT');
        $dsHeIds = array_column($this->heEntity->getDanhSachHeXetTuyen(), 'maHeXetTuyen');

        $clean = [];
        $seenGap = false;
        $seenPairs = [];

        for ($slot = 1; $slot <= 3; $slot++) {
            $item = $danhSachNguyenVong[$slot] ?? ['maTruongTHPT' => '', 'maHeXetTuyen' => ''];
            $maTruong = trim((string)($item['maTruongTHPT'] ?? ''));
            $maHe = trim((string)($item['maHeXetTuyen'] ?? ''));

            $bothEmpty = ($maTruong === '' && $maHe === '');
            $oneEmpty = ($maTruong === '' xor $maHe === '');

            if ($oneEmpty) {
                return [
                    'hopLe' => false,
                    'loaiLoi' => 'THONG_TIN_KHONG_HOP_LE',
                    'thongBao' => "Thông tin nguyện vọng không hợp lệ (NV{$slot} chưa chọn đầy đủ Trường THPT và Hệ xét tuyển).",
                ];
            }

            if ($bothEmpty) {
                if ($slot === 1) {
                    return [
                        'hopLe' => false,
                        'loaiLoi' => 'SO_LUONG_KHONG_DUNG',
                        'thongBao' => 'Số lượng nguyện vọng không hợp lệ: Thí sinh phải đăng ký ít nhất Nguyện vọng 1 (NV1).',
                    ];
                }
                $seenGap = true;
                continue;
            }

            if ($seenGap) {
                return [
                    'hopLe' => false,
                    'loaiLoi' => 'SO_LUONG_KHONG_DUNG',
                    'thongBao' => 'Số lượng nguyện vọng không hợp lệ: Không được bỏ trống nguyện vọng ở giữa (ví dụ chọn NV3 khi chưa chọn NV2).',
                ];
            }

            if (!in_array($maTruong, $dsTruongIds, true) || !in_array($maHe, $dsHeIds, true)) {
                return [
                    'hopLe' => false,
                    'loaiLoi' => 'THONG_TIN_KHONG_HOP_LE',
                    'thongBao' => "Thông tin nguyện vọng không hợp lệ tại NV{$slot}.",
                ];
            }

            $pairKey = $maTruong . '|' . $maHe;
            if (isset($seenPairs[$pairKey])) {
                return [
                    'hopLe' => false,
                    'loaiLoi' => 'NGUYEN_VONG_TRUNG',
                    'thongBao' => "Nguyện vọng bị trùng: NV{$slot} trùng trường và hệ xét tuyển với NV{$seenPairs[$pairKey]}.",
                ];
            }
            $seenPairs[$pairKey] = $slot;

            $clean[] = [
                'thuTuUuTien' => $slot,
                'maTruongTHPT' => $maTruong,
                'maHeXetTuyen' => $maHe,
            ];
        }

        if (count($clean) < 1 || count($clean) > 3) {
            return [
                'hopLe' => false,
                'loaiLoi' => 'SO_LUONG_KHONG_DUNG',
                'thongBao' => 'Số lượng nguyện vọng không hợp lệ (chỉ cho phép từ 1 đến 3 nguyện vọng).',
            ];
        }

        return [
            'hopLe' => true,
            'loaiLoi' => null,
            'thongBao' => null,
            'danhSachHopLe' => $clean,
        ];
    }

    public function kiemTraNguyenVong(string $maThiSinh, array $danhSachNguyenVong): array
    {
        return $this->KiemTraTinhHopLe($danhSachNguyenVong);
    }

    public function giuTrangThaiChuaXacNhan(string $maHoSo, array $danhSachNV): array
    {
        try {
            $this->db->beginTransaction();

            $stmtCheck = $this->db->prepare("SELECT COUNT(*) FROM NGUYEN_VONG WHERE maHoSo = ? AND trangThai = 'Đã xác nhận'");
            $stmtCheck->execute([$maHoSo]);
            if ((int)$stmtCheck->fetchColumn() > 0) {
                throw new RuntimeException('Thí sinh đã xác nhận chính thức nguyện vọng trước đó.');
            }

            $stmtDel = $this->db->prepare("DELETE FROM NGUYEN_VONG WHERE maHoSo = ? AND trangThai = 'Chưa xác nhận'");
            $stmtDel->execute([$maHoSo]);

            $stmtIns = $this->db->prepare(
                "INSERT INTO NGUYEN_VONG (maNguyenVong, maHoSo, maTruongTHPT, maHeXetTuyen, thuTuUuTien, trangThai, thoiGianXacNhan, thoiGianCapNhat)
                 VALUES (?, ?, ?, ?, ?, 'Chưa xác nhận', NULL, NULL)"
            );
            foreach ($danhSachNV as $nv) {
                $stmtIns->execute([
                    m1GenerateShortId('NV'),
                    $maHoSo,
                    $nv['maTruongTHPT'],
                    $nv['maHeXetTuyen'],
                    (int)$nv['thuTuUuTien'],
                ]);
            }

            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }

        return $danhSachNV;
    }

    public function luuDanhSachNguyenVongChinhThuc(
        string $maThiSinh,
        string $maHoSo,
        array $danhSachNV,
        string $maNguoiDung
    ): string {
        $stmtHsKt = $this->db->prepare("SELECT maKyThi FROM HO_SO_DU_THI WHERE maHoSo = ? LIMIT 1");
        $stmtHsKt->execute([$maHoSo]);
        $maKyThiHoSo = $stmtHsKt->fetchColumn() ?: null;
        $cong = $this->kiemTraCongNguyenVong($maKyThiHoSo ? (string)$maKyThiHoSo : null);
        if (!$cong['congMo']) {
            throw new RuntimeException($cong['lyDoDong'] ?: 'Cổng đăng ký nguyện vọng đang đóng.');
        }

        $indexed = [];
        foreach ($danhSachNV as $nv) {
            $indexed[(int)$nv['thuTuUuTien']] = $nv;
        }
        $check = $this->kiemTraNguyenVong($maThiSinh, $indexed);
        if (!$check['hopLe']) {
            throw new RuntimeException($check['thongBao']);
        }

        $now = date('Y-m-d H:i:s');

        try {
            $this->db->beginTransaction();

            $stmtConfirmed = $this->db->prepare("SELECT COUNT(*) FROM NGUYEN_VONG WHERE maHoSo = ? AND trangThai = 'Đã xác nhận'");
            $stmtConfirmed->execute([$maHoSo]);
            if ((int)$stmtConfirmed->fetchColumn() > 0) {
                throw new RuntimeException('Nguyện vọng đã được xác nhận chính thức. Vui lòng sử dụng chức năng Cập nhật nguyện vọng.');
            }

            $stmtDel = $this->db->prepare("DELETE FROM NGUYEN_VONG WHERE maHoSo = ?");
            $stmtDel->execute([$maHoSo]);

            foreach ($check['danhSachHopLe'] as $nv) {
                $this->nguyenVongEntity->LuuNguyenVong(
                    m1GenerateShortId('NV'),
                    $maThiSinh,
                    $nv['maTruongTHPT'],
                    $nv['thuTuUuTien'],
                    $nv['maHeXetTuyen'],
                    'Đã xác nhận',
                    $now,
                    $maHoSo
                );
            }

            $this->nhatKyEntity->ghiVetNhatKyHeThong(
                null,
                $maNguoiDung,
                $now,
                'DANG_KY_NGUYEN_VONG',
                'Thí sinh ' . $maThiSinh . ' xác nhận chính thức ' . count($check['danhSachHopLe']) . ' nguyện vọng.',
                $maThiSinh
            );

            $this->db->commit();
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw new RuntimeException('Không thể lưu nguyện vọng. Vui lòng thử lại', 0, $e);
        }

        return $now;
    }
}

/* ============================================================================
 * CONTROL 4: CTRL_CapNhatNguyenVong (Use Case: Cập Nhật Nguyện Vọng)
 * ============================================================================ */

class CTRL_CapNhatNguyenVong
{
    private PDO $db;
    private M1_NguyenVong $nguyenVongEntity;
    private M1_TruongTHPT $truongEntity;
    private M1_HeXetTuyen $heEntity;
    private M1_ThiSinh $thiSinhEntity;
    private M1_HoSoDuThi $hoSoEntity;
    private M1_NhatKyHeThong $nhatKyEntity;
    private CTRL_DangKyNguyenVong $dangKyCtrl;

    public function __construct(PDO $db)
    {
        $this->db = $db;
        $this->nguyenVongEntity = new M1_NguyenVong($db);
        $this->truongEntity = new M1_TruongTHPT($db);
        $this->heEntity = new M1_HeXetTuyen($db);
        $this->thiSinhEntity = new M1_ThiSinh($db);
        $this->hoSoEntity = new M1_HoSoDuThi($db);
        $this->nhatKyEntity = new M1_NhatKyHeThong($db);
        $this->dangKyCtrl = new CTRL_DangKyNguyenVong($db);
    }

    public function layDanhSachNguyenVong(string $maNguoiDungOrThiSinh, ?string $maKyThi = null): array
    {
        $thiSinh = $this->thiSinhEntity->layTheoNguoiDung($maNguoiDungOrThiSinh);
        if (!$thiSinh) {
            $stmt = $this->db->prepare("SELECT * FROM THI_SINH WHERE maThiSinh = ? LIMIT 1");
            $stmt->execute([$maNguoiDungOrThiSinh]);
            $thiSinh = $stmt->fetch() ?: null;
        }
        if (($maKyThi === null || $maKyThi === '') && $thiSinh) {
            $stmtLatest = $this->db->prepare(
                "SELECT hs.maKyThi FROM HO_SO_DU_THI hs
                 JOIN KY_THI kt ON kt.maKyThi = hs.maKyThi
                 WHERE hs.maThiSinh = ?
                 ORDER BY kt.ngayBatDau DESC, hs.maHoSo DESC LIMIT 1"
            );
            $stmtLatest->execute([$thiSinh['maThiSinh']]);
            $foundKyThi = $stmtLatest->fetchColumn();
            if ($foundKyThi) {
                $maKyThi = (string)$foundKyThi;
            }
        }
        $cong = $this->yeuCauKiemTraThoiHan($maKyThi);
        $activeKyThi = $cong['kyThi']['maKyThi'] ?? $maKyThi;

        $hoSo = ($thiSinh && $activeKyThi)
            ? $this->hoSoEntity->layTheoThiSinhVaKyThi($thiSinh['maThiSinh'], $activeKyThi)
            : null;
        $nguyenVongs = ($thiSinh && $activeKyThi)
            ? $this->nguyenVongEntity->getDanhSachNguyenVong($thiSinh['maThiSinh'], $activeKyThi)
            : [];

        $daDangKyChinhThuc = false;
        foreach ($nguyenVongs as $nv) {
            if ($nv['trangThai'] === 'Đã xác nhận') {
                $daDangKyChinhThuc = true;
                break;
            }
        }

        return [
            'cong' => $cong,
            'thiSinh' => $thiSinh,
            'hoSo' => $hoSo,
            'nguyenVongs' => $nguyenVongs,
            'daDangKyChinhThuc' => $daDangKyChinhThuc,
            'dsTruong' => $this->truongEntity->getDanhSachTruongTHPT(),
            'dsHe' => $this->heEntity->getDanhSachHeXetTuyen(),
        ];
    }

    public function huyBoChinhSua(string $maThiSinh): array
    {
        unset($_SESSION['m1_cap_nhat_draft_' . $maThiSinh]);
        return $this->nguyenVongEntity->getDanhSachNguyenVong($maThiSinh);
    }

    public function kiemTraTrungTruongCungHeXetTuyen(array $danhSachNV): array
    {
        $check = $this->dangKyCtrl->KiemTraTinhHopLe($danhSachNV);
        if (!$check['hopLe']) {
            if ($check['loaiLoi'] === 'NGUYEN_VONG_TRUNG') {
                $check['thongBao'] = 'Thông tin nguyện vọng bị trùng lặp trường trong cùng hệ xét tuyển';
            }
            return $check;
        }
        return $check;
    }

    public function kiemTraNguyenVong(string $maThiSinh, array $danhSachNV): array
    {
        return $this->kiemTraTrungTruongCungHeXetTuyen($danhSachNV);
    }

    public function yeuCauKiemTraThoiHan(?string $maKyThi = null): array
    {
        return $this->dangKyCtrl->kiemTraCongNguyenVong($maKyThi);
    }

    public function kiemTraThoiHanCong(?string $maKyThi = null): bool
    {
        $info = $this->yeuCauKiemTraThoiHan($maKyThi);
        return (bool)$info['congMo'];
    }

    public function capNhatNguyenVongChinhThuc(
        string $maThiSinh,
        string $maHoSo,
        array $danhSachNVMoi,
        string $maNguoiDung,
        ?string $maKyThi = null
    ): string {
        if (!$this->kiemTraThoiHanCong($maKyThi)) {
            unset($_SESSION['m1_cap_nhat_draft_' . $maThiSinh]);
            throw new RuntimeException('Đã hết thời hạn khóa cổng đăng ký. Hệ thống tự động hủy các thay đổi chưa được xác nhận và giữ nguyên bản đăng ký chính thức gần nhất.');
        }

        $indexed = [];
        foreach ($danhSachNVMoi as $nv) {
            $indexed[(int)$nv['thuTuUuTien']] = $nv;
        }
        $check = $this->kiemTraNguyenVong($maThiSinh, $indexed);
        if (!$check['hopLe']) {
            throw new RuntimeException($check['thongBao']);
        }

        $now = date('Y-m-d H:i:s');

        try {
            $this->db->beginTransaction();

            $this->nguyenVongEntity->capNhatNguyenVongMoi($check['danhSachHopLe'], $now, $maHoSo);

            $moTa = [];
            foreach ($check['danhSachHopLe'] as $nv) {
                $moTa[] = "NV{$nv['thuTuUuTien']}: {$nv['maTruongTHPT']} ({$nv['maHeXetTuyen']})";
            }

            $this->nhatKyEntity->ghiVetNhatKyHeThong(
                null,
                $maNguoiDung,
                $now,
                'CAP_NHAT_NGUYEN_VONG',
                'Cập nhật nguyện vọng thí sinh ' . $maThiSinh . ': ' . implode('; ', $moTa),
                $maThiSinh
            );

            $this->db->commit();
            unset($_SESSION['m1_cap_nhat_draft_' . $maThiSinh]);
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) {
                $this->db->rollBack();
            }
            throw $e;
        }

        return $now;
    }
}
