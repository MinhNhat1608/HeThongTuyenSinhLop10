<?php
// modules/module1/views.php
// Tầng Boundary - 4 Use Case của Module 1:
// GD_PhanBoChiTieu, GD_LapHoSoDuThi, GD_DangKyNguyenVong, GD_CapNhatNguyenVong

$currentPage = 'module1';
$pageTitle = 'Hồ sơ & Nguyện vọng';

require_once __DIR__ . '/backend.php';

$dbError = null;
try {
    $pdo = getModule1PDO();
    $ctrlPhanBo = new CTRL_PhanBoChiTieu($pdo);
    $ctrlLapHoSo = new CTRL_LapHoSoDuThi($pdo);
    $ctrlDangKy = new CTRL_DangKyNguyenVong($pdo);
    $ctrlCapNhat = new CTRL_CapNhatNguyenVong($pdo);
} catch (Throwable $e) {
    $dbError = 'Lỗi kết nối cơ sở dữ liệu: ' . databaseConnectionHint($e);
}

$currentUserId = $_SESSION['maNguoiDung'] ?? '';
$currentUserName = $_SESSION['hoTen'] ?? '';
$currentRole = $_SESSION['vaiTro'] ?? '';

$uc = $_REQUEST['uc'] ?? ($currentRole === 'VT_TS' ? 'dang-ky-nv' : ($currentRole === 'VT_THCS' ? 'lap-ho-so' : 'phan-bo'));
$validUcs = ['phan-bo', 'lap-ho-so', 'dang-ky-nv', 'cap-nhat-nv'];
$module1PermissionByUc = [
    'phan-bo' => 'Q_PB_CT',
    'lap-ho-so' => 'Q_LAP_HS',
    'dang-ky-nv' => 'Q_DK_NV',
    'cap-nhat-nv' => 'Q_CN_NV',
];
if (!in_array($uc, $validUcs, true)) {
    header('Location: ' . $baseUrl . 'modules/module1/index.php');
    exit;
}

$module1Permissions = [];
if (!$dbError) {
    try {
        $permissionStmt = $pdo->prepare('SELECT maQuyen FROM VAI_TRO_QUYEN WHERE maVaiTro = ?');
        $permissionStmt->execute([$currentRole]);
        $module1Permissions = $permissionStmt->fetchAll(PDO::FETCH_COLUMN);
    } catch (Throwable $e) {
        $dbError = 'Không thể đọc quyền Module 1 từ bảng VAI_TRO_QUYEN. Hãy kiểm tra schema chung của hệ thống.';
    }
}
$hasModule1Permission = static fn(string $permission): bool => in_array($permission, $module1Permissions, true);

if (!$dbError && !$hasModule1Permission($module1PermissionByUc[$uc])) {
    http_response_code(403);
    $deniedUcTitle = [
        'phan-bo' => 'Phân bổ chỉ tiêu tuyển sinh',
        'lap-ho-so' => 'Lập hồ sơ dự thi',
        'dang-ky-nv' => 'Đăng ký nguyện vọng',
        'cap-nhat-nv' => 'Cập nhật nguyện vọng',
    ][$uc];
    $pageTitle = $deniedUcTitle;
    require __DIR__ . '/../../includes/header.php';
    ?>
    <div class="panel access-denied-panel" role="alert">
        <div class="access-denied-icon" aria-hidden="true">🔒</div>
        <h2>Bạn không có quyền truy cập</h2>
        <p>Tài khoản hiện tại chưa được cấp quyền <strong><?= htmlspecialchars($deniedUcTitle) ?></strong>. Vui lòng liên hệ quản trị viên để được cấp quyền phù hợp.</p>
        <a href="<?= htmlspecialchars($baseUrl) ?>modules/module1/index.php" class="access-denied-link">&larr; Quay lại danh sách chức năng</a>
    </div>
    <?php
    require __DIR__ . '/../../includes/footer.php';
    exit;
}

// Xử lý tải file mẫu Excel (.xlsx) và tải danh sách tài khoản (.csv) trước khi xuất HTML
if (!$dbError && $uc === 'lap-ho-so') {
    $downloadAction = $_GET['download'] ?? '';
    if ($downloadAction === 'mau-excel') {
        $uuTien = (new M1_DoiTuongUuTien($pdo))->layDoiTuongUuTien();
        $xlsxBinary = M1_ExcelHelper::taoFileMauXlsx($uuTien);
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment; filename="Mau_Ho_So_Du_Thi.xlsx"');
        header('Content-Length: ' . strlen($xlsxBinary));
        echo $xlsxBinary;
        exit;
    }
    if ($downloadAction === 'tai-khoan-csv' && !empty($_SESSION['m1_created_accounts'])) {
        $rows = $_SESSION['m1_created_accounts'];
        header('Content-Type: text/csv; charset=UTF-8');
        header('Content-Disposition: attachment; filename="Tai_Khoan_Thi_Sinh_' . date('Ymd_His') . '.csv"');
        $out = fopen('php://output', 'w');
        fwrite($out, "\xEF\xBB\xBF");
        fputcsv($out, ['STT', 'MaHoSo', 'MaThiSinh', 'CCCD_MaDinhDanh', 'HoTen', 'TenDangNhap', 'MatKhauTam']);
        foreach ($rows as $idx => $r) {
            fputcsv($out, [
                $idx + 1,
                $r['maHoSo'],
                $r['maThiSinh'],
                $r['cccdMaDinhDanh'],
                $r['hoTen'],
                $r['tenDangNhap'],
                $r['matKhauTam'],
            ]);
        }
        fclose($out);
        exit;
    }
}

$flashSuccess = null;
$flashError = null;
$flashWarning = null;

$module1PermissionByAction = [
    'kiem_tra_chi_tieu' => 'Q_PB_CT',
    'phe_duyet_chi_tieu' => 'Q_PB_CT',
    'huy_phan_bo' => 'Q_PB_CT',
    'tai_len_excel' => 'Q_LAP_HS',
    'tao_ho_so' => 'Q_LAP_HS',
    'dong_bang_tai_khoan' => 'Q_LAP_HS',
    'huy_lap_ho_so' => 'Q_LAP_HS',
    'xac_nhan_du_thi' => 'Q_DK_NV',
    'kiem_tra_luu_nv' => 'Q_DK_NV',
    'xac_nhan_chinh_thuc_nv' => 'Q_DK_NV',
    'chua_xac_nhan_nv' => 'Q_DK_NV',
    'luu_thay_doi_nv' => 'Q_CN_NV',
    'xac_nhan_cap_nhat_nv' => 'Q_CN_NV',
    'huy_bo_cap_nhat' => 'Q_CN_NV',
];

// Trạng thái riêng cho từng Use Case
$pbValidation = null;
$pbSubmittedInput = [];
$hsPreview = $_SESSION['m1_excel_preview'] ?? null;
$hsCreatedAccounts = $_SESSION['m1_created_accounts'] ?? [];
$hsCreatedResult = !empty($hsCreatedAccounts)
    ? ['soLuong' => count($hsCreatedAccounts), 'created' => $hsCreatedAccounts]
    : null;
$nvPreviewDraft = null;
$nvValidationError = null;
$nvUnconfirmedNotice = null;
$cnDraft = null;
$cnShowPreview = false;

// Xác định trường THCS mặc định cho cán bộ THCS (nếu đã gán trong NGUOI_DUNG_TRUONG_THCS)
$assignedTHCS = '';
if (!$dbError && $currentRole === 'VT_THCS' && m1TableExists($pdo, 'NGUOI_DUNG_TRUONG_THCS')) {
    $stmtThcs = $pdo->prepare("SELECT maTruongTHCS FROM NGUOI_DUNG_TRUONG_THCS WHERE maNguoiDung = ? LIMIT 1");
    $stmtThcs->execute([$currentUserId]);
    $assignedTHCS = (string)($stmtThcs->fetchColumn() ?: '');
}

$selectedKeHoach = $_REQUEST['maKeHoach'] ?? '';
$selectedKyThi = $_REQUEST['maKyThi'] ?? ($activeExamId ?? '');
$selectedTHCS = array_key_exists('maTruongTHCS', $_REQUEST)
    ? trim((string)$_REQUEST['maTruongTHCS'])
    : $assignedTHCS;

