<?php
// modules/module5_backend.php
// Tầng Control & Entity - Module 5: Kết quả tuyển sinh & Nhập học

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Tích hợp config.php của theme nếu tồn tại
$configPath = __DIR__ . '/../../includes/config.php';
if (file_exists($configPath)) {
    require_once $configPath;
}

/**
 * Khởi tạo kết nối PDO chuẩn từ config.php hoặc mặc định XAMPP
 */
function getModule5PDO(): PDO {
    return getDatabaseConnection();
}

/**
 * Tạo mã định danh ngắn tối đa 10 ký tự (khớp VARCHAR(10) trong CSDL)
 */
function generateShortId(string $prefix): string {
    $rand = strtoupper(substr(bin2hex(random_bytes(4)), 0, 10 - strlen($prefix)));
    return $prefix . $rand;
}

function saveModule5Export(string $fileName, string $contents): string {
    $directory = dirname(__DIR__, 2) . '/storage/module5/exports';
    if (!is_dir($directory) && !mkdir($directory, 0770, true) && !is_dir($directory)) {
        throw new RuntimeException('Không thể tạo thư mục lưu tệp xuất.');
    }
    $path = $directory . DIRECTORY_SEPARATOR . basename($fileName);
    if (file_put_contents($path, $contents, LOCK_EX) === false) {
        throw new RuntimeException('Không thể lưu tệp xuất.');
    }
    return 'storage/module5/exports/' . basename($fileName);
}

/**
 * ============================================================================
 * CONTROL 1: DK_PheDuyetKQTS (Use Case: Phê duyệt kết quả tuyển sinh)
 * Actor chính: Cán bộ Sở GD&ĐT
 * ============================================================================
 */
class DK_PheDuyetKQTS {
    private PDO $db;

    public function __construct(PDO $db) {
        $this->db = $db;
    }