if (!$dbError && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';
    try {
        if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
            throw new RuntimeException('Phiên thao tác không hợp lệ. Vui lòng tải lại trang và thử lại.');
        }

        $requiredPermission = $module1PermissionByAction[$_POST['action'] ?? ''] ?? null;
        if ($requiredPermission !== null && !$hasModule1Permission($requiredPermission)) {
            throw new RuntimeException('Bạn không có quyền thực hiện thao tác này. Vui lòng liên hệ quản trị viên để được cấp quyền.');
        }

        // --------------------------------------------------------------------
        // POST: 1. PHÂN BỔ CHỈ TIÊU TUYỂN SINH (CTRL_PhanBoChiTieu)
        // --------------------------------------------------------------------
        if ($uc === 'phan-bo') {
            $selectedKeHoach = $_POST['maKeHoach'] ?? $selectedKeHoach;
            $pbSubmittedInput = $_POST['chiTieu'] ?? [];

            if ($action === 'huy_phan_bo') {
                $pbSubmittedInput = [];
                $pbValidation = null;
                $flashWarning = 'Đã hủy thao tác phân bổ chỉ tiêu chưa lưu.';
            } elseif ($action === 'kiem_tra_chi_tieu') {
                $pbValidation = $ctrlPhanBo->kiemTraDanhSachNhap($selectedKeHoach, $pbSubmittedInput);
                if ($pbValidation['hopLe']) {
                    $flashSuccess = 'Dữ liệu chỉ tiêu hợp lệ. Bạn có thể nhấn "Phê duyệt chỉ tiêu tuyển sinh" để lưu và khóa dữ liệu.';
                } else {
                    $messages = [];
                    if ($pbValidation['hasFormatError']) {
                        $messages[] = 'Phát hiện ô chỉ tiêu nhập sai định dạng hoặc bỏ trống (được đánh dấu đỏ).';
                    }
                    if ($pbValidation['hasCapacityWarning']) {
                        $messages[] = 'Phát hiện trường có tổng chỉ tiêu vượt quá khả năng tiếp nhận tối đa. Vui lòng điều chỉnh lại.';
                    }
                    $flashError = implode(' ', $messages);
                }
            } elseif ($action === 'phe_duyet_chi_tieu') {
                $result = $ctrlPhanBo->pheDuyetChiTieu($selectedKeHoach, $pbSubmittedInput, $currentUserId);
                if (!$result['ok']) {
                    $pbValidation = $result['check'];
                    $messages = [];
                    if ($pbValidation['hasFormatError']) {
                        $messages[] = 'Chỉ tiêu nhập bị sai định dạng hoặc bỏ trống. Vui lòng sửa các ô đánh dấu đỏ.';
                    }
                    if ($pbValidation['hasCapacityWarning']) {
                        $messages[] = 'Cảnh báo mức trần tiếp nhận: Tổng chỉ tiêu vượt quá sức chứa tối đa của trường THPT. Vui lòng điều chỉnh lại.';
                    }
                    $flashError = implode(' ', $messages);
                } else {
                    $pbSubmittedInput = [];
                    $flashSuccess = "Phê duyệt chỉ tiêu tuyển sinh năm {$result['namTuyenSinh']} thành công ({$result['soTruongDuyet']} trường). Dữ liệu chỉ tiêu đã được khóa và ghi nhật ký hệ thống.";
                }
            }
        }

        // --------------------------------------------------------------------
        // POST: 2. LẬP HỒ SƠ DỰ THI (CTRL_LapHoSoDuThi)
        // --------------------------------------------------------------------
        elseif ($uc === 'lap-ho-so') {
            $selectedKyThi = $_POST['maKyThi'] ?? $selectedKyThi;
            $selectedTHCS = trim((string)($_POST['maTruongTHCS'] ?? $selectedTHCS));

            if ($action === 'huy_lap_ho_so') {
                unset($_SESSION['m1_excel_preview']);
                $hsPreview = null;
                $flashWarning = 'Đã hủy bỏ thao tác lập hồ sơ từ tệp Excel.';
            } elseif ($action === 'tai_len_excel') {
                if ($selectedTHCS === '') {
                    throw new RuntimeException('Vui lòng chọn Trường THCS trước khi tải lên danh sách hồ sơ.');
                }
                $cong = $ctrlLapHoSo->layThongTinCongHoSo($selectedKyThi);
                if (!$cong['congMo']) {
                    throw new RuntimeException('Cổng tiếp nhận hồ sơ dự thi trực tuyến của Sở GD&ĐT hiện đang đóng.');
                }
                $hsPreview = $ctrlLapHoSo->taiFileExcel($_FILES['fileExcel'] ?? []);
                $_SESSION['m1_excel_preview'] = $hsPreview;
                if ($hsPreview['hopLe']) {
                    $flashSuccess = "Đã đọc tệp Excel hợp lệ ({$hsPreview['validCount']} thí sinh). Vui lòng kiểm tra danh sách bên dưới và nhấn \"Tạo hồ sơ\".";
                } else {
                    $flashError = "Phát hiện {$hsPreview['errorCount']} dòng dữ liệu không hợp lệ (được đánh dấu đỏ). Vui lòng chỉnh sửa tệp Excel và tải lên lại.";
                }
            } elseif ($action === 'tao_ho_so') {
                if (empty($hsPreview) || empty($hsPreview['rows'])) {
                    throw new RuntimeException('Chưa có danh sách hồ sơ hợp lệ để tạo. Vui lòng tải lên tệp Excel trước.');
                }
                if (empty($hsPreview['hopLe'])) {
                    throw new RuntimeException('Danh sách vẫn còn dòng dữ liệu không hợp lệ. Vui lòng tải lên tệp Excel mới.');
                }
                $hsCreatedResult = $ctrlLapHoSo->taoHoSoDuThi(
                    $hsPreview['rows'],
                    $selectedTHCS,
                    $selectedKyThi,
                    $currentUserId
                );
                $_SESSION['m1_created_accounts'] = $hsCreatedResult['created'];
                unset($_SESSION['m1_excel_preview']);
                $hsPreview = null;
                $flashSuccess = "Lập hồ sơ dự thi thành công! Tổng số lượng hồ sơ đã tiếp nhận và cấp tài khoản: {$hsCreatedResult['soLuong']} thí sinh.";
            } elseif ($action === 'dong_bang_tai_khoan') {
                unset($_SESSION['m1_created_accounts']);
                $hsCreatedResult = null;
            }
        }

        // --------------------------------------------------------------------
        // POST: 3. ĐĂNG KÝ NGUYỆN VỌNG (CTRL_DangKyNguyenVong)
        // --------------------------------------------------------------------
        elseif ($uc === 'dang-ky-nv') {
            if ($action === 'xac_nhan_du_thi') {
                $ctrlDangKy->xacNhanThamGiaDuThi($currentUserId);
                $flashSuccess = 'Đã xác nhận tham gia dự thi và kích hoạt hồ sơ dự thi. Bạn có thể đăng ký nguyện vọng ngay bây giờ.';
            } elseif ($action === 'kiem_tra_luu_nv' || $action === 'xac_nhan_chinh_thuc_nv' || $action === 'chua_xac_nhan_nv') {
                $info = $ctrlDangKy->yeuCauDangKyNguyenVong($currentUserId);
                if (!$info['thiSinh'] || !$info['hoSo']) {
                    throw new RuntimeException('Thí sinh chưa có hồ sơ dự thi hoặc chưa xác nhận tham gia dự thi.');
                }
                if (!$info['cong']['congMo']) {
                    throw new RuntimeException($info['cong']['lyDoDong'] ?: 'Cổng đăng ký nguyện vọng hiện đang đóng.');
                }
                if ($info['daXacNhan']) {
                    throw new RuntimeException('Thí sinh đã xác nhận chính thức nguyện vọng. Vui lòng dùng chức năng Cập nhật nguyện vọng.');
                }

                $postedNV = $_POST['nv'] ?? [];
                $nvPreviewDraft = $postedNV;

                if ($action === 'kiem_tra_luu_nv') {
                    $check = $ctrlDangKy->kiemTraNguyenVong($info['thiSinh']['maThiSinh'], $postedNV);
                    if (!$check['hopLe']) {
                        $nvValidationError = $check['thongBao'];
                        $flashError = $check['thongBao'];
                    } else {
                        $ctrlDangKy->giuTrangThaiChuaXacNhan($info['hoSo']['maHoSo'], $check['danhSachHopLe']);
                        $nvPreviewDraft = $check['danhSachHopLe'];
                    }
                } elseif ($action === 'chua_xac_nhan_nv') {
                    $check = $ctrlDangKy->kiemTraNguyenVong($info['thiSinh']['maThiSinh'], $postedNV);
                    if ($check['hopLe']) {
                        $ctrlDangKy->giuTrangThaiChuaXacNhan($info['hoSo']['maHoSo'], $check['danhSachHopLe']);
                        $nvPreviewDraft = $check['danhSachHopLe'];
                    }
                    $nvUnconfirmedNotice = 'Thông tin nguyện vọng đang được giữ ở trạng thái Chưa xác nhận. Bạn có thể điều chỉnh lại hoặc nhấn "Xác nhận chính thức" để hoàn tất.';
                    $flashWarning = $nvUnconfirmedNotice;
                } elseif ($action === 'xac_nhan_chinh_thuc_nv') {
                    $thoiGianXN = $ctrlDangKy->luuDanhSachNguyenVongChinhThuc(
                        $info['thiSinh']['maThiSinh'],
                        $info['hoSo']['maHoSo'],
                        $postedNV,
                        $currentUserId
                    );
                    $nvPreviewDraft = null;
                    $flashSuccess = "Đăng ký nguyện vọng thành công! Thời gian xác nhận: " . date('d/m/Y H:i:s', strtotime($thoiGianXN)) . '.';
                }
            }
        }

        // --------------------------------------------------------------------
        // POST: 4. CẬP NHẬT NGUYỆN VỌNG (CTRL_CapNhatNguyenVong)
        // --------------------------------------------------------------------
        elseif ($uc === 'cap-nhat-nv') {
            $info = $ctrlCapNhat->layDanhSachNguyenVong($currentUserId);
            if (!$info['thiSinh'] || !$info['hoSo'] || !$info['daDangKyChinhThuc']) {
                throw new RuntimeException('Thí sinh chưa có nguyện vọng đã xác nhận chính thức để cập nhật.');
            }
            $maThiSinh = $info['thiSinh']['maThiSinh'];
            $maHoSo = $info['hoSo']['maHoSo'];
            $maKyThi = $info['cong']['kyThi']['maKyThi'] ?? null;

            if ($action === 'huy_bo_cap_nhat') {
                $ctrlCapNhat->huyBoChinhSua($maThiSinh);
                $cnDraft = null;
                $cnShowPreview = false;
                $flashWarning = 'Đã hủy bỏ các chỉnh sửa và khôi phục dữ liệu nguyện vọng đã lưu.';
            } elseif ($action === 'luu_thay_doi_nv') {
                if (!$ctrlCapNhat->kiemTraThoiHanCong($maKyThi)) {
                    $ctrlCapNhat->huyBoChinhSua($maThiSinh);
                    throw new RuntimeException('Đã hết thời hạn khóa cổng đăng ký. Hệ thống tự động hủy các thay đổi chưa được xác nhận.');
                }
                $postedNV = $_POST['nv'] ?? [];
                $check = $ctrlCapNhat->kiemTraNguyenVong($maThiSinh, $postedNV);
                if (!$check['hopLe']) {
                    $cnDraft = $postedNV;
                    $flashError = $check['thongBao'];
                } else {
                    $_SESSION['m1_cap_nhat_draft_' . $maThiSinh] = $check['danhSachHopLe'];
                    $cnDraft = $check['danhSachHopLe'];
                    $cnShowPreview = true;
                }
            } elseif ($action === 'xac_nhan_cap_nhat_nv') {
                $postedNV = $_POST['nv'] ?? ($_SESSION['m1_cap_nhat_draft_' . $maThiSinh] ?? []);
                $thoiGianCN = $ctrlCapNhat->capNhatNguyenVongChinhThuc(
                    $maThiSinh,
                    $maHoSo,
                    $postedNV,
                    $currentUserId,
                    $maKyThi
                );
                $cnDraft = null;
                $cnShowPreview = false;
                $flashSuccess = 'Cập nhật nguyện vọng thành công! Mốc thời gian cập nhật mới: ' . date('d/m/Y H:i:s', strtotime($thoiGianCN)) . '.';
            }
        }
    } catch (Throwable $e) {
        $flashError = $e->getMessage();
        if ($uc === 'cap-nhat-nv' && isset($maThiSinh) && !$ctrlCapNhat->kiemTraThoiHanCong($maKyThi ?? null)) {
            $cnDraft = null;
            $cnShowPreview = false;
        }
    }
}

require __DIR__ . '/../../includes/header.php';
?>
<style>
    .m1-school-pagebar{display:flex;align-items:end;justify-content:space-between;gap:16px;flex-wrap:wrap;margin:0 0 14px;padding:14px 16px;background:#f8fafc;border:1px solid #e2e8f0;border-radius:12px}
    .m1-school-search{display:grid;gap:6px;min-width:min(100%,320px);font-size:13px;font-weight:600;color:#334155}
    .m1-school-search input{width:100%;min-height:40px;padding:8px 12px;border:1px solid #cbd5e1;border-radius:8px;background:#fff;color:#0f172a;font:inherit;font-weight:400}
    .m1-school-search input:focus{outline:3px solid rgba(37,99,235,.14);border-color:#2563eb}
    .m1-school-page-controls{display:flex;align-items:center;gap:8px}
    .m1-school-page-count{font-size:13px;color:#64748b;margin-right:6px}
    .m1-school-page-number{min-width:92px;text-align:center;font-size:13px;font-weight:600;color:#1e3a5f}
    .m1-school-page-controls button{min-width:38px;min-height:38px;padding:4px 10px}
    .m1-school-page-controls button:disabled{opacity:.45;cursor:not-allowed}
    @media(max-width:640px){.m1-school-pagebar{align-items:stretch}.m1-school-search{min-width:100%}.m1-school-page-controls{justify-content:space-between}.m1-school-page-count{margin-right:auto}}
</style>
<?php

$ucMeta = [
    'phan-bo' => [
        'title' => 'Phân bổ chỉ tiêu tuyển sinh',
    ],
    'lap-ho-so' => [
        'title' => 'Lập hồ sơ dự thi',
    ],
    'dang-ky-nv' => [
        'title' => 'Đăng ký nguyện vọng',
    ],
    'cap-nhat-nv' => [
        'title' => 'Cập nhật nguyện vọng',
    ],
];
?>



<a href="<?= htmlspecialchars($baseUrl) ?>modules/module1/index.php" class="m1-back"><span class="back-chevron" aria-hidden="true"></span>Quay lại Hồ sơ &amp; Nguyện vọng</a>

<div class="m1-head">
    <div>
        <h1><?= htmlspecialchars($ucMeta[$uc]['title']) ?></h1>
    </div>
    <div class="m1-role-pill">
        <span>Vai trò: <strong><?= htmlspecialchars($_SESSION['user']['role'] ?? $currentRole) ?></strong></span>
    </div>
</div>

<?php if ($dbError): ?>
    <div class="m1-alert m1-alert-error"><?= htmlspecialchars($dbError) ?></div>
<?php else: ?>
    <?php if ($flashSuccess): ?>
        <div class="m1-alert m1-alert-success">&#10004; <?= htmlspecialchars($flashSuccess) ?></div>
    <?php endif; ?>
    <?php if ($flashError): ?>
        <div class="m1-alert m1-alert-error">&#10006; <?= htmlspecialchars($flashError) ?></div>
    <?php endif; ?>
    <?php if ($flashWarning): ?>
        <div class="m1-alert m1-alert-warn">&#9888; <?= htmlspecialchars($flashWarning) ?></div>
    <?php endif; ?>

    <!-- ======================================================================
         1. PHÂN BỔ CHỈ TIÊU TUYỂN SINH (GD_PhanBoChiTieu)
         ====================================================================== -->
    <?php if ($uc === 'phan-bo'):
        $pbData = $ctrlPhanBo->layThongTinPhanBoChiTieu($selectedKeHoach);
        $dsKeHoach = $pbData['dsKeHoach'];
        $keHoach = $pbData['keHoach'];
        $dsTruong = $pbData['dsTruong'];
        $chiTieuMap = $pbData['chiTieuMap'];
        $activeKeHoachId = $keHoach['maKeHoach'] ?? '';

        $tatCaDaDuyet = !empty($dsTruong);
        foreach ($dsTruong as $tr) {
            $st = $chiTieuMap[$tr['maTruongTHPT']]['trangThaiPheDuyet'] ?? 'Dự kiến';
            if ($st !== 'Đã phê duyệt') {
                $tatCaDaDuyet = false;
                break;
            }
        }
        $nhatKyPB = $pdo->query(
            "SELECT nk.thoiGian, nk.thaoTac, nk.noiDung, nd.hoTen
             FROM NHAT_KY_HE_THONG nk
             LEFT JOIN NGUOI_DUNG nd ON nd.maNguoiDung = nk.maNguoiDung
             WHERE nk.thaoTac = 'PHE_DUYET_CHI_TIEU'
             ORDER BY nk.thoiGian DESC LIMIT 5"
        )->fetchAll();
    ?>
        <div class="m1-panel">
            <div class="m1-panel-head">
                <h3>Bảng phân bổ chỉ tiêu theo Trường THPT</h3>
                <?php if ($keHoach): ?>
                    <span class="m1-badge <?= $tatCaDaDuyet ? 'bg-green' : 'bg-blue' ?>">
                        <?= $tatCaDaDuyet ? 'Đã phê duyệt & Khóa dữ liệu' : 'Đang lập chỉ tiêu (' . htmlspecialchars($keHoach['trangThai']) . ')' ?>
                    </span>
                <?php endif; ?>
            </div>

            <?php if (!$keHoach || empty($dsTruong)): ?>
                <div class="m1-alert m1-alert-warn">
                    Chưa khởi tạo đầy đủ Kế hoạch tuyển sinh hoặc Danh sách Trường THPT trong cơ sở dữ liệu.
                </div>
            <?php else: ?>
                <form method="GET" class="m1-filter-row">
                    <input type="hidden" name="uc" value="phan-bo">
                    <div class="m1-field">
                        <label>Kế hoạch tuyển sinh</label>
                        <select name="maKeHoach" class="m1-select" onchange="this.form.submit()">
                            <?php foreach ($dsKeHoach as $kh): ?>
                                <option value="<?= htmlspecialchars($kh['maKeHoach']) ?>" <?= $kh['maKeHoach'] === $activeKeHoachId ? 'selected' : '' ?>>
                                    Năm <?= (int)$kh['namTuyenSinh'] ?> (<?= htmlspecialchars($kh['maKeHoach']) ?> — <?= htmlspecialchars($kh['trangThai']) ?>)
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                </form>

                <form method="POST" id="formPhanBo">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="phan-bo">
                    <input type="hidden" name="maKeHoach" value="<?= htmlspecialchars($activeKeHoachId) ?>">

                    <div class="m1-school-pagebar" id="pb-school-pagebar">
                        <label class="m1-school-search">
                            <span>Tìm trường</span>
                            <input type="search" id="pb-school-search" placeholder="Nhập tên trường hoặc phường..." autocomplete="off">
                        </label>
                        <div class="m1-school-page-controls" aria-label="Phân trang danh sách trường">
                            <span id="pb-school-count" class="m1-school-page-count"></span>
                            <button type="button" class="m1-btn m1-btn-secondary" id="pb-school-prev" aria-label="Trang trước">‹</button>
                            <span id="pb-school-page" class="m1-school-page-number"></span>
                            <button type="button" class="m1-btn m1-btn-secondary" id="pb-school-next" aria-label="Trang sau">›</button>
                        </div>
                    </div>

                    <div class="m1-table-wrap">
                        <table class="m1-table">
                            <thead>
                                <tr>
                                    <th>Mã trường</th>
                                    <th>Tên trường THPT</th>
                                    <th>Khả năng tiếp nhận</th>
                                    <th>Lớp thường</th>
                                    <th>Chuyên</th>
                                    <th>Tích hợp</th>
                                    <th>Tổng nhập</th>
                                    <th>Trạng thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($dsTruong as $tr):
                                    $maTr = $tr['maTruongTHPT'];
                                    $saved = $chiTieuMap[$maTr] ?? null;
                                    $isLocked = $saved && ($saved['trangThaiPheDuyet'] === 'Đã phê duyệt');
                                    $rowRes = $pbValidation['rowResults'][$maTr] ?? null;

                                    $valThuong = $isLocked
                                        ? (string)$saved['chiTieuLopThuong']
                                        : (string)($pbSubmittedInput[$maTr]['chiTieuLopThuong'] ?? ($saved['chiTieuLopThuong'] ?? '0'));
                                    $valChuyen = $isLocked
                                        ? (string)$saved['chiTieuChuyen']
                                        : (string)($pbSubmittedInput[$maTr]['chiTieuChuyen'] ?? ($saved['chiTieuChuyen'] ?? '0'));
                                    $valTichHop = $isLocked
                                        ? (string)$saved['chiTieuTichHop']
                                        : (string)($pbSubmittedInput[$maTr]['chiTieuTichHop'] ?? ($saved['chiTieuTichHop'] ?? '0'));

                                    $badFields = $rowRes['invalidFields'] ?? [];
                                    $vuotTran = !empty($rowRes['vuotTran']);
                                    $rowClass = !empty($badFields) ? 'row-invalid' : ($vuotTran ? 'row-warn' : '');
                                    $tongHienTai = (is_numeric($valThuong) ? (int)$valThuong : 0)
                                        + (is_numeric($valChuyen) ? (int)$valChuyen : 0)
                                        + (is_numeric($valTichHop) ? (int)$valTichHop : 0);
                                ?>
                                    <tr class="<?= $rowClass ?>" data-max="<?= (int)$tr['khaNangTiepNhan'] ?>">
                                        <td><strong><?= htmlspecialchars($maTr) ?></strong></td>
                                        <td>
                                            <strong><?= htmlspecialchars($tr['tenTruong']) ?></strong><br>
                                            <small style="color:#64748b;"><?= htmlspecialchars($tr['diaChi']) ?></small>
                                            <?php if (!empty($rowRes['errors'])): ?>
                                                <div class="m1-row-err"><?= htmlspecialchars(implode(' ', $rowRes['errors'])) ?></div>
                                            <?php endif; ?>
                                            <?php if ($vuotTran): ?>
                                                <div class="m1-row-warn">&#9888; <?= htmlspecialchars($rowRes['canhBao']) ?></div>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <strong><?= (int)$tr['khaNangTiepNhan'] ?></strong> học sinh
                                        </td>
                                        <td>
                                            <input type="text" inputmode="numeric"
                                                   name="chiTieu[<?= htmlspecialchars($maTr) ?>][chiTieuLopThuong]"
                                                   value="<?= htmlspecialchars($valThuong) ?>"
                                                   class="m1-num-input pb-calc <?= in_array('chiTieuLopThuong', $badFields, true) ? 'm1-input-err' : ($vuotTran ? 'm1-input-warn' : '') ?>"
                                                   <?= $isLocked ? 'disabled' : '' ?>>
                                        </td>
                                        <td>
                                            <input type="text" inputmode="numeric"
                                                   name="chiTieu[<?= htmlspecialchars($maTr) ?>][chiTieuChuyen]"
                                                   value="<?= htmlspecialchars($valChuyen) ?>"
                                                   class="m1-num-input pb-calc <?= in_array('chiTieuChuyen', $badFields, true) ? 'm1-input-err' : ($vuotTran ? 'm1-input-warn' : '') ?>"
                                                   <?= $isLocked ? 'disabled' : '' ?>>
                                        </td>
                                        <td>
                                            <input type="text" inputmode="numeric"
                                                   name="chiTieu[<?= htmlspecialchars($maTr) ?>][chiTieuTichHop]"
                                                   value="<?= htmlspecialchars($valTichHop) ?>"
                                                   class="m1-num-input pb-calc <?= in_array('chiTieuTichHop', $badFields, true) ? 'm1-input-err' : ($vuotTran ? 'm1-input-warn' : '') ?>"
                                                   <?= $isLocked ? 'disabled' : '' ?>>
                                        </td>
                                        <td>
                                            <strong class="pb-row-sum" style="color: <?= $tongHienTai > (int)$tr['khaNangTiepNhan'] ? '#dc2626' : '#123b65' ?>;">
                                                <?= $tongHienTai ?>
                                            </strong>
                                            <span style="color:#64748b;">/ <?= (int)$tr['khaNangTiepNhan'] ?></span>
                                        </td>
                                        <td>
                                            <?php if ($isLocked): ?>
                                                <span class="m1-badge bg-green">&#128274; Đã phê duyệt</span>
                                            <?php else: ?>
                                                <span class="m1-badge bg-amber">Chưa phê duyệt</span>
                                            <?php endif; ?>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>

                    <?php if (!$tatCaDaDuyet): ?>
                        <div style="display:flex; flex-wrap:wrap; gap:10px; margin-top:18px;">
                            <button type="submit" name="action" value="kiem_tra_chi_tieu" class="m1-btn m1-btn-primary">
                                Kiểm tra dữ liệu
                            </button>
                            <button type="submit" name="action" value="phe_duyet_chi_tieu" class="m1-btn m1-btn-success"
                                    onclick="return confirm('Xác nhận phê duyệt chỉ tiêu tuyển sinh? Sau khi phê duyệt, dữ liệu chỉ tiêu sẽ bị khóa.');">
                                Phê duyệt chỉ tiêu tuyển sinh
                            </button>
                            <button type="button" class="m1-btn m1-btn-secondary" onclick="document.getElementById('modalCancelPB').classList.add('open');">
                                Hủy
                            </button>
                        </div>
                    <?php endif; ?>
                </form>

                <!-- Modal xác nhận hủy thao tác (Exception flow 5.1) -->
                <div class="m1-modal-backdrop" id="modalCancelPB">
                    <div class="m1-modal">
                        <h3>Xác nhận hủy thao tác</h3>
                        <p>Bạn có chắc chắn muốn hủy quá trình lập chỉ tiêu? Các số liệu chưa phê duyệt sẽ không được lưu.</p>
                        <form method="POST" style="display:flex; gap:10px; justify-content:flex-end;">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="phan-bo">
                            <input type="hidden" name="maKeHoach" value="<?= htmlspecialchars($activeKeHoachId) ?>">
                            <button type="button" class="m1-btn m1-btn-secondary" onclick="document.getElementById('modalCancelPB').classList.remove('open');">Đóng</button>
                            <button type="submit" name="action" value="huy_phan_bo" class="m1-btn m1-btn-danger">Xác nhận</button>
                        </form>
                    </div>
                </div>

                <script>
                    (function () {
                        const table = document.querySelector('#formPhanBo .m1-table');
                        const pagebar = document.getElementById('pb-school-pagebar');
                        if (!table || !pagebar) return;

                        const rows = Array.from(table.querySelectorAll('tbody tr'));
                        const search = document.getElementById('pb-school-search');
                        const count = document.getElementById('pb-school-count');
                        const pageLabel = document.getElementById('pb-school-page');
                        const previous = document.getElementById('pb-school-prev');
                        const next = document.getElementById('pb-school-next');
                        const pageSize = 20;
                        let filteredRows = rows;
                        let currentPage = 1;

                        function renderPage() {
                            const totalPages = Math.max(1, Math.ceil(filteredRows.length / pageSize));
                            currentPage = Math.min(Math.max(1, currentPage), totalPages);
                            const start = (currentPage - 1) * pageSize;
                            const end = Math.min(start + pageSize, filteredRows.length);
                            const visible = new Set(filteredRows.slice(start, end));

                            rows.forEach(function (row) { row.hidden = !visible.has(row); });
                            count.textContent = filteredRows.length
                                ? `Hiển thị ${start + 1}–${end} / ${filteredRows.length} trường`
                                : 'Không tìm thấy trường phù hợp';
                            pageLabel.textContent = `Trang ${currentPage} / ${totalPages}`;
                            previous.disabled = currentPage <= 1;
                            next.disabled = currentPage >= totalPages;
                        }

                        search.addEventListener('input', function () {
                            const term = search.value.trim().toLocaleLowerCase('vi');
                            filteredRows = rows.filter(function (row) {
                                return row.textContent.toLocaleLowerCase('vi').includes(term);
                            });
                            currentPage = 1;
                            renderPage();
                        });
                        previous.addEventListener('click', function () { currentPage--; renderPage(); });
                        next.addEventListener('click', function () { currentPage++; renderPage(); });

                        const firstIssue = rows.findIndex(function (row) {
                            return row.classList.contains('row-invalid') || row.classList.contains('row-warn');
                        });
                        if (firstIssue >= 0) currentPage = Math.floor(firstIssue / pageSize) + 1;
                        renderPage();
                    })();

                    document.querySelectorAll('.pb-calc').forEach(function (inp) {
                        inp.addEventListener('input', function () {
                            const row = inp.closest('tr');
                            const max = parseInt(row.dataset.max || '0', 10);
                            let sum = 0;
                            row.querySelectorAll('.pb-calc').forEach(function (el) {
                                const v = parseInt((el.value || '').trim(), 10);
                                if (!isNaN(v) && v >= 0) sum += v;
                            });
                            const sumEl = row.querySelector('.pb-row-sum');
                            if (sumEl) {
                                sumEl.textContent = String(sum);
                                sumEl.style.color = sum > max ? '#dc2626' : '#123b65';
                            }
                        });
                    });
                </script>
            <?php endif; ?>
        </div>

        <?php if (!empty($nhatKyPB)): ?>
            <div class="m1-panel">
                <div class="m1-panel-head"><h3>Nhật ký phê duyệt chỉ tiêu gần đây</h3></div>
                <div class="m1-table-wrap">
                    <table class="m1-table">
                        <thead><tr><th>Thời gian</th><th>Cán bộ thực hiện</th><th>Thao tác</th><th>Nội dung</th></tr></thead>
                        <tbody>
                            <?php foreach ($nhatKyPB as $nk): ?>
                                <tr>
                                    <td><?= htmlspecialchars($nk['thoiGian']) ?></td>
                                    <td><?= htmlspecialchars($nk['hoTen'] ?? 'Cán bộ Sở') ?></td>
                                    <td><span class="m1-badge bg-blue"><?= htmlspecialchars($nk['thaoTac']) ?></span></td>
                                    <td><?= htmlspecialchars($nk['noiDung']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        <?php endif; ?>

    <!-- ======================================================================
         2. LẬP HỒ SƠ DỰ THI (GD_LapHoSoDuThi)
         ====================================================================== -->
    <?php elseif ($uc === 'lap-ho-so'):
        $hsData = $ctrlLapHoSo->yeuCauLapHoSoDuThi($selectedTHCS, $selectedKyThi);
        $dsTHCS = $hsData['dsTHCS'];
        $dsKyThi = $hsData['dsKyThi'];
        $cong = $hsData['cong'];
        $selectedTHCS = $hsData['selectedTHCS'];
        $selectedKyThi = $hsData['selectedKyThi'];
        $dsHoSoDaLap = $hsData['dsHoSoDaLap'];
        $soHoSoDaDuyet = count(array_filter($dsHoSoDaLap, static fn(array $hs): bool => ($hs['trangThai'] ?? '') === 'Đã duyệt'));
        $soHoSoChuaDuyet = count($dsHoSoDaLap) - $soHoSoDaDuyet;
    ?>
        <div class="m1-panel">
            <div class="m1-panel-head">
                <h3>Tải file Excel danh sách hồ sơ thí sinh</h3>
                <span class="m1-badge <?= $cong['congMo'] ? 'bg-green' : 'bg-red' ?>">
                    Cổng tiếp nhận: <?= $cong['congMo'] ? 'Đang mở' : 'Đang đóng' ?>
                </span>
            </div>

            <?php if (!$cong['congMo']): ?>
                <div class="m1-alert m1-alert-error">
                    Cổng tiếp nhận hồ sơ dự thi trực tuyến của Sở GD&amp;ĐT hiện đang đóng. Không thể lập hồ sơ mới.
                </div>
            <?php else: ?>
                <form method="GET" class="m1-filter-row">
                    <input type="hidden" name="uc" value="lap-ho-so">
                    <div class="m1-field">
                        <label>Kỳ thi tuyển sinh</label>
                        <select name="maKyThi" class="m1-select" onchange="this.form.submit()">
                            <?php foreach ($dsKyThi as $kt): ?>
                                <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($examLabel($kt, true)) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="m1-field">
                        <label>Trường THCS</label>
                        <select name="maTruongTHCS" class="m1-select" onchange="this.form.submit()">
                            <option value="" <?= $selectedTHCS === '' ? 'selected' : '' ?>>Tất cả trường THCS</option>
                            <?php foreach ($dsTHCS as $th): ?>
                                <option value="<?= htmlspecialchars($th['maTruongTHCS']) ?>" <?= $th['maTruongTHCS'] === $selectedTHCS ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($th['tenTruong']) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div>
                        <a href="?uc=lap-ho-so&download=mau-excel" class="m1-btn m1-btn-secondary">
                            &#11015; Tải mẫu Excel (.xlsx)
                        </a>
                    </div>
                </form>

                <form method="POST" enctype="multipart/form-data" id="formUploadExcel"
                      style="background:#f8fafc; border:1px dashed #94a3b8; border-radius:12px; padding:18px; display:flex; flex-wrap:wrap; gap:14px; align-items:flex-end;">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="lap-ho-so">
                    <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                    <input type="hidden" name="maTruongTHCS" value="<?= htmlspecialchars($selectedTHCS) ?>">
                    <?php if ($selectedTHCS === ''): ?>
                        <div style="flex-basis:100%;color:#92400e;">
                            Chọn một trường THCS ở trên để lập hồ sơ; chế độ xem tất cả chỉ dùng để đối chiếu dữ liệu toàn kỳ.
                        </div>
                    <?php endif; ?>
                    <div class="m1-field" style="flex:1; min-width:260px;">
                        <label for="fileExcel">Chọn tệp Excel (.xlsx, dung lượng tối đa 5 MB)</label>
                        <input type="file" id="fileExcel" name="fileExcel" accept=".xlsx" class="m1-input" style="padding:7px 10px;" required <?= $selectedTHCS === '' ? 'disabled' : '' ?>>
                    </div>
                    <button type="submit" name="action" value="tai_len_excel" class="m1-btn m1-btn-primary" <?= $selectedTHCS === '' ? 'disabled' : '' ?>>
                        &#8679; Tải lên
                    </button>
                    <button type="button" class="m1-btn m1-btn-secondary" onclick="document.getElementById('modalCancelHS').classList.add('open');">
                        Hủy
                    </button>
                </form>

                <script>
                    document.getElementById('formUploadExcel')?.addEventListener('submit', function (e) {
                        const input = document.getElementById('fileExcel');
                        const file = input?.files?.[0];
                        if (!file) return;
                        if (file.size > <?= M1_ExcelHelper::MAX_FILE_BYTES ?>) {
                            e.preventDefault();
                            alert('Tệp tải lên vượt quá dung lượng tối đa cho phép (tối đa 5 MB).');
                        }
                    });
                </script>
            <?php endif; ?>
        </div>

        <?php if ($hsPreview !== null): ?>
            <div class="m1-panel" style="border-color: <?= $hsPreview['hopLe'] ? '#86efac' : '#fca5a5' ?>;">
                <div class="m1-panel-head">
                    <h3>Danh sách hồ sơ từ tệp Excel (<?= (int)$hsPreview['totalCount'] ?> thí sinh)</h3>
                    <div style="display:flex; gap:8px;">
                        <span class="m1-badge bg-green">Hợp lệ: <?= (int)$hsPreview['validCount'] ?></span>
                        <?php if ((int)$hsPreview['errorCount'] > 0): ?>
                            <span class="m1-badge bg-red">Lỗi: <?= (int)$hsPreview['errorCount'] ?></span>
                        <?php endif; ?>
                    </div>
                </div>

                <?php if (!$hsPreview['hopLe']): ?>
                    <div class="m1-alert m1-alert-error">
                        Dữ liệu trong tệp Excel không hợp lệ ở các dòng được đánh dấu đỏ bên dưới. Vui lòng chỉnh sửa tệp Excel và tải lên tệp mới.
                    </div>
                <?php endif; ?>

                <div class="m1-table-wrap">
                    <table class="m1-table">
                        <thead>
                            <tr>
                                <th>Dòng</th>
                                <th>CCCD / Mã định danh</th>
                                <th>Thông tin cá nhân</th>
                                <th>Kết quả học tập THCS</th>
                                <th>Đối tượng ưu tiên</th>
                                <th>Kiểm tra hợp lệ</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($hsPreview['rows'] as $row): ?>
                                <tr class="<?= $row['hopLe'] ? '' : 'row-invalid' ?>">
                                    <td><strong>#<?= (int)$row['excelRow'] ?></strong></td>
                                    <td><strong><?= htmlspecialchars($row['cccdMaDinhDanh'] ?: '—') ?></strong></td>
                                    <td>
                                        <strong><?= htmlspecialchars($row['hoTen'] ?: '—') ?></strong><br>
                                        <small style="color:#475569;">
                                            NS: <?= htmlspecialchars($row['ngaySinh'] ?: '—') ?> |
                                            GT: <?= htmlspecialchars($row['gioiTinh'] ?: '—') ?>
                                            <?= $row['diaChi'] ? ' | ' . htmlspecialchars($row['diaChi']) : '' ?>
                                        </small>
                                    </td>
                                    <td>
                                        Năm học: <?= htmlspecialchars($row['namHoc'] ?: '—') ?><br>
                                        Điểm: <strong><?= htmlspecialchars((string)$row['diemHocTap']) ?></strong> |
                                        Xếp loại: <?= htmlspecialchars($row['xepLoai'] ?: '—') ?>
                                    </td>
                                    <td>
                                        <strong><?= htmlspecialchars($row['maDoiTuong']) ?></strong><br>
                                        <small style="color:#475569;"><?= htmlspecialchars($row['tenDoiTuong']) ?> (+<?= number_format((float)$row['mucUuTien'], 2) ?>)</small>
                                    </td>
                                    <td>
                                        <?php if ($row['hopLe']): ?>
                                            <span class="m1-badge bg-green">Hợp lệ</span>
                                        <?php else: ?>
                                            <span class="m1-badge bg-red">Không hợp lệ</span>
                                            <div class="m1-row-err"><?= htmlspecialchars(implode(' ', $row['errors'])) ?></div>
                                        <?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>

                <div style="display:flex; flex-wrap:wrap; gap:10px; margin-top:16px;">
                    <?php if ($hsPreview['hopLe'] && $cong['congMo']): ?>
                        <form method="POST" style="display:inline;">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="lap-ho-so">
                            <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                            <input type="hidden" name="maTruongTHCS" value="<?= htmlspecialchars($selectedTHCS) ?>">
                            <button type="submit" name="action" value="tao_ho_so" class="m1-btn m1-btn-success"
                                    onclick="return confirm('Xác nhận tạo <?= (int)$hsPreview['validCount'] ?> hồ sơ dự thi và cấp tài khoản cho thí sinh?');">
                                &#10004; Tạo hồ sơ
                            </button>
                        </form>
                    <?php endif; ?>
                    <button type="button" class="m1-btn m1-btn-secondary" onclick="document.getElementById('modalCancelHS').classList.add('open');">
                        Hủy
                    </button>
                </div>
            </div>
        <?php endif; ?>

        <?php if ($hsCreatedResult !== null): ?>
            <div class="m1-panel" style="border-color:#86efac;">
                <div class="m1-panel-head">
                    <h3>Tài khoản thí sinh vừa được khởi tạo (<?= (int)$hsCreatedResult['soLuong'] ?> tài khoản)</h3>
                    <div style="display:flex; gap:8px; flex-wrap:wrap;">
                        <a href="?uc=lap-ho-so&download=tai-khoan-csv" class="m1-btn m1-btn-primary">
                            &#11015; Tải danh sách tài khoản (.CSV)
                        </a>
                        <form method="POST" style="display:inline;">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="lap-ho-so">
                            <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                            <input type="hidden" name="maTruongTHCS" value="<?= htmlspecialchars($selectedTHCS) ?>">
                            <button type="submit" name="action" value="dong_bang_tai_khoan" class="m1-btn m1-btn-secondary">
                                Ẩn bảng này
                            </button>
                        </form>
                    </div>
                </div>
               
                <div class="m1-table-wrap">
                    <table class="m1-table">
                        <thead>
                            <tr><th>Mã hồ sơ</th><th>Mã thí sinh</th><th>CCCD/Mã định danh</th><th>Họ tên</th><th>Tên đăng nhập</th><th>Mật khẩu mặc định</th><th>Thao tác</th></tr>
                        </thead>
                        <tbody>
                            <?php foreach ($hsCreatedResult['created'] as $acc): ?>
                                <tr>
                                    <td><strong><?= htmlspecialchars($acc['maHoSo']) ?></strong></td>
                                    <td><?= htmlspecialchars($acc['maThiSinh']) ?></td>
                                    <td><?= htmlspecialchars($acc['cccdMaDinhDanh']) ?></td>
                                    <td><?= htmlspecialchars($acc['hoTen']) ?></td>
                                    <td><code><?= htmlspecialchars($acc['tenDangNhap']) ?></code></td>
                                    <td><code><?= htmlspecialchars($acc['matKhauTam']) ?></code></td>
                                    <td>
                                        <button type="button" class="m1-btn m1-btn-secondary" style="padding:5px 10px; font-size:12px;"
                                                onclick="copyAccountCreds(this, <?= htmlspecialchars(json_encode($acc['tenDangNhap']), ENT_QUOTES) ?>, <?= htmlspecialchars(json_encode($acc['matKhauTam']), ENT_QUOTES) ?>)">
                                            Sao chép
                                        </button>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <script>
                    function copyAccountCreds(btn, user, pass) {
                        const text = 'Ten dang nhap: ' + user + '\nMat khau: ' + pass;
                        if (navigator.clipboard && navigator.clipboard.writeText) {
                            navigator.clipboard.writeText(pass).then(function () {
                                const old = btn.textContent;
                                btn.textContent = 'Đã chép MK';
                                setTimeout(function () { btn.textContent = old; }, 1500);
                            });
                        } else {
                            window.prompt('Thông tin đăng nhập:', text);
                        }
                    }
                </script>
            </div>
        <?php endif; ?>

        <!-- Modal xác nhận hủy (Alt 3.1) -->
        <div class="m1-modal-backdrop" id="modalCancelHS">
            <div class="m1-modal">
                <h3>Xác nhận hủy bỏ thao tác</h3>
                <p>Bạn có chắc chắn muốn hủy bỏ thao tác tải lên và lập hồ sơ dự thi?</p>
                <form method="POST" style="display:flex; gap:10px; justify-content:flex-end;">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="lap-ho-so">
                    <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                    <input type="hidden" name="maTruongTHCS" value="<?= htmlspecialchars($selectedTHCS) ?>">
                    <button type="button" class="m1-btn m1-btn-secondary" onclick="document.getElementById('modalCancelHS').classList.remove('open');">Đóng</button>
                    <button type="submit" name="action" value="huy_lap_ho_so" class="m1-btn m1-btn-danger">Xác nhận</button>
                </form>
            </div>
        </div>

        <div class="m1-panel">
            <div class="m1-panel-head">
                <h3>Hồ sơ dự thi đã lập (<?= count($dsHoSoDaLap) ?> hồ sơ)</h3>
                <span style="color:#64748b;font-size:13px;">
                    Phạm vi: <?php
                    if ($selectedTHCS === '') {
                        echo 'Tất cả trường THCS';
                    } else {
                        foreach ($dsTHCS as $th) {
                            if ($th['maTruongTHCS'] === $selectedTHCS) {
                                echo htmlspecialchars($th['tenTruong']);
                                break;
                            }
                        }
                    }
                    ?> · <?= htmlspecialchars($selectedKyThi) ?>
                </span>
            </div>
            <p style="margin:-8px 0 14px;color:#64748b;font-size:13px;">
                Đã duyệt: <strong><?= $soHoSoDaDuyet ?></strong> · Trạng thái khác: <strong><?= $soHoSoChuaDuyet ?></strong>
            </p>
            <div class="m1-table-wrap">
                <table class="m1-table">
                    <thead>
                        <tr>
                            <th>Mã hồ sơ</th>
                            <th>CCCD</th>
                            <th>Họ tên thí sinh</th>
                            <th>Kết quả học tập</th>
                            <th>Ưu tiên</th>
                            <th>Tài khoản</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (empty($dsHoSoDaLap)): ?>
                            <tr><td colspan="7" style="text-align:center; color:#64748b;">Chưa có hồ sơ dự thi nào cho trường/kỳ thi này.</td></tr>
                        <?php else: ?>
                            <?php foreach ($dsHoSoDaLap as $hs): ?>
                                <tr>
                                    <td><strong><?= htmlspecialchars($hs['maHoSo']) ?></strong><br><small style="color:#64748b;"><?= htmlspecialchars($hs['ngayLap']) ?></small></td>
                                    <td><?= htmlspecialchars($hs['cccdMaDinhDanh']) ?></td>
                                    <td>
                                        <strong><?= htmlspecialchars($hs['hoTen']) ?></strong><br>
                                        <small style="color:#64748b;"><?= htmlspecialchars($hs['gioiTinh']) ?> · <?= htmlspecialchars($hs['ngaySinh']) ?></small>
                                    </td>
                                    <td>
                                        <?= $hs['diemHocTap'] !== null ? number_format((float)$hs['diemHocTap'], 2) . ' (' . htmlspecialchars($hs['xepLoai'] ?? '') . ')' : '—' ?>
                                    </td>
                                    <td><?= htmlspecialchars($hs['tenDoiTuong'] ?? 'Không ưu tiên') ?></td>
                                    <td><code><?= htmlspecialchars($hs['tenDangNhap'] ?? '') ?></code></td>
                                    <td><span class="m1-badge bg-green"><?= htmlspecialchars($hs['trangThai']) ?></span></td>
                                </tr>
                            <?php endforeach; ?>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </div>

    <!-- ======================================================================
         3. ĐĂNG KÝ NGUYỆN VỌNG (GD_DangKyNguyenVong)
         ====================================================================== -->
    <?php elseif ($uc === 'dang-ky-nv'):
        $dkData = $ctrlDangKy->yeuCauDangKyNguyenVong($currentUserId);
        $cong = $dkData['cong'];
        $thiSinh = $dkData['thiSinh'];
        $hoSo = $dkData['hoSo'];
        $savedNVs = $dkData['nguyenVongs'];
        $daXacNhan = $dkData['daXacNhan'];
        $dsTruong = $dkData['dsTruong'];
        $dsHe = $dkData['dsHe'];

        $truongMap = array_column($dsTruong, 'tenTruong', 'maTruongTHPT');
        $heMap = array_column($dsHe, 'tenHeXetTuyen', 'maHeXetTuyen');

        // Nếu chưa mở preview từ POST hợp lệ thì nạp từ DB (trạng thái Chưa xác nhận nếu có)
        $formValues = [1 => ['maTruongTHPT' => '', 'maHeXetTuyen' => ''], 2 => ['maTruongTHPT' => '', 'maHeXetTuyen' => ''], 3 => ['maTruongTHPT' => '', 'maHeXetTuyen' => '']];
        if ($nvValidationError !== null && is_array($nvPreviewDraft)) {
            foreach ([1, 2, 3] as $slot) {
                $formValues[$slot]['maTruongTHPT'] = $nvPreviewDraft[$slot]['maTruongTHPT'] ?? '';
                $formValues[$slot]['maHeXetTuyen'] = $nvPreviewDraft[$slot]['maHeXetTuyen'] ?? '';
            }
        } elseif (!empty($savedNVs)) {
            foreach ($savedNVs as $nv) {
                $slot = (int)$nv['thuTuUuTien'];
                $formValues[$slot] = [
                    'maTruongTHPT' => $nv['maTruongTHPT'],
                    'maHeXetTuyen' => $nv['maHeXetTuyen'],
                ];
            }
        }
        $showPreviewStep8 = ($nvValidationError === null && is_array($nvPreviewDraft));
    ?>
        <?php if (!$thiSinh): ?>
            <div class="m1-panel">
                <div class="m1-alert m1-alert-error">Tài khoản hiện tại chưa được liên kết với hồ sơ thí sinh nào.</div>
            </div>
        <?php elseif (!$hoSo): ?>
            <div class="m1-panel">
                <div class="m1-panel-head"><h3>Xác nhận tham gia dự thi</h3></div>
                <div class="m1-alert m1-alert-warn">
                    Để thực hiện đăng ký nguyện vọng, thí sinh <strong><?= htmlspecialchars($thiSinh['hoTen']) ?></strong> cần xác nhận tham gia dự thi kỳ thi hiện tại.
                </div>
                <form method="POST">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="dang-ky-nv">
                    <button type="submit" name="action" value="xac_nhan_du_thi" class="m1-btn m1-btn-primary">
                        Tôi xác nhận có tham gia dự thi
                    </button>
                </form>
            </div>
        <?php elseif ($daXacNhan): ?>
            <div class="m1-panel">
                <div class="m1-panel-head">
                    <h3>Nguyện vọng đã xác nhận chính thức</h3>
                    <span class="m1-badge bg-green">Đã xác nhận</span>
                </div>
                <div class="m1-alert m1-alert-info">
                    Thí sinh đã hoàn tất đăng ký và xác nhận chính thức nguyện vọng. Nếu muốn thay đổi, vui lòng sử dụng chức năng <strong>Cập nhật nguyện vọng</strong>.
                </div>
                <div class="m1-table-wrap" style="margin-bottom:16px;">
                    <table class="m1-table">
                        <thead><tr><th>Thứ tự</th><th>Trường THPT</th><th>Hệ xét tuyển</th><th>Trạng thái</th><th>Thời gian xác nhận</th></tr></thead>
                        <tbody>
                            <?php foreach ($savedNVs as $nv): ?>
                                <tr>
                                    <td><strong>NV<?= (int)$nv['thuTuUuTien'] ?></strong></td>
                                    <td><?= htmlspecialchars($nv['tenTruong']) ?></td>
                                    <td><?= htmlspecialchars($nv['tenHeXetTuyen']) ?></td>
                                    <td><span class="m1-badge bg-green"><?= htmlspecialchars($nv['trangThai']) ?></span></td>
                                    <td><?= htmlspecialchars($nv['thoiGianXacNhan'] ?? '—') ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <a href="?uc=cap-nhat-nv" class="m1-btn m1-btn-primary">Chuyển sang Cập nhật nguyện vọng &rarr;</a>
            </div>
        <?php elseif (!$cong['congMo']): ?>
            <div class="m1-panel">
                <div class="m1-alert m1-alert-error"><?= htmlspecialchars($cong['lyDoDong'] ?: 'Cổng đăng ký nguyện vọng hiện đang đóng.') ?></div>
            </div>
        <?php elseif ($showPreviewStep8): ?>
            <div class="m1-panel" style="border-color:#93c5fd;">
                <div class="m1-panel-head">
                    <h3>Xem trước thông tin nguyện vọng</h3>
                    <span class="m1-badge bg-amber">Chưa xác nhận</span>
                </div>
                <p style="color:#475569; margin-top:0;">
                    Thí sinh: <strong><?= htmlspecialchars($thiSinh['hoTen']) ?></strong> (CCCD: <?= htmlspecialchars($thiSinh['cccdMaDinhDanh']) ?> — Mã hồ sơ: <?= htmlspecialchars($hoSo['maHoSo']) ?>).
                    Vui lòng kiểm tra kỹ danh sách dưới đây trước khi nhấn <strong>Xác nhận chính thức</strong>.
                </p>

                <div class="m1-table-wrap" style="margin-bottom:18px;">
                    <table class="m1-table">
                        <thead><tr><th>Thứ tự ưu tiên</th><th>Trường THPT</th><th>Hệ xét tuyển</th></tr></thead>
                        <tbody>
                            <?php foreach ($nvPreviewDraft as $nv): ?>
                                <tr>
                                    <td><strong>NV<?= (int)$nv['thuTuUuTien'] ?></strong></td>
                                    <td><?= htmlspecialchars($truongMap[$nv['maTruongTHPT']] ?? $nv['maTruongTHPT']) ?></td>
                                    <td><?= htmlspecialchars($heMap[$nv['maHeXetTuyen']] ?? $nv['maHeXetTuyen']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>

                <form method="POST" style="display:flex; flex-wrap:wrap; gap:10px;">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="dang-ky-nv">
                    <?php foreach ($nvPreviewDraft as $nv): $s = (int)$nv['thuTuUuTien']; ?>
                        <input type="hidden" name="nv[<?= $s ?>][thuTuUuTien]" value="<?= $s ?>">
                        <input type="hidden" name="nv[<?= $s ?>][maTruongTHPT]" value="<?= htmlspecialchars($nv['maTruongTHPT']) ?>">
                        <input type="hidden" name="nv[<?= $s ?>][maHeXetTuyen]" value="<?= htmlspecialchars($nv['maHeXetTuyen']) ?>">
                    <?php endforeach; ?>
                    <button type="submit" name="action" value="xac_nhan_chinh_thuc_nv" class="m1-btn m1-btn-success">
                        &#10004; Xác nhận chính thức
                    </button>
                    <button type="submit" name="action" value="chua_xac_nhan_nv" class="m1-btn m1-btn-warning">
                        Chưa xác nhận (Lưu tạm)
                    </button>
                    <a href="?uc=dang-ky-nv" class="m1-btn m1-btn-secondary">Quay lại chọn lại</a>
                </form>
            </div>
        <?php else: ?>
            <div class="m1-panel">
                <div class="m1-panel-head">
                    <h3>Chọn Trường THPT và Hệ xét tuyển (NV1 – NV3)</h3>
                    <?php if (!empty($cong['hanChot'])): ?>
                        <span class="m1-badge bg-blue">Hạn chót: <?= date('d/m/Y H:i', strtotime($cong['hanChot'])) ?></span>
                    <?php endif; ?>
                </div>
                <p style="color:#475569; margin-top:0;">
                    Thí sinh: <strong><?= htmlspecialchars($thiSinh['hoTen']) ?></strong> | CCCD: <?= htmlspecialchars($thiSinh['cccdMaDinhDanh']) ?> | Mã hồ sơ: <strong><?= htmlspecialchars($hoSo['maHoSo']) ?></strong>.
                    <br><small>Lưu ý: NV1 là bắt buộc. NV2, NV3 là tùy chọn nhưng không được chọn trùng Trường và Hệ xét tuyển.</small>
                </p>

                <form method="POST">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="dang-ky-nv">

                    <?php foreach ([1, 2, 3] as $slot): ?>
                        <div class="m1-nv-card">
                            <div class="m1-nv-badge">
                                NV<?= $slot ?> <?= $slot === 1 ? '<span style="color:#dc2626;">*</span>' : '' ?>
                            </div>
                            <div class="m1-field">
                                <label>Trường THPT <?= $slot === 1 ? '(Bắt buộc)' : '(Tùy chọn)' ?></label>
                                <select name="nv[<?= $slot ?>][maTruongTHPT]" class="m1-select" style="width:100%;">
                                    <option value="">-- Không chọn --</option>
                                    <?php foreach (groupSchoolsByWard($dsTruong) as $ward => $wardSchools): ?>
                                        <optgroup label="<?= htmlspecialchars($ward) ?>">
                                            <?php foreach ($wardSchools as $tr): ?>
                                                <option value="<?= htmlspecialchars($tr['maTruongTHPT']) ?>"
                                                    <?= $formValues[$slot]['maTruongTHPT'] === $tr['maTruongTHPT'] ? 'selected' : '' ?>>
                                                    <?= htmlspecialchars($tr['tenTruong']) ?> (<?= htmlspecialchars($tr['maTruongTHPT']) ?>)
                                                </option>
                                            <?php endforeach; ?>
                                        </optgroup>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="m1-field">
                                <label>Hệ xét tuyển</label>
                                <select name="nv[<?= $slot ?>][maHeXetTuyen]" class="m1-select" style="width:100%;">
                                    <option value="">-- Chọn hệ --</option>
                                    <?php foreach ($dsHe as $he): ?>
                                        <option value="<?= htmlspecialchars($he['maHeXetTuyen']) ?>"
                                            <?= $formValues[$slot]['maHeXetTuyen'] === $he['maHeXetTuyen'] ? 'selected' : '' ?>>
                                            <?= htmlspecialchars($he['tenHeXetTuyen']) ?>
                                        </option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div></div>
                        </div>
                    <?php endforeach; ?>

                    <div style="margin-top:16px;">
                        <button type="submit" name="action" value="kiem_tra_luu_nv" class="m1-btn m1-btn-primary">
                            Kiểm tra &amp; Lưu nguyện vọng
                        </button>
                    </div>
                </form>
            </div>
        <?php endif; ?>

    <!-- ======================================================================
         4. CẬP NHẬT NGUYỆN VỌNG (GD_CapNhatNguyenVong)
         ====================================================================== -->
    <?php elseif ($uc === 'cap-nhat-nv'):
        $cnData = $ctrlCapNhat->layDanhSachNguyenVong($currentUserId);
        $cong = $cnData['cong'];
        $thiSinh = $cnData['thiSinh'];
        $hoSo = $cnData['hoSo'];
        $savedNVs = $cnData['nguyenVongs'];
        $daDangKy = $cnData['daDangKyChinhThuc'];
        $dsTruong = $cnData['dsTruong'];
        $dsHe = $cnData['dsHe'];

        $truongMap = array_column($dsTruong, 'tenTruong', 'maTruongTHPT');
        $heMap = array_column($dsHe, 'tenHeXetTuyen', 'maHeXetTuyen');

        $formValues = [1 => ['maTruongTHPT' => '', 'maHeXetTuyen' => ''], 2 => ['maTruongTHPT' => '', 'maHeXetTuyen' => ''], 3 => ['maTruongTHPT' => '', 'maHeXetTuyen' => '']];
        if (is_array($cnDraft)) {
            foreach ($cnDraft as $k => $nv) {
                $slot = (int)($nv['thuTuUuTien'] ?? $k);
                if (isset($formValues[$slot])) {
                    $formValues[$slot] = [
                        'maTruongTHPT' => $nv['maTruongTHPT'] ?? '',
                        'maHeXetTuyen' => $nv['maHeXetTuyen'] ?? '',
                    ];
                }
            }
        } else {
            foreach ($savedNVs as $nv) {
                $slot = (int)$nv['thuTuUuTien'];
                $formValues[$slot] = [
                    'maTruongTHPT' => $nv['maTruongTHPT'],
                    'maHeXetTuyen' => $nv['maHeXetTuyen'],
                ];
            }
        }
    ?>
        <?php if (!$thiSinh || !$hoSo || !$daDangKy): ?>
            <div class="m1-panel">
                <div class="m1-alert m1-alert-warn">
                    Thí sinh chưa có danh sách nguyện vọng đã xác nhận chính thức trước đó. Vui lòng thực hiện đăng ký nguyện vọng trước khi cập nhật.
                </div>
                <a href="?uc=dang-ky-nv" class="m1-btn m1-btn-primary">Đi đến Đăng ký nguyện vọng &rarr;</a>
            </div>
        <?php else: ?>
            <div class="m1-panel">
                <div class="m1-panel-head">
                    <h3>Nguyện vọng đã lưu hiện tại</h3>
                    <span class="m1-badge <?= $cong['congMo'] ? 'bg-green' : 'bg-red' ?>">
                        <?= $cong['congMo'] ? 'Cổng điều chỉnh đang mở' : 'Cổng đã khóa' ?>
                    </span>
                </div>
                <div class="m1-table-wrap">
                    <table class="m1-table">
                        <thead><tr><th>Thứ tự</th><th>Trường THPT</th><th>Hệ xét tuyển</th><th>Trạng thái</th><th>Cập nhật gần nhất</th></tr></thead>
                        <tbody>
                            <?php foreach ($savedNVs as $nv): ?>
                                <tr>
                                    <td><strong>NV<?= (int)$nv['thuTuUuTien'] ?></strong></td>
                                    <td><?= htmlspecialchars($nv['tenTruong']) ?></td>
                                    <td><?= htmlspecialchars($nv['tenHeXetTuyen']) ?></td>
                                    <td><span class="m1-badge bg-green"><?= htmlspecialchars($nv['trangThai']) ?></span></td>
                                    <td><?= htmlspecialchars($nv['thoiGianCapNhat'] ?? $nv['thoiGianXacNhan'] ?? '—') ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>

            <?php if (!$cong['congMo']): ?>
                <div class="m1-panel">
                    <div class="m1-alert m1-alert-error">
                        <?= htmlspecialchars($cong['lyDoDong'] ?: 'Đã hết thời hạn khóa cổng đăng ký.') ?> Hệ thống giữ nguyên bản đăng ký chính thức gần nhất ở bảng trên.
                    </div>
                </div>
            <?php elseif ($cnShowPreview): ?>
                <div class="m1-panel" style="border-color:#93c5fd;">
                    <div class="m1-panel-head">
                        <h3>Xem thông tin nguyện vọng sau khi điều chỉnh</h3>
                        <span class="m1-badge bg-amber">Chờ xác nhận chính thức</span>
                    </div>
                    <div class="m1-table-wrap" style="margin-bottom:18px;">
                        <table class="m1-table">
                            <thead><tr><th>Thứ tự ưu tiên</th><th>Trường THPT mới</th><th>Hệ xét tuyển mới</th></tr></thead>
                            <tbody>
                                <?php foreach ($cnDraft as $nv): ?>
                                    <tr>
                                        <td><strong>NV<?= (int)$nv['thuTuUuTien'] ?></strong></td>
                                        <td><?= htmlspecialchars($truongMap[$nv['maTruongTHPT']] ?? $nv['maTruongTHPT']) ?></td>
                                        <td><?= htmlspecialchars($heMap[$nv['maHeXetTuyen']] ?? $nv['maHeXetTuyen']) ?></td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <form method="POST" style="display:flex; flex-wrap:wrap; gap:10px;">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="cap-nhat-nv">
                        <?php foreach ($cnDraft as $nv): $s = (int)$nv['thuTuUuTien']; ?>
                            <input type="hidden" name="nv[<?= $s ?>][thuTuUuTien]" value="<?= $s ?>">
                            <input type="hidden" name="nv[<?= $s ?>][maTruongTHPT]" value="<?= htmlspecialchars($nv['maTruongTHPT']) ?>">
                            <input type="hidden" name="nv[<?= $s ?>][maHeXetTuyen]" value="<?= htmlspecialchars($nv['maHeXetTuyen']) ?>">
                        <?php endforeach; ?>
                        <button type="submit" name="action" value="xac_nhan_cap_nhat_nv" class="m1-btn m1-btn-success">
                            &#10004; Xác nhận chính thức
                        </button>
                        <button type="submit" name="action" value="huy_bo_cap_nhat" class="m1-btn m1-btn-secondary">
                            Hủy bỏ
                        </button>
                    </form>
                </div>
            <?php else: ?>
                <div class="m1-panel">
                    <div class="m1-panel-head">
                        <h3>Điều chỉnh Trường, Hệ xét tuyển hoặc Thứ tự ưu tiên</h3>
                        <?php if (!empty($cong['hanChot'])): ?>
                            <span class="m1-badge bg-blue">Hạn chót: <?= date('d/m/Y H:i', strtotime($cong['hanChot'])) ?></span>
                        <?php endif; ?>
                    </div>

                    <form method="POST" id="formCapNhatNV">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="cap-nhat-nv">

                        <?php foreach ([1, 2, 3] as $slot): ?>
                            <div class="m1-nv-card" data-slot="<?= $slot ?>">
                                <div class="m1-nv-badge">NV<?= $slot ?> <?= $slot === 1 ? '<span style="color:#dc2626;">*</span>' : '' ?></div>
                                <div class="m1-field">
                                    <label>Trường THPT</label>
                                    <select name="nv[<?= $slot ?>][maTruongTHPT]" class="m1-select cn-truong" style="width:100%;">
                                        <option value="">-- Không chọn --</option>
                                        <?php foreach (groupSchoolsByWard($dsTruong) as $ward => $wardSchools): ?>
                                            <optgroup label="<?= htmlspecialchars($ward) ?>">
                                                <?php foreach ($wardSchools as $tr): ?>
                                                    <option value="<?= htmlspecialchars($tr['maTruongTHPT']) ?>" <?= $formValues[$slot]['maTruongTHPT'] === $tr['maTruongTHPT'] ? 'selected' : '' ?>>
                                                        <?= htmlspecialchars($tr['tenTruong']) ?> (<?= htmlspecialchars($tr['maTruongTHPT']) ?>)
                                                    </option>
                                                <?php endforeach; ?>
                                            </optgroup>
                                        <?php endforeach; ?>
                                    </select>
                                </div>
                                <div class="m1-field">
                                    <label>Hệ xét tuyển</label>
                                    <select name="nv[<?= $slot ?>][maHeXetTuyen]" class="m1-select cn-he" style="width:100%;">
                                        <option value="">-- Chọn hệ --</option>
                                        <?php foreach ($dsHe as $he): ?>
                                            <option value="<?= htmlspecialchars($he['maHeXetTuyen']) ?>"
                                                <?= $formValues[$slot]['maHeXetTuyen'] === $he['maHeXetTuyen'] ? 'selected' : '' ?>>
                                                <?= htmlspecialchars($he['tenHeXetTuyen']) ?>
                                            </option>
                                        <?php endforeach; ?>
                                    </select>
                                </div>
                                <div style="display:flex; gap:6px;">
                                    <?php if ($slot > 1): ?>
                                        <button type="button" class="m1-btn m1-btn-secondary" title="Đẩy lên NV<?= $slot - 1 ?>" onclick="swapNV(<?= $slot ?>, <?= $slot - 1 ?>)">&uarr;</button>
                                    <?php endif; ?>
                                    <?php if ($slot < 3): ?>
                                        <button type="button" class="m1-btn m1-btn-secondary" title="Đẩy xuống NV<?= $slot + 1 ?>" onclick="swapNV(<?= $slot ?>, <?= $slot + 1 ?>)">&darr;</button>
                                    <?php endif; ?>
                                </div>
                            </div>
                        <?php endforeach; ?>

                        <div style="display:flex; flex-wrap:wrap; gap:10px; margin-top:16px;">
                            <button type="submit" name="action" value="luu_thay_doi_nv" class="m1-btn m1-btn-primary">
                                Lưu thay đổi
                            </button>
                            <button type="submit" name="action" value="huy_bo_cap_nhat" class="m1-btn m1-btn-secondary">
                                Hủy bỏ
                            </button>
                        </div>
                    </form>

                    <script>
                        function swapNV(a, b) {
                            const cardA = document.querySelector('.m1-nv-card[data-slot="' + a + '"]');
                            const cardB = document.querySelector('.m1-nv-card[data-slot="' + b + '"]');
                            if (!cardA || !cardB) return;
                            const tA = cardA.querySelector('.cn-truong');
                            const tB = cardB.querySelector('.cn-truong');
                            const hA = cardA.querySelector('.cn-he');
                            const hB = cardB.querySelector('.cn-he');
                            const tmpT = tA.value; tA.value = tB.value; tB.value = tmpT;
                            const tmpH = hA.value; hA.value = hB.value; hB.value = tmpH;
                        }
                    </script>
                </div>
            <?php endif; ?>
        <?php endif; ?>
    <?php endif; ?>
<?php endif; ?>

<?php require __DIR__ . '/../../includes/footer.php'; ?>