    /**
     * Bước 2 & Alternative Flow 2.1: Kiểm tra dữ liệu phục vụ xét tuyển
     */
    public function yeuCauKiemTraDuLieu(string $maKyThi): array {
        $thieu = [];

        // 1. Kiểm tra hồ sơ dự thi đã duyệt
        $stmtHS = $this->db->prepare("SELECT COUNT(*) FROM HO_SO_DU_THI WHERE maKyThi = ? AND trangThai = 'Đã duyệt'");
        $stmtHS->execute([$maKyThi]);
        $soHoSo = (int)$stmtHS->fetchColumn();
        if ($soHoSo === 0) {
            $thieu[] = "Chưa có hồ sơ dự thi nào ở trạng thái 'Đã duyệt' cho kỳ thi này.";
        }

        // Số môn phải thi lấy theo lịch của kỳ tuyển sinh đang chọn.
        $stmtSoMon = $this->db->prepare(
            "SELECT COUNT(DISTINCT maMon) FROM CA_THI WHERE maKyThi = ? AND maMon IS NOT NULL"
        );
        $stmtSoMon->execute([$maKyThi]);
        $soMonCanCo = (int)$stmtSoMon->fetchColumn();
        if ($soMonCanCo === 0) {
            $thieu[] = 'Kỳ thi chưa được xếp lịch môn thi.';
        }

        // Kiểm tra tất cả bài thi của từng hồ sơ đã có điểm chốt.
        $stmtDiem = $this->db->prepare("
            SELECT COUNT(*)
            FROM HO_SO_DU_THI hs
            WHERE hs.maKyThi = ? AND hs.trangThai = 'Đã duyệt'
              AND EXISTS (
                  SELECT 1
                  FROM CA_THI ca
                  WHERE ca.maKyThi = hs.maKyThi AND ca.maMon IS NOT NULL
                    AND NOT EXISTS (
                        SELECT 1
                        FROM PHAN_BO_THI_SINH pb
                        JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo
                        JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
                        WHERE pb.maHoSo = hs.maHoSo
                          AND bt.maMon = ca.maMon
                          AND dt.trangThai = 'Đã chốt'
                    )
              )
        ");
        $stmtDiem->execute([$maKyThi]);
        $hoSoThieuDiem = (int)$stmtDiem->fetchColumn();
        if ($hoSoThieuDiem > 0) {
            $thieu[] = "Còn {$hoSoThieuDiem} hồ sơ thí sinh chưa có đầy đủ điểm thi chính thức ('Đã chốt').";
        }

        // 3. kiemTraNguyenVongDaXacNhan()
        $stmtNV = $this->db->prepare("
            SELECT COUNT(*) FROM HO_SO_DU_THI hs
            WHERE hs.maKyThi = ? AND hs.trangThai = 'Đã duyệt'
              AND NOT EXISTS (
                  SELECT 1 FROM NGUYEN_VONG nv
                  WHERE nv.maHoSo = hs.maHoSo AND nv.trangThai = 'Đã xác nhận'
              )
        ");
        $stmtNV->execute([$maKyThi]);
        $hoSoThieuNV = (int)$stmtNV->fetchColumn();
        if ($hoSoThieuNV > 0) {
            $thieu[] = "Có {$hoSoThieuNV} thí sinh chưa xác nhận chính thức nguyện vọng.";
        }

        // 4. Kiểm tra có chỉ tiêu được duyệt cho từng trường/hệ đã đăng ký.
        $stmtCT = $this->db->prepare("
            SELECT COUNT(DISTINCT hs.maHoSo)
            FROM NGUYEN_VONG nv
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = nv.maHoSo
            WHERE hs.maKyThi = ? AND nv.trangThai = 'Đã xác nhận'
              AND NOT EXISTS (
                  SELECT 1
                  FROM CHI_TIEU_TUYEN_SINH ct
                  JOIN KE_HOACH_TUYEN_SINH kh ON kh.maKeHoach = ct.maKeHoach
                  JOIN KY_THI kt ON kt.maKyThi = hs.maKyThi
                               AND YEAR(kt.ngayBatDau) = kh.namTuyenSinh
                  WHERE ct.maTruongTHPT = nv.maTruongTHPT
                    AND ct.maHeXetTuyen = nv.maHeXetTuyen
                    AND kh.trangThai = 'Đã ban hành'
                    AND ct.trangThaiPheDuyet = 'Đã phê duyệt'
              )
        ");
        $stmtCT->execute([$maKyThi]);
        $hoSoThieuChiTieu = (int)$stmtCT->fetchColumn();
        if ($hoSoThieuChiTieu > 0) {
            $thieu[] = "Có {$hoSoThieuChiTieu} nguyện vọng chưa có chỉ tiêu được phê duyệt tương ứng với trường và hệ xét tuyển.";
        }

        // 5. kiemTraQuyTacXetTuyen()
        $stmtQT = $this->db->prepare("SELECT COUNT(*) FROM QUY_TAC_XET_TUYEN WHERE trangThaiApDung = 'Đang áp dụng'");
        $stmtQT->execute();
        if ((int)$stmtQT->fetchColumn() !== 1) {
            $thieu[] = "Cần có đúng một quy tắc xét tuyển ở trạng thái 'Đang áp dụng'.";
        }

        return [
            'hopLe' => empty($thieu),
            'duLieuThieu' => $thieu,
            'soHoSoDuDieuKien' => $soHoSo
        ];
    }

    /**
     * Bước 3–8 & Alt 6.1: Tạo kết quả xét tuyển dự kiến theo thứ tự ưu tiên & chỉ tiêu
     */
    public function taoKetQuaXetTuyen(string $maKyThi): array {
        $kiemTra = $this->yeuCauKiemTraDuLieu($maKyThi);
        if (!$kiemTra['hopLe']) {
            throw new RuntimeException("Không đủ điều kiện tạo kết quả xét tuyển: " . implode(' ', $kiemTra['duLieuThieu']));
        }

        // Kiểm tra nếu kỳ thi đã phê duyệt chính thức thì khóa không cho ghi đè
        $stmtCheckApproved = $this->db->prepare("
            SELECT COUNT(*) FROM KET_QUA_XET_TUYEN kq
            JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
            WHERE hs.maKyThi = ? AND kq.trangThai = 'Đã phê duyệt'
        ");
        $stmtCheckApproved->execute([$maKyThi]);
        if ((int)$stmtCheckApproved->fetchColumn() > 0) {
            throw new RuntimeException("Kết quả tuyển sinh kỳ này đã được phê duyệt chính thức, không thể tạo lại.");
        }

        try {
            $this->db->beginTransaction();

            // Lấy quy tắc xét tuyển đang áp dụng
            $quyTac = $this->db->query("SELECT * FROM QUY_TAC_XET_TUYEN WHERE trangThaiApDung = 'Đang áp dụng' ORDER BY maQuyTac LIMIT 1")->fetch();
            $maQuyTac = $quyTac['maQuyTac'];

            // Lấy chỉ tiêu đã phê duyệt theo (maTruongTHPT, maHeXetTuyen)
            $stmtChiTieu = $this->db->prepare("
                SELECT ct.maTruongTHPT, ct.maHeXetTuyen,
                       SUM(ct.soLuongChiTieu) AS soLuongChiTieu
                FROM CHI_TIEU_TUYEN_SINH ct
                JOIN KE_HOACH_TUYEN_SINH kh ON ct.maKeHoach = kh.maKeHoach
                JOIN KY_THI kt ON YEAR(kt.ngayBatDau) = kh.namTuyenSinh
                WHERE kt.maKyThi = ? AND kh.trangThai = 'Đã ban hành'
                  AND ct.trangThaiPheDuyet = 'Đã phê duyệt'
                GROUP BY ct.maTruongTHPT, ct.maHeXetTuyen
            ");
            $stmtChiTieu->execute([$maKyThi]);
            $chiTieuConLai = [];
            foreach ($stmtChiTieu->fetchAll() as $row) {
                $key = $row['maTruongTHPT'] . '|' . $row['maHeXetTuyen'];
                $chiTieuConLai[$key] = (int)$row['soLuongChiTieu'];
            }

            // Điểm chuẩn được lưu riêng theo kỳ thi, trường và hệ xét tuyển.
            $stmtDiemChuan = $this->db->prepare("
                SELECT maTruongTHPT, maHeXetTuyen, diemChuan
                FROM DIEM_CHUAN_TUYEN_SINH
                WHERE maKyThi = ?
            ");
            $stmtDiemChuan->execute([$maKyThi]);
            $diemChuanTheoTruongHe = [];
            foreach ($stmtDiemChuan->fetchAll() as $row) {
                $key = $row['maTruongTHPT'] . '|' . $row['maHeXetTuyen'];
                $diemChuanTheoTruongHe[$key] = (float)$row['diemChuan'];
            }

            // Lấy danh sách hồ sơ đủ điều kiện; điểm xét tuyển sẽ lấy theo hệ của từng nguyện vọng.
            $stmtTS = $this->db->prepare("
                SELECT hs.maHoSo, ts.maThiSinh, ts.hoTen, pb.soBaoDanh
                FROM HO_SO_DU_THI hs
                JOIN THI_SINH ts ON hs.maThiSinh = ts.maThiSinh
                JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
                WHERE hs.maKyThi = ? AND hs.trangThai = 'Đã duyệt'
                ORDER BY pb.soBaoDanh ASC
            ");
            $stmtTS->execute([$maKyThi]);
            $dsThiSinh = $stmtTS->fetchAll();

            // Lấy tất cả nguyện vọng đã xác nhận của kỳ thi
            $stmtNV = $this->db->prepare("
                SELECT nv.*, fn_TinhTongDiemXetTuyen(hs.maHoSo, nv.maHeXetTuyen) AS tongDiemXetTuyen
                FROM NGUYEN_VONG nv
                JOIN HO_SO_DU_THI hs ON nv.maHoSo = hs.maHoSo
                WHERE hs.maKyThi = ? AND nv.trangThai = 'Đã xác nhận'
                ORDER BY nv.maHoSo ASC, nv.thuTuUuTien ASC
            ");
            $stmtNV->execute([$maKyThi]);
            $nvByHoSo = [];
            foreach ($stmtNV->fetchAll() as $nv) {
                $nvByHoSo[$nv['maHoSo']][] = $nv;
            }

            // Xóa bản dự kiến cũ (nếu có) trước khi chạy xét tuyển lại
            $stmtDel = $this->db->prepare("
                DELETE kq FROM KET_QUA_XET_TUYEN kq
                JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
                WHERE hs.maKyThi = ? AND kq.trangThai = 'Dự kiến'
            ");
            $stmtDel->execute([$maKyThi]);

            // Chạy thuật toán xét tuyển theo từng vòng nguyện vọng (NV1 -> NV2 -> NV3)
            // Đảm bảo công bằng điểm chuẩn: xếp hạng ứng viên ở từng vòng nguyện vọng
            $daTrungTuyen = [];
            $ketQuaLuu = [];

            for ($vong = 1; $vong <= 3; $vong++) {
                // Gom ứng viên chưa đỗ có đăng ký nguyện vọng ở vòng $vong
                $ungVienVong = [];
                foreach ($dsThiSinh as $ts) {
                    $maHoSo = $ts['maHoSo'];
                    if (isset($daTrungTuyen[$maHoSo])) continue;

                    foreach ($nvByHoSo[$maHoSo] ?? [] as $nv) {
                        if ((int)$nv['thuTuUuTien'] === $vong) {
                            $diemXet = (float)$nv['tongDiemXetTuyen'];
                            $keyDiemChuan = $nv['maTruongTHPT'] . '|' . $nv['maHeXetTuyen'];

                            if (!array_key_exists($keyDiemChuan, $diemChuanTheoTruongHe)) {
                                throw new RuntimeException(
                                    "Chưa có điểm chuẩn cho trường/hệ xét tuyển trong kỳ {$maKyThi}."
                                );
                            }

                            if ($diemXet < $diemChuanTheoTruongHe[$keyDiemChuan]) {
                                continue;
                            }

                            $ungVienVong[] = [
                                'ts' => $ts,
                                'nv' => $nv,
                                'diemXet' => $diemXet
                            ];
                            break;
                        }
                    }
                }

                // Sắp xếp giảm dần theo điểm xét tuyển
                usort($ungVienVong, static function (array $a, array $b): int {
                    $byScore = $b['diemXet'] <=> $a['diemXet'];
                    return $byScore !== 0
                        ? $byScore
                        : strcmp((string)$a['ts']['soBaoDanh'], (string)$b['ts']['soBaoDanh']);
                });

                foreach ($ungVienVong as $item) {
                    $maHoSo = $item['ts']['maHoSo'];
                    $keyTruongHe = $item['nv']['maTruongTHPT'] . '|' . $item['nv']['maHeXetTuyen'];
                    if (($chiTieuConLai[$keyTruongHe] ?? 0) > 0) {
                        $chiTieuConLai[$keyTruongHe]--;
                        $daTrungTuyen[$maHoSo] = true;
                        $ketQuaLuu[$maHoSo] = [
                            'maTruongTrungTuyen' => $item['nv']['maTruongTHPT'],
                            'tongDiemXetTuyen'   => $item['diemXet'],
                            'nguyenVongTrungTuyen' => $vong,
                            'ketQua'             => 'Trúng tuyển'
                        ];
                    }
                }
            }

            // Các thí sinh không trúng tuyển nguyện vọng nào -> ghi nhận 'Không trúng tuyển' (Alt 6.1)
            $stmtInsert = $this->db->prepare("
                INSERT INTO KET_QUA_XET_TUYEN
                (maKetQua, maHoSo, maTruongTrungTuyen, maQuyTac, tongDiemXetTuyen, nguyenVongTrungTuyen, ketQua, trangThai)
                VALUES (?, ?, ?, ?, ?, ?, ?, 'Dự kiến')
            ");

            foreach ($dsThiSinh as $ts) {
                $maHoSo = $ts['maHoSo'];
                $maKetQua = generateShortId('KQ');
                if (isset($ketQuaLuu[$maHoSo])) {
                    $kq = $ketQuaLuu[$maHoSo];
                    $stmtInsert->execute([
                        $maKetQua, $maHoSo, $kq['maTruongTrungTuyen'], $maQuyTac,
                        $kq['tongDiemXetTuyen'], $kq['nguyenVongTrungTuyen'], 'Trúng tuyển'
                    ]);
                } else {
                    $nguyenVongDau = $nvByHoSo[$maHoSo][0] ?? null;
                    $stmtInsert->execute([
                        $maKetQua, $maHoSo, null, $maQuyTac,
                        (float)($nguyenVongDau['tongDiemXetTuyen'] ?? 0), null, 'Không trúng tuyển'
                    ]);
                }
            }

            $this->db->commit();
            return $this->layDanhSachKetQuaXetTuyen($maKyThi);
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) $this->db->rollBack();
            throw new RuntimeException("Không thể tạo kết quả xét tuyển, vui lòng thử lại. Chi tiết: " . $e->getMessage());
        }
    }

    /**
     * Lấy danh sách kết quả xét tuyển (Dự kiến hoặc Đã phê duyệt)
     */
    public function layDanhSachKetQuaXetTuyen(string $maKyThi): array {
        $stmt = $this->db->prepare("
            SELECT kq.*, pb.soBaoDanh, ts.hoTen, thpt.tenTruong AS tenTruongTrungTuyen
            FROM KET_QUA_XET_TUYEN kq
            JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
            JOIN THI_SINH ts ON hs.maThiSinh = ts.maThiSinh
            JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
            LEFT JOIN TRUONG_THPT thpt ON kq.maTruongTrungTuyen = thpt.maTruongTHPT
            WHERE hs.maKyThi = ?
            ORDER BY kq.ketQua DESC, kq.tongDiemXetTuyen DESC, pb.soBaoDanh ASC
        ");
        $stmt->execute([$maKyThi]);
        return $stmt->fetchAll();
    }

    /**
     * Bước 10: Tổng hợp số liệu trước khi phê duyệt
     */
    public function layThongTinTongHop(string $maKyThi): array {
        $ds = $this->layDanhSachKetQuaXetTuyen($maKyThi);
        $tongXetTuyen = count($ds);
        $soTrungTuyen = 0;
        $soKhongTrungTuyen = 0;

        foreach ($ds as $row) {
            if ($row['ketQua'] === 'Trúng tuyển') $soTrungTuyen++;
            else $soKhongTrungTuyen++;
        }

        $stmtTheoTruong = $this->db->prepare("
            SELECT thpt.maTruongTHPT, thpt.tenTruong,
                   COALESCE(ct.tongChiTieu, 0) AS tongChiTieu,
                   COALESCE(kq.soTrungTuyen, 0) AS soTrungTuyen
            FROM TRUONG_THPT thpt
            LEFT JOIN (
                SELECT ct.maTruongTHPT, SUM(ct.soLuongChiTieu) AS tongChiTieu
                FROM CHI_TIEU_TUYEN_SINH ct
                JOIN KE_HOACH_TUYEN_SINH kh ON kh.maKeHoach = ct.maKeHoach
                JOIN KY_THI kt ON YEAR(kt.ngayBatDau) = kh.namTuyenSinh
                WHERE kt.maKyThi = ? AND kh.trangThai = 'Đã ban hành'
                  AND ct.trangThaiPheDuyet = 'Đã phê duyệt'
                GROUP BY ct.maTruongTHPT
            ) ct ON ct.maTruongTHPT = thpt.maTruongTHPT
            LEFT JOIN (
                SELECT kq.maTruongTrungTuyen, COUNT(*) AS soTrungTuyen
                FROM KET_QUA_XET_TUYEN kq
                JOIN HO_SO_DU_THI hs ON hs.maHoSo = kq.maHoSo
                WHERE hs.maKyThi = ? AND kq.ketQua = 'Trúng tuyển'
                  AND kq.trangThai IN ('Dự kiến', 'Đã phê duyệt')
                GROUP BY kq.maTruongTrungTuyen
            ) kq ON kq.maTruongTrungTuyen = thpt.maTruongTHPT
            ORDER BY thpt.maTruongTHPT
        ");
        $stmtTheoTruong->execute([$maKyThi, $maKyThi]);

        return [
            'tongXetTuyen'      => $tongXetTuyen,
            'soTrungTuyen'      => $soTrungTuyen,
            'soKhongTrungTuyen' => $soKhongTrungTuyen,
            'theoTruong'        => $stmtTheoTruong->fetchAll()
        ];
    }

    /**
     * Bước 11–15: Xác nhận phê duyệt chính thức (gọi sp_PheDuyetKetQuaTuyenSinh + khởi tạo DANH_SACH_TRUNG_TUYEN)
     */
    public function xacNhanPheDuyet(string $maKyThi, string $nguoiPheDuyet): int {
        try {
            // Gọi Stored Procedure 3.9
            $stmt = $this->db->prepare("CALL sp_PheDuyetKetQuaTuyenSinh(:maKyThi, :nguoiPheDuyet, @soLuong)");
            $stmt->execute([
                ':maKyThi' => $maKyThi,
                ':nguoiPheDuyet' => $nguoiPheDuyet
            ]);
            $stmt->closeCursor();

            $soLuong = (int)$this->db->query("SELECT @soLuong")->fetchColumn();

            return $soLuong;
        } catch (Throwable $e) {
            throw new RuntimeException("Phê duyệt kết quả tuyển sinh thất bại: " . $e->getMessage());
        }
    }
}

/**
 * ============================================================================
 * CONTROL 2: DK_TiepNhanDS (Use Case: Tiếp nhận danh sách trúng tuyển)
 * Actor chính: Cán bộ Trường THPT
 * ============================================================================
 */
class DK_TiepNhanDS {
    private PDO $db;

    public function __construct(PDO $db) {
        $this->db = $db;
    }

    /**
     * Bước 3–5 & Alt 3.1: Lấy danh sách từ các bảng nghiệp vụ chung
     */
    public function yeuCauLayDanhSachTrungTuyen(string $maTruongTHPT, string $maKyThi): array {
        $stmtDS = $this->db->prepare("
            SELECT dstt.*, nd.hoTen AS tenNguoiTiepNhan
            FROM DANH_SACH_TRUNG_TUYEN dstt
            LEFT JOIN NGUOI_DUNG nd ON dstt.nguoiTiepNhan = nd.maNguoiDung
            WHERE dstt.maTruongTHPT = ? AND dstt.maKyThi = ?
        ");
        $stmtDS->execute([$maTruongTHPT, $maKyThi]);
        $thongTinDS = $stmtDS->fetch();

        $stmtTS = $this->db->prepare("
            SELECT ts.maThiSinh, pb.soBaoDanh, ts.hoTen, hs.maKyThi,
                   thpt.maTruongTHPT, thpt.tenTruong AS tenTruongTHPT,
                   kq.tongDiemXetTuyen, kq.nguyenVongTrungTuyen,
                   kq.ketQua, kq.trangThai, kq.maKetQua
            FROM KET_QUA_XET_TUYEN kq
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = kq.maHoSo
            JOIN THI_SINH ts ON ts.maThiSinh = hs.maThiSinh
            JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
            JOIN TRUONG_THPT thpt ON thpt.maTruongTHPT = kq.maTruongTrungTuyen
            WHERE kq.maTruongTrungTuyen = ? AND hs.maKyThi = ?
              AND kq.ketQua = 'Trúng tuyển' AND kq.trangThai = 'Đã phê duyệt'
            ORDER BY kq.tongDiemXetTuyen DESC, pb.soBaoDanh ASC
        ");
        $stmtTS->execute([$maTruongTHPT, $maKyThi]);
        $danhSachThiSinh = $stmtTS->fetchAll();

        return [
            'thongTinDanhSach' => $thongTinDS ?: null,
            'danhSachThiSinh'  => $danhSachThiSinh,
            'soLuong'          => count($danhSachThiSinh)
        ];
    }

    /**
     * Bước 6–8: Xác nhận tiếp nhận danh sách & khởi tạo hồ sơ chờ nhập học
     */
    public function xacNhanTiepNhan(string $maTruongTHPT, string $maKyThi, string $nguoiTiepNhan): bool {
        try {
            $this->db->beginTransaction();

            $stmt = $this->db->prepare("
                SELECT maDanhSach, trangThaiTiepNhan
                FROM DANH_SACH_TRUNG_TUYEN
                WHERE maTruongTHPT = ? AND maKyThi = ? FOR UPDATE
            ");
            $stmt->execute([$maTruongTHPT, $maKyThi]);
            $ds = $stmt->fetch();

            if (!$ds) {
                throw new RuntimeException("Sở GD&ĐT chưa phê duyệt danh sách trúng tuyển cho trường này.");
            }
            if ($ds['trangThaiTiepNhan'] === 'Đã tiếp nhận') {
                throw new RuntimeException("Danh sách trúng tuyển đã được tiếp nhận trước đó.");
            }

            $stmtUpd = $this->db->prepare("
                UPDATE DANH_SACH_TRUNG_TUYEN
                SET trangThaiTiepNhan = 'Đã tiếp nhận',
                    nguoiTiepNhan = ?,
                    thoiGianTiepNhan = NOW()
                WHERE maDanhSach = ?
            ");
            $stmtUpd->execute([$nguoiTiepNhan, $ds['maDanhSach']]);

            // Bước 8: Ghi nhận các thí sinh trong danh sách để phục vụ Xác nhận nhập học
            $stmtKQ = $this->db->prepare("
                SELECT kq.maKetQua
                FROM KET_QUA_XET_TUYEN kq
                JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
                WHERE kq.maTruongTrungTuyen = ? AND hs.maKyThi = ?
                  AND kq.ketQua = 'Trúng tuyển' AND kq.trangThai = 'Đã phê duyệt'
            ");
            $stmtKQ->execute([$maTruongTHPT, $maKyThi]);

            $stmtInsHSNH = $this->db->prepare("
                INSERT IGNORE INTO HO_SO_NHAP_HOC (maHoSoNhapHoc, maKetQua, tinhTrangHoSo, ghiChu)
                VALUES (?, ?, 'Chưa nộp', 'Khởi tạo tự động khi trường tiếp nhận danh sách')
            ");
            foreach ($stmtKQ->fetchAll() as $row) {
                $stmtInsHSNH->execute([generateShortId('NH'), $row['maKetQua']]);
            }

            $stmtLog = $this->db->prepare("
                INSERT INTO NHAT_KY_HE_THONG (maNguoiDung, thaoTac, noiDung, doiTuongTacDong, maBanGhi)
                VALUES (?, 'TIEP_NHAN_DSTT', ?, 'DANH_SACH_TRUNG_TUYEN', ?)
            ");
            $stmtLog->execute([
                $nguoiTiepNhan,
                "Trường {$maTruongTHPT} xác nhận tiếp nhận danh sách trúng tuyển kỳ {$maKyThi}",
                $ds['maDanhSach']
            ]);

            $this->db->commit();
            return true;
        } catch (Throwable $e) {
            if ($this->db->inTransaction()) $this->db->rollBack();
            throw new RuntimeException("Tiếp nhận danh sách trúng tuyển thất bại: " . $e->getMessage());
        }
    }

    /**
     * Bước 9–12: Tạo tệp danh sách trúng tuyển CSV (mở chuẩn trên Excel) và lưu vào TEP_DANH_SACH
     */
    public function taoTepDanhSach(string $maTruongTHPT, string $maKyThi): void {
        $data = $this->yeuCauLayDanhSachTrungTuyen($maTruongTHPT, $maKyThi);
        if (empty($data['danhSachThiSinh']) || !$data['thongTinDanhSach']) {
            throw new RuntimeException("Tạo tệp danh sách trúng tuyển thất bại: Không có dữ liệu.");
        }

        $tenTep = "DanhSachTrungTuyen_{$maTruongTHPT}_{$maKyThi}_" . date('Ymd_His') . '_' . strtoupper(bin2hex(random_bytes(2))) . ".csv";
        $maTep = generateShortId('TP');

        $out = fopen('php://temp', 'w+');
        fwrite($out, "\xEF\xBB\xBF"); // UTF-8 BOM cho Excel
        fputcsv($out, ['STT', 'Số báo danh', 'Họ và tên', 'Trường THPT trúng tuyển', 'Nguyện vọng', 'Tổng điểm xét tuyển', 'Trạng thái tiếp nhận']);

        $trangThaiTN = $data['thongTinDanhSach']['trangThaiTiepNhan'];
        foreach ($data['danhSachThiSinh'] as $idx => $ts) {
            fputcsv($out, [
                $idx + 1,
                $ts['soBaoDanh'],
                $ts['hoTen'],
                $ts['tenTruongTHPT'],
                'NV' . $ts['nguyenVongTrungTuyen'],
                number_format((float)$ts['tongDiemXetTuyen'], 2),
                $trangThaiTN
            ]);
        }
        rewind($out);
        $csv = stream_get_contents($out);
        fclose($out);
        $duongDan = saveModule5Export($tenTep, $csv);
        try {
            $stmt = $this->db->prepare("INSERT INTO TEP_DANH_SACH (maTep, maDanhSach, tenTep, dinhDangTep, duongDanTep) VALUES (?, ?, ?, 'CSV', ?)");
            $stmt->execute([$maTep, $data['thongTinDanhSach']['maDanhSach'], $tenTep, $duongDan]);
        } catch (Throwable $e) {
            @unlink(dirname(__DIR__, 2) . '/' . $duongDan);
            throw $e;
        }
        header('Content-Type: text/csv; charset=UTF-8');
        header('Content-Disposition: attachment; filename="' . $tenTep . '"');
        echo $csv;
        exit;
    }
}

/**
 * ============================================================================
 * CONTROL 3: DK_XacNhanNhapHoc (Use Case: Xác nhận nhập học cho thí sinh)
 * Actor chính: Cán bộ Trường THPT
 * ============================================================================
 */
class DK_XacNhanNhapHoc {
    private PDO $db;

    public function __construct(PDO $db) {
        $this->db = $db;
    }

    /**
     * Bước 2: Lấy danh sách thí sinh trúng tuyển chính thức của Trường THPT kèm trạng thái nhập học
     */
    public function yeuCauDanhSachTrungTuyen(string $maTruongTHPT, string $maKyThi, string $tuKhoa = ''): array {
        $sql = "
            SELECT kq.maKetQua, kq.tongDiemXetTuyen, kq.nguyenVongTrungTuyen,
                   ts.maThiSinh, ts.hoTen, ts.cccdMaDinhDanh, ts.ngaySinh, ts.gioiTinh,
                   pb.soBaoDanh,
                   hsnh.maHoSoNhapHoc, COALESCE(hsnh.tinhTrangHoSo, 'Chưa nộp') AS tinhTrangHoSo,
                   hsnh.ngayNop, hsnh.ghiChu AS ghiChuHoSo,
                   xnnh.maXacNhan, COALESCE(xnnh.trangThaiNhapHoc, 'Chưa xác nhận nhập học') AS trangThaiNhapHoc,
                   xnnh.thoiGianXacNhan, nd.hoTen AS tenCanBoXacNhan
            FROM KET_QUA_XET_TUYEN kq
            JOIN HO_SO_DU_THI hs ON kq.maHoSo = hs.maHoSo
            JOIN THI_SINH ts ON hs.maThiSinh = ts.maThiSinh
            JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
            LEFT JOIN HO_SO_NHAP_HOC hsnh ON hsnh.maKetQua = kq.maKetQua
            LEFT JOIN XAC_NHAN_NHAP_HOC xnnh ON xnnh.maHoSoNhapHoc = hsnh.maHoSoNhapHoc
            LEFT JOIN NGUOI_DUNG nd ON xnnh.maCanBo = nd.maNguoiDung
            WHERE kq.maTruongTrungTuyen = ?
              AND hs.maKyThi = ?
              AND kq.ketQua = 'Trúng tuyển'
              AND kq.trangThai = 'Đã phê duyệt'
        ";
        $params = [$maTruongTHPT, $maKyThi];

        if ($tuKhoa !== '') {
            $sql .= " AND (pb.soBaoDanh LIKE ? OR ts.hoTen LIKE ? OR ts.cccdMaDinhDanh LIKE ?)";
            $like = "%{$tuKhoa}%";
            $params[] = $like;
            $params[] = $like;
            $params[] = $like;
        }

        $sql .= " ORDER BY pb.soBaoDanh ASC";
        $stmt = $this->db->prepare($sql);
        $stmt->execute($params);
        return $stmt->fetchAll();
    }

    /**
     * Bước 6: Cập nhật tình trạng hồ sơ giấy thí sinh nộp tại Trường THPT ('Hợp lệ' / 'Thiếu giấy tờ')
     */
    public function capNhatHoSoNhapHoc(string $maKetQua, string $maTruongTHPT, string $maKyThi, string $tinhTrangHoSo, string $ghiChu = ''): string {
        if (!in_array($tinhTrangHoSo, ['Thiếu hồ sơ', 'Hợp lệ'], true)) {
            throw new RuntimeException('Tình trạng hồ sơ nhập học không hợp lệ.');
        }
        $maHSNH = $this->layHoSoNhapHocDuDieuKien($maKetQua, $maTruongTHPT, $maKyThi);
        $stmt = $this->db->prepare("UPDATE HO_SO_NHAP_HOC SET tinhTrangHoSo=?, ngayNop=CURRENT_DATE, ghiChu=? WHERE maHoSoNhapHoc=?");
        $stmt->execute([$tinhTrangHoSo, $ghiChu, $maHSNH]);
        return $maHSNH;
    }

    private function layHoSoNhapHocDuDieuKien(string $maKetQua, string $maTruongTHPT, string $maKyThi): string {
        $stmt = $this->db->prepare("
            SELECT hsnh.maHoSoNhapHoc
            FROM HO_SO_NHAP_HOC hsnh
            JOIN KET_QUA_XET_TUYEN kq ON kq.maKetQua=hsnh.maKetQua
            JOIN HO_SO_DU_THI hs ON hs.maHoSo=kq.maHoSo
            JOIN DANH_SACH_TRUNG_TUYEN ds ON ds.maTruongTHPT=kq.maTruongTrungTuyen AND ds.maKyThi=hs.maKyThi
            WHERE kq.maKetQua=? AND kq.maTruongTrungTuyen=? AND hs.maKyThi=?
              AND kq.ketQua='Trúng tuyển' AND kq.trangThai='Đã phê duyệt'
              AND ds.trangThaiTiepNhan='Đã tiếp nhận'
            LIMIT 1
        ");
        $stmt->execute([$maKetQua, $maTruongTHPT, $maKyThi]);
        $maHSNH = $stmt->fetchColumn();
        if (!$maHSNH) throw new RuntimeException('Thí sinh không thuộc danh sách đã tiếp nhận của trường hoặc chưa đủ điều kiện nhập học.');
        return (string)$maHSNH;
    }

    /**
     * Bước 8–12: Gọi Stored Procedure 3.10 sp_XacNhanNhapHoc
     */
    public function xacNhanNhapHoc(string $maKetQua, string $maTruongTHPT, string $maKyThi, string $maCanBo, string $ghiChu = ''): string {
        $maHSNH = $this->layHoSoNhapHocDuDieuKien($maKetQua, $maTruongTHPT, $maKyThi);

        try {
            $stmt = $this->db->prepare("CALL sp_XacNhanNhapHoc(:maHSNH, :maCanBo, :ghiChu, @maXacNhan)");
            $stmt->execute([
                ':maHSNH'  => $maHSNH,
                ':maCanBo' => $maCanBo,
                ':ghiChu' => $ghiChu
            ]);
            $stmt->closeCursor();

            $maXacNhan = (string)$this->db->query("SELECT @maXacNhan")->fetchColumn();
            return $maXacNhan;
        } catch (Throwable $e) {
            throw new RuntimeException("Không thể xác nhận nhập học cho thí sinh: " . $e->getMessage());
        }
    }
}

/**
 * ============================================================================
 * CONTROL 4: DK_XuatBaoCaoTK (Use Case: Xuất báo cáo thống kê)
 * Actor chính: Cán bộ Sở GD&ĐT
 * ============================================================================
 */
class DK_XuatBaoCaoTK {
    private PDO $db;

    public function __construct(PDO $db) {
        $this->db = $db;
    }

    public function layCacLoaiBaoCao(): array {
        return [
            'BC_TRUNG_TUYEN_TRUONG' => '1. Thống kê trúng tuyển và chỉ tiêu theo trường THPT',
            'BC_TY_LE_NHAP_HOC'     => '2. Thống kê tỷ lệ xác nhận nhập học theo trường THPT',
            'BC_NGUYEN_VONG_TRUONG' => '3. Thống kê đăng ký nguyện vọng NV1, NV2, NV3 theo trường',
            'BC_PHO_DIEM_MON_THI'   => '4. Thống kê phổ điểm chi tiết theo Môn thi'
        ];
    }

    /**
     * Bước 6–10: Tổng hợp động dữ liệu thống kê (đúng nguyên tắc thiết kế mục 2.2)
     */
    public function taoBaoCao(string $loaiBaoCao, string $maKyThi, string $maTruongTHPT = ''): array {
        $headers = [];
        $rows = [];

        switch ($loaiBaoCao) {
            case 'BC_TRUNG_TUYEN_TRUONG':
                $headers = ['Mã trường', 'Tên trường THPT', 'Chỉ tiêu phê duyệt', 'Số thí sinh trúng tuyển', 'Tỷ lệ đạt chỉ tiêu (%)'];
                $sql = "SELECT thpt.maTruongTHPT, thpt.tenTruong AS tenTruongTHPT,
                                (SELECT COALESCE(SUM(ct.soLuongChiTieu),0) FROM CHI_TIEU_TUYEN_SINH ct JOIN KE_HOACH_TUYEN_SINH kh ON kh.maKeHoach=ct.maKeHoach JOIN KY_THI kt ON YEAR(kt.ngayBatDau)=kh.namTuyenSinh WHERE ct.maTruongTHPT=thpt.maTruongTHPT AND kt.maKyThi=? AND kh.trangThai='Đã ban hành' AND ct.trangThaiPheDuyet='Đã phê duyệt') AS chiTieu,
                               (SELECT COUNT(*) FROM KET_QUA_XET_TUYEN kq JOIN HO_SO_DU_THI hs ON hs.maHoSo=kq.maHoSo WHERE kq.maTruongTrungTuyen=thpt.maTruongTHPT AND hs.maKyThi=? AND kq.ketQua='Trúng tuyển' AND kq.trangThai='Đã phê duyệt') AS soThiSinhTrungTuyen
                        FROM TRUONG_THPT thpt WHERE 1=1";
                $params = [$maKyThi, $maKyThi];
                if ($maTruongTHPT !== '') { $sql .= ' AND thpt.maTruongTHPT=?'; $params[] = $maTruongTHPT; }
                $sql .= ' ORDER BY thpt.maTruongTHPT';
                $stmt = $this->db->prepare($sql);
                $stmt->execute($params);

                foreach ($stmt->fetchAll() as $r) {
                    $ct = (int)$r['chiTieu'];
                    $tt = (int)$r['soThiSinhTrungTuyen'];
                    $tyLe = $ct > 0 ? round(($tt / $ct) * 100, 2) : 0;
                    $rows[] = [$r['maTruongTHPT'], $r['tenTruongTHPT'], $ct, $tt, $tyLe . '%'];
                }
                break;

            case 'BC_TY_LE_NHAP_HOC':
                $headers = ['Mã trường', 'Tên trường THPT', 'Trạng thái tiếp nhận DS', 'Số trúng tuyển chính thức', 'Đã xác nhận nhập học', 'Tỷ lệ nhập học (%)'];
                $sql = "SELECT thpt.maTruongTHPT, thpt.tenTruong,
                               COALESCE(dstt.trangThaiTiepNhan,'Chưa tiếp nhận') AS trangThaiTiepNhan,
                               COALESCE(adm.soTrungTuyen,0) AS soTrungTuyen,
                               COALESCE(adm.daNhapHoc,0) AS daNhapHoc
                        FROM TRUONG_THPT thpt
                        LEFT JOIN DANH_SACH_TRUNG_TUYEN dstt ON dstt.maTruongTHPT=thpt.maTruongTHPT AND dstt.maKyThi=?
                        LEFT JOIN (
                            SELECT kq.maTruongTrungTuyen AS maTruongTHPT, COUNT(DISTINCT kq.maKetQua) AS soTrungTuyen,
                                   COUNT(DISTINCT CASE WHEN xn.maXacNhan IS NOT NULL THEN kq.maKetQua END) AS daNhapHoc
                            FROM KET_QUA_XET_TUYEN kq
                            JOIN HO_SO_DU_THI hs ON hs.maHoSo=kq.maHoSo
                            LEFT JOIN HO_SO_NHAP_HOC hsnh ON hsnh.maKetQua=kq.maKetQua
                            LEFT JOIN XAC_NHAN_NHAP_HOC xn ON xn.maHoSoNhapHoc=hsnh.maHoSoNhapHoc
                            WHERE hs.maKyThi=? AND kq.ketQua='Trúng tuyển' AND kq.trangThai='Đã phê duyệt'
                            GROUP BY kq.maTruongTrungTuyen
                        ) adm ON adm.maTruongTHPT=thpt.maTruongTHPT
                        WHERE 1=1";
                $params = [$maKyThi, $maKyThi];
                if ($maTruongTHPT !== '') {
                    $sql .= " AND thpt.maTruongTHPT = ?";
                    $params[] = $maTruongTHPT;
                }
                $stmt = $this->db->prepare($sql);
                $stmt->execute($params);

                foreach ($stmt->fetchAll() as $r) {
                    $tt = (int)$r['soTrungTuyen'];
                    $daNH = (int)$r['daNhapHoc'];
                    $tyLe = $tt > 0 ? round(($daNH / $tt) * 100, 2) : 0;
                    $rows[] = [$r['maTruongTHPT'], $r['tenTruong'], $r['trangThaiTiepNhan'], $tt, $daNH, number_format($tyLe, 2) . '%'];
                }
                break;

            case 'BC_NGUYEN_VONG_TRUONG':
                $headers = ['Mã trường', 'Tên trường THPT', 'Đăng ký NV1', 'Đăng ký NV2', 'Đăng ký NV3', 'Tổng lượt nguyện vọng'];
                $sql = "SELECT thpt.maTruongTHPT, thpt.tenTruong,
                               COALESCE(nv.nv1,0) AS nv1, COALESCE(nv.nv2,0) AS nv2, COALESCE(nv.nv3,0) AS nv3
                        FROM TRUONG_THPT thpt
                        LEFT JOIN (
                            SELECT n.maTruongTHPT,
                                   SUM(CASE WHEN n.thuTuUuTien=1 THEN 1 ELSE 0 END) AS nv1,
                                   SUM(CASE WHEN n.thuTuUuTien=2 THEN 1 ELSE 0 END) AS nv2,
                                   SUM(CASE WHEN n.thuTuUuTien=3 THEN 1 ELSE 0 END) AS nv3
                            FROM NGUYEN_VONG n JOIN HO_SO_DU_THI hs ON hs.maHoSo=n.maHoSo
                            WHERE hs.maKyThi=? AND n.trangThai='Đã xác nhận'
                            GROUP BY n.maTruongTHPT
                        ) nv ON nv.maTruongTHPT=thpt.maTruongTHPT
                        WHERE 1=1";
                $params = [$maKyThi];
                if ($maTruongTHPT !== '') {
                    $sql .= " AND thpt.maTruongTHPT = ?";
                    $params[] = $maTruongTHPT;
                }
                $stmt = $this->db->prepare($sql);
                $stmt->execute($params);

                foreach ($stmt->fetchAll() as $r) {
                    $tong = (int)$r['nv1'] + (int)$r['nv2'] + (int)$r['nv3'];
                    $rows[] = [$r['maTruongTHPT'], $r['tenTruong'], (int)$r['nv1'], (int)$r['nv2'], (int)$r['nv3'], $tong];
                }
                break;

            case 'BC_PHO_DIEM_MON_THI':
                $headers = ['Mã môn', 'Tên môn thi', 'Số bài đã chấm', 'Điểm trung bình', 'Điểm cao nhất', 'Điểm thấp nhất', 'Số bài >= 5.0', 'Số bài >= 8.0'];
                $subjectColumn = 'maMon';
                $scoreId = 'maDiemThi';
                $scoreValue = 'diem';
                $appealLink = 'maDiemThi';
                $appealValue = 'diemPhucKhao';
                $subjectName = 'm.tenMon';
                $subjectJoin = 'JOIN MON_THI m ON m.maMon=bt.maMon';
                $stmt = $this->db->prepare("
                    SELECT bt.`{$subjectColumn}` AS maMon, {$subjectName} AS tenMon,
                           COUNT(DISTINCT dt.`{$scoreId}`) AS soBai,
                           ROUND(AVG(COALESCE(dpk.`{$appealValue}`, dt.`{$scoreValue}`)), 2) AS diemTB,
                           MAX(COALESCE(dpk.`{$appealValue}`, dt.`{$scoreValue}`)) AS diemMax,
                           MIN(COALESCE(dpk.`{$appealValue}`, dt.`{$scoreValue}`)) AS diemMin,
                           SUM(CASE WHEN COALESCE(dpk.`{$appealValue}`, dt.`{$scoreValue}`) >= 5.0 THEN 1 ELSE 0 END) AS tren5,
                           SUM(CASE WHEN COALESCE(dpk.`{$appealValue}`, dt.`{$scoreValue}`) >= 8.0 THEN 1 ELSE 0 END) AS tren8
                    FROM BAI_THI bt
                    JOIN PHAN_BO_THI_SINH pb ON bt.maPhanBo = pb.maPhanBo
                    JOIN HO_SO_DU_THI hs ON pb.maHoSo = hs.maHoSo
                    JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
                    {$subjectJoin}
                    LEFT JOIN DIEM_PHUC_KHAO dpk ON dpk.`{$appealLink}` = dt.`{$scoreId}` AND dpk.trangThai = 'Đã cập nhật'
                    WHERE hs.maKyThi = ? AND dt.trangThai = 'Đã chốt'
                    GROUP BY bt.`{$subjectColumn}`, tenMon
                    ORDER BY maMon
                ");
                $stmt->execute([$maKyThi]);

                foreach ($stmt->fetchAll() as $r) {
                    $rows[] = [
                        $r['maMon'], $r['tenMon'], (int)$r['soBai'],
                        number_format((float)$r['diemTB'], 2),
                        number_format((float)$r['diemMax'], 2),
                        number_format((float)$r['diemMin'], 2),
                        (int)$r['tren5'], (int)$r['tren8']
                    ];
                }
                break;

            default:
                throw new RuntimeException("Loại báo cáo thống kê không hợp lệ.");
        }

        return [
            'loaiBaoCao' => $loaiBaoCao,
            'tieuDe'     => $this->layCacLoaiBaoCao()[$loaiBaoCao] ?? $loaiBaoCao,
            'headers'    => $headers,
            'rows'       => $rows
        ];
    }

    /**
     * Bước 11–12: Xuất tệp báo cáo CSV tải xuống & ghi nhận vào BAO_CAO_THONG_KE
     */
    public function taiBaoCaoCSV(string $loaiBaoCao, string $maKyThi, string $maTruongTHPT, string $maNguoiTao): void {
        $baoCao = $this->taoBaoCao($loaiBaoCao, $maKyThi, $maTruongTHPT);
        if (empty($baoCao['rows'])) {
            throw new RuntimeException("Không tìm thấy dữ liệu phù hợp để tải báo cáo.");
        }

        $tenTep = "BaoCao_{$loaiBaoCao}_{$maKyThi}_" . date('Ymd_His') . '_' . strtoupper(bin2hex(random_bytes(2))) . ".csv";
        $maBaoCao = generateShortId('BC');
        $tieuChiJson = json_encode([
            'loaiBaoCao' => $loaiBaoCao,
            'maKyThi' => $maKyThi,
            'maTruongTHPT' => $maTruongTHPT ?: 'ALL'
        ], JSON_UNESCAPED_UNICODE);
        $out = fopen('php://temp', 'w+');
        fwrite($out, "\xEF\xBB\xBF");
        fputcsv($out, [$baoCao['tieuDe']]);
        fputcsv($out, ['Kỳ thi:', $maKyThi, 'Thời gian xuất:', date('d/m/Y H:i:s')]);
        fputcsv($out, []);
        fputcsv($out, $baoCao['headers']);
        foreach ($baoCao['rows'] as $row) {
            fputcsv($out, $row);
        }
        rewind($out);
        $csv = stream_get_contents($out);
        fclose($out);
        $duongDan = saveModule5Export($tenTep, $csv);
        try {
            $stmt = $this->db->prepare("INSERT INTO BAO_CAO_THONG_KE (maBaoCao, loaiBaoCao, tieuChiLoc, maNguoiTao, tenTep, duongDanTep) VALUES (?, ?, ?, ?, ?, ?)");
            $stmt->execute([$maBaoCao, $loaiBaoCao, $tieuChiJson, $maNguoiTao, $tenTep, $duongDan]);
        } catch (Throwable $e) {
            @unlink(dirname(__DIR__, 2) . '/' . $duongDan);
            throw $e;
        }
        header('Content-Type: text/csv; charset=UTF-8');
        header('Content-Disposition: attachment; filename="' . $tenTep . '"');
        echo $csv;
        exit;
    }
}
