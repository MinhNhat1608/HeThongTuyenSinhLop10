<?php
// modules/module2/views.php
// Tầng Boundary - Giao diện chi tiết các Use Case của Module 2: Tổ chức kỳ thi

require_once __DIR__ . '/backend.php';

if (($_SESSION['vaiTro'] ?? '') !== 'VT_SO') {
    http_response_code(403);
    exit('<!doctype html><html lang="vi"><meta charset="utf-8"><title>Không có quyền</title><body style="font:16px Arial;padding:48px;color:#172b43"><h1>Không có quyền truy cập</h1><p>Chức năng Tổ chức kỳ thi chỉ dành cho Cán bộ Sở GD&amp;ĐT.</p><a href="' . htmlspecialchars($baseUrl ?? '../../') . 'index.php">Quay về trang chủ</a></body></html>');
}

$currentPage = 'module2';
$pageTitle = 'Tổ chức kỳ thi';
$currentUserId = $_SESSION['maNguoiDung'];
$currentRole = $_SESSION['vaiTro'];

$uc = $_REQUEST['uc'] ?? 'dia-diem';
$validUcs = ['dia-diem', 'hoi-dong', 'phan-cong', 'phan-bo'];
if (!in_array($uc, $validUcs, true)) {
    header('Location: ' . ($baseUrl ?? '../../') . 'modules/module2/index.php');
    exit;
}

// Tải file Excel/CSV mẫu (chạy trước khi xuất HTML)
if (isset($_GET['download_template'])) {
    $tpl = $_GET['download_template'];
    if ($tpl === 'dia-diem-xlsx') {
        $bin = m2_build_simple_xlsx(
            ['Mã địa điểm', 'Tên địa điểm', 'Địa chỉ', 'Số phòng thi', 'Sức chứa', 'Ghi chú'],
            [
                ['DD04', 'Điểm thi THPT Lê Quý Đôn', '110 Nguyễn Thị Minh Khai, Quận 3, TP.HCM', 5, 120, 'Điểm thi mới'],
                ['DD05', 'Điểm thi THPT Trưng Vương', '3 Nguyễn Bỉnh Khiêm, Quận 1, TP.HCM', 4, 96, 'Điểm thi dự phòng'],
            ]
        );
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment; filename="Mau_DiaDiemThi.xlsx"');
        echo $bin;
        exit;
    } elseif ($tpl === 'dia-diem-csv') {
        header('Content-Type: text/csv; charset=UTF-8');
        header('Content-Disposition: attachment; filename="Mau_DiaDiemThi.csv"');
        echo "\xEF\xBB\xBF";
        $out = fopen('php://output', 'w');
        fputcsv($out, ['Mã địa điểm', 'Tên địa điểm', 'Địa chỉ', 'Số phòng thi', 'Sức chứa', 'Ghi chú']);
        fputcsv($out, ['DD04', 'Điểm thi THPT Lê Quý Đôn', '110 Nguyễn Thị Minh Khai, Quận 3, TP.HCM', 5, 120, 'Điểm thi mới']);
        fputcsv($out, ['DD05', 'Điểm thi THPT Trưng Vương', '3 Nguyễn Bỉnh Khiêm, Quận 1, TP.HCM', 4, 96, 'Điểm thi dự phòng']);
        fclose($out);
        exit;
    } elseif ($tpl === 'hoi-dong-xlsx') {
        $bin = m2_build_simple_xlsx(
            ['Mã Hội đồng', 'Tên Hội đồng', 'Môn thi', 'Thời gian thành lập', 'Ghi chú'],
            []
        );
        header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        header('Content-Disposition: attachment; filename="Mau_HoiDongRaDe.xlsx"');
        echo $bin;
        exit;
    } elseif ($tpl === 'hoi-dong-csv') {
        header('Content-Type: text/csv; charset=UTF-8');
        header('Content-Disposition: attachment; filename="Mau_HoiDongRaDe.csv"');
        echo "\xEF\xBB\xBF";
        $out = fopen('php://output', 'w');
        fputcsv($out, ['Mã Hội đồng', 'Tên Hội đồng', 'Môn thi', 'Thời gian thành lập', 'Ghi chú']);
        fclose($out);
        exit;
    }
}

$dbError = null;
try {
    $pdo = getModule2PDO();
    $ctrlDiaDiem = new XL_DiaDiemThi($pdo);
    $ctrlHoiDong = new XL_HoiDongRaDe($pdo);
    $ctrlPhanCong = new XL_PhanCongNhanSu($pdo);
    $ctrlPhanBo = new XL_PhanBoThiSinh($pdo);
} catch (Throwable $e) {
    $dbError = 'Mất kết nối hệ thống, vui lòng thử lại.';
}

$flashSuccess = null;
$flashError = null;
$mode = $_REQUEST['mode'] ?? 'list';
$targetId = trim((string)($_REQUEST['id'] ?? ''));

$dsKyThi = [];
if (!$dbError) {
    try {
        $dsKyThi = $pdo->query(
            "SELECT * FROM KY_THI ORDER BY CASE WHEN trangThai = 'Đang chuẩn bị' THEN 0 WHEN trangThai IN ('Đang diễn ra','Đang xét tuyển','Đang mở') THEN 1 ELSE 2 END, ngayBatDau DESC, maKyThi DESC"
        )->fetchAll();
    } catch (Throwable $e) {
        $dbError = 'Mất kết nối hệ thống, vui lòng thử lại.';
    }
}

$selectedKyThi = $_REQUEST['maKyThi'] ?? ($dsKyThi[0]['maKyThi'] ?? '');
if ($dsKyThi && !in_array($selectedKyThi, array_column($dsKyThi, 'maKyThi'), true)) {
    $selectedKyThi = $dsKyThi[0]['maKyThi'];
}

// ============================================================================
// XỬ LÝ POST ACTIONS CHO TỪNG USE CASE
// ============================================================================
if (!$dbError && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = $_POST['action'] ?? '';
    try {
        if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
            throw new RuntimeException('Phiên thao tác không hợp lệ. Vui lòng tải lại trang và thử lại.');
        }

        // --- UC 2: QUẢN LÝ ĐỊA ĐIỂM THI ---
        if ($action === 'tai_file_dia_diem') {
            $mode = 'add';
            $parsed = $ctrlDiaDiem->docFileDiaDiem($_FILES['excel_file'] ?? []);
            $_SESSION['m2_dd_preview'] = $parsed;
            $_SESSION['m2_dd_preview_kythi'] = $selectedKyThi;
            $validCount = count(array_filter($parsed, static fn($r) => $r['hopLe']));
            if ($validCount === count($parsed)) {
                $flashSuccess = "Đã đọc {$validCount} địa điểm thi từ file. Vui lòng kiểm tra thông tin và nhấn \"Lưu\".";
            } else {
                $flashError = 'Một số dòng trong file có thông tin địa điểm thi không hợp lệ. Vui lòng kiểm tra bảng bên dưới và tải lại file.';
            }
        } elseif ($action === 'luu_dia_diem_excel') {
            $preview = $_SESSION['m2_dd_preview'] ?? [];
            $previewKyThi = (string)($_SESSION['m2_dd_preview_kythi'] ?? '');
            if ($previewKyThi === '' || $previewKyThi !== $selectedKyThi) {
                throw new RuntimeException('Kỳ thi đã thay đổi sau khi đọc file. Vui lòng tải lại file theo đúng kỳ thi.');
            }
            $saved = $ctrlDiaDiem->themDiaDiemTuDanhSach($preview, $currentUserId, $previewKyThi);
            unset($_SESSION['m2_dd_preview']);
            unset($_SESSION['m2_dd_preview_kythi']);
            $mode = 'list';
            $flashSuccess = "Thêm địa điểm thi thành công ({$saved} địa điểm mới).";
        } elseif ($action === 'huy_them_dia_diem') {
            unset($_SESSION['m2_dd_preview']);
            unset($_SESSION['m2_dd_preview_kythi']);
            $mode = 'add';
            $flashSuccess = 'Đã hủy thao tác thêm địa điểm thi.';
        } elseif ($action === 'cap_nhat_dia_diem') {
            $maDD = trim((string)($_POST['maDiaDiem'] ?? ''));
            $ctrlDiaDiem->capNhatDiaDiem($maDD, [
                'tenDiaDiem' => $_POST['tenDiaDiem'] ?? '',
                'diaChi'     => $_POST['diaChi'] ?? '',
                'soPhongThi' => $_POST['soPhongThi'] ?? '',
                'sucChua'    => $_POST['sucChua'] ?? '',
                'ghiChu'     => $_POST['ghiChu'] ?? '',
            ], $currentUserId);
            $mode = 'list';
            $flashSuccess = 'Cập nhật địa điểm thi thành công.';
        } elseif ($action === 'xoa_dia_diem') {
            $maDD = trim((string)($_POST['maDiaDiem'] ?? ''));
            $ctrlDiaDiem->xoaDiaDiem($maDD, $currentUserId);
            $mode = 'list';
            $flashSuccess = 'Xóa địa điểm thi thành công.';
        }

        // --- UC 3: QUẢN LÝ HỘI ĐỒNG RA ĐỀ THI ---
        elseif ($action === 'tai_file_hoi_dong') {
            $mode = 'add';
            $parsed = $ctrlHoiDong->docFileHoiDong($_FILES['excel_file'] ?? []);
            $_SESSION['m2_hd_preview'] = $parsed;
            $validCount = count(array_filter($parsed, static fn($r) => $r['hopLe']));
            if ($validCount === count($parsed)) {
                $flashSuccess = "Đã đọc {$validCount} Hội đồng Ra đề thi từ file. Vui lòng kiểm tra thông tin và nhấn \"Lưu\".";
            } else {
                $flashError = 'Thông tin Hội đồng trong file có dòng không hợp lệ. Vui lòng kiểm tra và tải lại file.';
            }
        } elseif ($action === 'luu_hoi_dong_excel') {
            $preview = $_SESSION['m2_hd_preview'] ?? [];
            $saved = $ctrlHoiDong->themHoiDongTuDanhSach($preview, $selectedKyThi ?: null, $currentUserId);
            unset($_SESSION['m2_hd_preview']);
            $mode = 'list';
            $flashSuccess = "Thêm Hội đồng Ra đề thi thành công ({$saved} hội đồng).";
        } elseif ($action === 'huy_them_hoi_dong') {
            unset($_SESSION['m2_hd_preview']);
            $mode = 'add';
            $flashSuccess = 'Đã hủy thao tác thêm Hội đồng Ra đề thi.';
        } elseif ($action === 'cap_nhat_hoi_dong') {
            $maHD = trim((string)($_POST['maHoiDong'] ?? ''));
            $ctrlHoiDong->capNhatHoiDong($maHD, [
                'maKyThi'          => $_POST['maKyThi'] ?? '',
                'tenHoiDong'       => $_POST['tenHoiDong'] ?? '',
                'maMon'            => $_POST['maMon'] ?? '',
                'thoiGianThanhLap' => $_POST['thoiGianThanhLap'] ?? '',
                'ghiChu'           => $_POST['ghiChu'] ?? '',
            ], $currentUserId);
            $mode = 'list';
            $flashSuccess = 'Cập nhật Hội đồng Ra đề thi thành công.';
        } elseif ($action === 'xoa_hoi_dong') {
            $maHD = trim((string)($_POST['maHoiDong'] ?? ''));
            $ctrlHoiDong->xoaHoiDong($maHD, $currentUserId);
            $mode = 'list';
            $flashSuccess = 'Xóa Hội đồng Ra đề thi thành công.';
        } elseif ($action === 'phan_cong_ra_de') {
            $maHD = trim((string)($_POST['maHoiDong'] ?? ''));
            $maNS = trim((string)($_POST['maNhanSu'] ?? ''));
            $vaiTro = trim((string)($_POST['vaiTro'] ?? 'Cán bộ ra đề'));
            $mode = 'assign';
            $targetId = $maHD;
            $ctrlHoiDong->phanCongCanBoRaDe($maHD, $maNS, $vaiTro, $currentUserId, $selectedKyThi);
            $flashSuccess = 'Phân công cán bộ ra đề thành công.';
        } elseif ($action === 'go_phan_cong_ra_de') {
            $maHD = trim((string)($_POST['maHoiDong'] ?? ''));
            $maPC = trim((string)($_POST['maPhanCong'] ?? ''));
            $mode = 'assign';
            $targetId = $maHD;
            $ctrlHoiDong->goPhanCongCanBoRaDe($maPC, $currentUserId);
            $flashSuccess = 'Đã gỡ phân công cán bộ khỏi Hội đồng Ra đề thi.';
        }

        // --- UC 4: PHÂN CÔNG NHÂN SỰ COI THI ---
        elseif ($action === 'tao_phan_cong_tam') {
            $maDD = trim((string)($_POST['maDiaDiem'] ?? ''));
            $maCA = trim((string)($_POST['maCaThi'] ?? ''));
            $selections = $_POST['rooms'] ?? [];
            $preview = $ctrlPhanCong->kiemTraVaGhiNhanTamThoi($selectedKyThi, $maDD, $maCA, is_array($selections) ? $selections : []);
            $_SESSION['m2_pcct_preview'] = [
                'maKyThi'   => $selectedKyThi,
                'maDiaDiem' => $maDD,
                'maCaThi'   => $maCA,
                'rows'      => $preview,
            ];
            $flashSuccess = 'Đã ghi nhận kết quả phân công dự kiến (' . count($preview) . ' phòng thi). Vui lòng kiểm tra và chọn "Xác nhận phân công".';
        } elseif ($action === 'xac_nhan_phan_cong') {
            $previewData = $_SESSION['m2_pcct_preview'] ?? null;
            $rows = $previewData['rows'] ?? [];
            $saved = $ctrlPhanCong->xacNhanPhanCong($rows, $currentUserId);
            unset($_SESSION['m2_pcct_preview']);
            $flashSuccess = "Phân công nhân sự coi thi thành công ({$saved} phòng thi).";
        } elseif ($action === 'huy_phan_cong_tam') {
            unset($_SESSION['m2_pcct_preview']);
            $flashSuccess = 'Đã hủy kết quả phân công tạm thời. Bạn có thể chọn lại giám thị cho từng phòng thi.';
        } elseif ($action === 'huy_phan_cong_phong') {
            $maCA = trim((string)($_POST['maCaThi'] ?? ''));
            $maPhong = trim((string)($_POST['maPhong'] ?? ''));
            $ctrlPhanCong->huyPhanCongPhong($maCA, $maPhong, $currentUserId);
            $flashSuccess = 'Đã hủy phân công coi thi của phòng thi.';
        }

        // --- UC 5: PHÂN BỔ THÍ SINH VÀO PHÒNG THI ---
        elseif ($action === 'tao_phan_bo_tam') {
            $result = $ctrlPhanBo->phanBoThiSinh($selectedKyThi);
            $_SESSION['m2_pbts_preview'] = $result;
            $flashSuccess = "Đã lập phương án phân bổ {$result['tongThiSinh']} thí sinh vào {$result['soPhongSuDung']} phòng thi. Vui lòng kiểm tra kết quả và chọn \"Xác nhận\".";
        } elseif ($action === 'xac_nhan_phan_bo') {
            $preview = $_SESSION['m2_pbts_preview'] ?? null;
            if (!$preview || ($preview['maKyThi'] ?? '') !== $selectedKyThi) {
                throw new RuntimeException('Phiên phân bổ dự kiến đã hết hạn hoặc không khớp kỳ thi đang chọn.');
            }
            $saved = $ctrlPhanBo->xacNhanPhanBo($selectedKyThi, $preview['danhSachPhanBo'] ?? [], $currentUserId);
            unset($_SESSION['m2_pbts_preview']);
            $flashSuccess = "Phân bổ thí sinh vào phòng thi thành công ({$saved} thí sinh đã được gán phòng thi và số báo danh).";
        } elseif ($action === 'huy_phan_bo_tam') {
            unset($_SESSION['m2_pbts_preview']);
            $flashSuccess = 'Đã hủy thao tác xác nhận phân bổ. Dữ liệu phân bổ chính thức không thay đổi.';
        }
    } catch (Throwable $e) {
        if (isModule2ConnectionError($e)) {
            $flashError = 'Mất kết nối hệ thống, vui lòng thử lại.';
        } else {
            $flashError = $e->getMessage();
        }
        // Giữ lại mode hiện tại nếu cập nhật hoặc xóa gặp lỗi validation
        if ($action === 'cap_nhat_dia_diem' || $action === 'cap_nhat_hoi_dong') {
            $mode = 'edit';
            $targetId = trim((string)($_POST['maDiaDiem'] ?? $_POST['maHoiDong'] ?? ''));
        } elseif ($action === 'xoa_dia_diem' || $action === 'xoa_hoi_dong') {
            $mode = 'delete';
            $targetId = trim((string)($_POST['maDiaDiem'] ?? $_POST['maHoiDong'] ?? ''));
        }
    }
}

require __DIR__ . '/../../includes/header.php';

$ucMeta = [
    'dia-diem'  => ['title' => 'Quản lý danh sách địa điểm thi'],
    'hoi-dong'  => ['title' => 'Quản lý Hội đồng Ra đề thi'],
    'phan-cong' => ['title' => 'Phân công nhân sự coi thi'],
    'phan-bo'   => ['title' => 'Phân bổ thí sinh vào phòng thi'],
];
?>
<style>
    .m2-back { display: inline-flex; align-items: center; gap: 6px; font-size: 0.9rem; font-weight: 600; color: #2563eb; text-decoration: none; margin-bottom: 12px; }
    .m2-back:hover { text-decoration: underline; }
    .m2-head { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: flex-start; gap: 12px; margin-bottom: 20px; }
    .m2-head h1 { font-size: 1.5rem; font-weight: 700; color: #0f172a; margin: 0 0 4px; }
    .m2-head p { font-size: 0.9rem; color: #64748b; margin: 0; }
    .m2-uc-nav { display: flex; flex-wrap: wrap; gap: 8px; margin-bottom: 18px; }
    .m2-uc-nav a { padding: 8px 14px; border-radius: 9px; text-decoration: none; font-size: 0.85rem; font-weight: 600; background: #fff; border: 1px solid #dbe4ef; color: #334155; }
    .m2-uc-nav a.active { background: #1d5d90; border-color: #1d5d90; color: #fff; }
    .m2-panel { background: #fff; border: 1px solid #e6ebf1; border-radius: 14px; padding: 20px 22px; box-shadow: 0 2px 8px rgba(15, 23, 42, 0.04); margin-bottom: 18px; }
    .m2-panel-head { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 10px; padding-bottom: 13px; margin-bottom: 16px; border-bottom: 1px solid #f1f5f9; }
    .m2-panel-head h3 { margin: 0; font-size: 1.03rem; font-weight: 700; color: #0f172a; }
    .m2-alert { padding: 12px 16px; border-radius: 10px; margin-bottom: 16px; font-size: 0.9rem; line-height: 1.5; }
    .m2-alert-success { background: #ecfdf5; color: #065f46; border: 1px solid #a7f3d0; }
    .m2-alert-error { background: #fef2f2; color: #991b1b; border: 1px solid #fecaca; }
    .m2-alert-warn { background: #fffbeb; color: #92400e; border: 1px solid #fde68a; }
    .m2-filter-row { display: flex; flex-wrap: wrap; gap: 12px; align-items: flex-end; margin-bottom: 14px; }
    .m2-field { display: flex; flex-direction: column; gap: 5px; }
    .m2-field label { font-size: 0.83rem; font-weight: 600; color: #475569; }
    .m2-input, .m2-select, .m2-textarea { padding: 8px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 0.9rem; color: #0f172a; background: #fff; min-width: 200px; font-family: inherit; }
    .m2-form-grid { display: grid; grid-template-columns: repeat(2, minmax(220px, 1fr)); gap: 14px; }
    .m2-form-grid .full { grid-column: 1 / -1; }
    .m2-btn { padding: 8px 15px; border: none; border-radius: 8px; font-weight: 600; font-size: 0.86rem; cursor: pointer; text-decoration: none; display: inline-flex; align-items: center; gap: 6px; font-family: inherit; }
    .m2-btn-primary { background: #1d5d90; color: #fff; }
    .m2-btn-primary:hover { background: #164870; }
    .m2-btn-success { background: #16a34a; color: #fff; }
    .m2-btn-success:hover { background: #15803d; }
    .m2-btn-danger { background: #dc2626; color: #fff; }
    .m2-btn-danger:hover { background: #b91c1c; }
    .m2-btn-secondary { background: #f1f5f9; color: #334155; border: 1px solid #cbd5e1; }
    .m2-btn-secondary:hover { background: #e2e8f0; }
    .m2-btn-sm { padding: 5px 10px; font-size: 0.8rem; }
    .m2-table-wrap { overflow-x: auto; }
    .m2-table { width: 100%; border-collapse: collapse; font-size: 0.88rem; }
    .m2-table th, .m2-table td { padding: 10px 11px; border-bottom: 1px solid #eef2f6; text-align: left; vertical-align: middle; }
    .m2-table th { background: #f8fafc; font-weight: 600; color: #475569; font-size: 0.82rem; }
    .m2-badge { padding: 4px 9px; border-radius: 999px; font-size: 0.77rem; font-weight: 600; display: inline-block; }
    .bg-green { background: #dcfce7; color: #166534; }
    .bg-amber { background: #fef3c7; color: #92400e; }
    .bg-red { background: #fee2e2; color: #991b1b; }
    .bg-blue { background: #dbeafe; color: #1e40af; }
    .m2-stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 12px; margin-bottom: 16px; }
    .m2-stat-box { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 13px 15px; }
    .m2-stat-box .lbl { font-size: 0.82rem; color: #64748b; }
    .m2-stat-box .num { font-size: 1.4rem; font-weight: 700; color: #1d5d90; margin-top: 4px; }
    .m2-two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
    @media (max-width: 860px) { .m2-form-grid, .m2-two-col { grid-template-columns: 1fr; } }
</style>

<a href="<?= htmlspecialchars($baseUrl ?? '../../') ?>modules/module2/index.php" class="m2-back">&larr; Quay lại Tổ chức kỳ thi</a>

<div class="m2-head">
    <div>
        <h1><?= htmlspecialchars($ucMeta[$uc]['title']) ?></h1>
    </div>
</div>

<nav class="m2-uc-nav" aria-label="Chức năng Module 2">
    <a href="?uc=dia-diem" class="<?= $uc === 'dia-diem' ? 'active' : '' ?>">🏫 Địa điểm thi</a>
    <a href="?uc=hoi-dong" class="<?= $uc === 'hoi-dong' ? 'active' : '' ?>">📝 Hội đồng ra đề</a>
    <a href="?uc=phan-cong" class="<?= $uc === 'phan-cong' ? 'active' : '' ?>">🧑‍🏫 Phân công coi thi</a>
    <a href="?uc=phan-bo" class="<?= $uc === 'phan-bo' ? 'active' : '' ?>">👥 Phân bổ thí sinh</a>
</nav>

<?php if ($dbError): ?>
    <div class="m2-alert m2-alert-error">&#10006; <?= htmlspecialchars($dbError) ?></div>
<?php else: ?>
    <?php if ($flashSuccess): ?>
        <div class="m2-alert m2-alert-success">&#10004; <?= htmlspecialchars($flashSuccess) ?></div>
    <?php endif; ?>
    <?php if ($flashError): ?>
        <div class="m2-alert m2-alert-error">&#10006; <?= htmlspecialchars($flashError) ?></div>
    <?php endif; ?>

    <!-- ======================================================================
         USE CASE 2: QUẢN LÝ DANH SÁCH ĐỊA ĐIỂM THI
         ====================================================================== -->
    <?php if ($uc === 'dia-diem'):
        $tuKhoa = trim((string)($_GET['q'] ?? ''));
        $dsDiaDiem = $ctrlDiaDiem->layDanhSachDiaDiemThi($tuKhoa, $selectedKyThi);
        $ddPreview = $_SESSION['m2_dd_preview'] ?? [];
        $allPreviewValid = !empty($ddPreview) && count(array_filter($ddPreview, static fn($r) => !$r['hopLe'])) === 0;
        $tenKyThiDiaDiem = $selectedKyThi;
        foreach ($dsKyThi as $kyThiDiaDiem) {
            if ($kyThiDiaDiem['maKyThi'] === $selectedKyThi) {
                $tenKyThiDiaDiem = $kyThiDiaDiem['tenKyThi'];
                break;
            }
        }
    ?>

        <?php if ($mode === 'add'): ?>
            <div class="m2-panel">
                <div class="m2-panel-head">
                    <h3>Thêm địa điểm thi từ file Excel</h3>
                    <div style="display:flex;gap:8px;flex-wrap:wrap;">
                        <a href="?uc=dia-diem&download_template=dia-diem-xlsx" class="m2-btn m2-btn-secondary m2-btn-sm">⬇ Tải file mẫu (.xlsx)</a>
                        <a href="?uc=dia-diem&download_template=dia-diem-csv" class="m2-btn m2-btn-secondary m2-btn-sm">⬇ Tải file mẫu (.csv)</a>
                        <a href="?uc=dia-diem" class="m2-btn m2-btn-secondary m2-btn-sm">← Danh sách</a>
                    </div>
                </div>
                <form method="POST" enctype="multipart/form-data" class="m2-filter-row">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="dia-diem">
                    <input type="hidden" name="action" value="tai_file_dia_diem">
                    <div class="m2-field">
                        <label for="excel_dd">Chọn file Excel (.xlsx, .xls, .csv) gồm: Mã địa điểm, Tên địa điểm, Địa chỉ, Số phòng thi, Sức chứa, Ghi chú</label>
                        <input id="excel_dd" type="file" name="excel_file" accept=".xlsx,.xls,.csv" class="m2-input" required>
                    </div>
                    <button type="submit" class="m2-btn m2-btn-primary">Tải lên &amp; Kiểm tra</button>
                </form>

                <?php if (!empty($ddPreview)): ?>
                    <h4 style="margin:16px 0 10px;">Thông tin địa điểm thi đọc từ file (<?= count($ddPreview) ?> dòng)</h4>
                    <div class="m2-table-wrap" style="margin-bottom:14px;">
                        <table class="m2-table">
                            <thead>
                                <tr>
                                    <th>Dòng</th>
                                    <th>Mã địa điểm</th>
                                    <th>Tên địa điểm</th>
                                    <th>Địa chỉ</th>
                                    <th>Số phòng thi</th>
                                    <th>Sức chứa</th>
                                    <th>Ghi chú</th>
                                    <th>Kiểm tra</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($ddPreview as $r): ?>
                                    <tr>
                                        <td><?= (int)$r['dong'] ?></td>
                                        <td><strong><?= htmlspecialchars($r['maDiaDiem']) ?></strong></td>
                                        <td><?= htmlspecialchars($r['tenDiaDiem']) ?></td>
                                        <td><?= htmlspecialchars($r['diaChi']) ?></td>
                                        <td><?= htmlspecialchars((string)$r['soPhongThi']) ?></td>
                                        <td><?= htmlspecialchars((string)$r['sucChua']) ?></td>
                                        <td><?= htmlspecialchars($r['ghiChu']) ?></td>
                                        <td>
                                            <?php if ($r['hopLe']): ?>
                                                <span class="m2-badge bg-green">Hợp lệ</span>
                                            <?php else: ?>
                                                <span class="m2-badge bg-red"><?= htmlspecialchars($r['loi']) ?></span>
                                            <?php endif; ?>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <div style="display:flex;gap:10px;">
                        <?php if ($allPreviewValid): ?>
                            <form method="POST">
                                <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                                <input type="hidden" name="uc" value="dia-diem">
                                <input type="hidden" name="action" value="luu_dia_diem_excel">
                                <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                                <button type="submit" class="m2-btn m2-btn-success">Lưu</button>
                            </form>
                        <?php endif; ?>
                        <form method="POST">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="dia-diem">
                            <input type="hidden" name="action" value="huy_them_dia_diem">
                            <button type="submit" class="m2-btn m2-btn-secondary">Hủy</button>
                        </form>
                    </div>
                <?php endif; ?>
            </div>

        <?php elseif ($mode === 'edit' && $targetId !== ''):
            $editDD = $ctrlDiaDiem->layThongTinDiaDiem($targetId);
        ?>
            <?php if (!$editDD): ?>
                <div class="m2-alert m2-alert-error">Không tìm thấy địa điểm thi cần cập nhật.</div>
            <?php else: ?>
                <div class="m2-panel">
                    <div class="m2-panel-head">
                        <h3>Cập nhật địa điểm thi: <?= htmlspecialchars($editDD['maDiaDiem']) ?></h3>
                        <a href="?uc=dia-diem" class="m2-btn m2-btn-secondary m2-btn-sm">← Quay lại</a>
                    </div>
                    <form method="POST" class="m2-form-grid">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="dia-diem">
                        <input type="hidden" name="action" value="cap_nhat_dia_diem">
                        <input type="hidden" name="maDiaDiem" value="<?= htmlspecialchars($editDD['maDiaDiem']) ?>">
                        <div class="m2-field">
                            <label>Mã địa điểm</label>
                            <input class="m2-input" value="<?= htmlspecialchars($editDD['maDiaDiem']) ?>" disabled>
                        </div>
                        <div class="m2-field">
                            <label for="tenDiaDiem">Tên địa điểm</label>
                            <input id="tenDiaDiem" name="tenDiaDiem" class="m2-input" required maxlength="150" value="<?= htmlspecialchars($_POST['tenDiaDiem'] ?? $editDD['tenDiaDiem']) ?>">
                        </div>
                        <div class="m2-field full">
                            <label for="diaChi">Địa chỉ</label>
                            <input id="diaChi" name="diaChi" class="m2-input" required maxlength="255" value="<?= htmlspecialchars($_POST['diaChi'] ?? $editDD['diaChi']) ?>">
                        </div>
                        <div class="m2-field">
                            <label for="soPhongThi">Số phòng thi</label>
                            <input id="soPhongThi" name="soPhongThi" type="number" min="0" max="200" class="m2-input" required value="<?= htmlspecialchars((string)($_POST['soPhongThi'] ?? $editDD['soPhongThi'])) ?>">
                        </div>
                        <div class="m2-field">
                            <label for="sucChua">Sức chứa</label>
                            <input id="sucChua" name="sucChua" type="number" min="0" class="m2-input" required value="<?= htmlspecialchars((string)($_POST['sucChua'] ?? $editDD['sucChua'])) ?>">
                        </div>
                        <div class="m2-field full">
                            <label for="ghiChu">Ghi chú</label>
                            <input id="ghiChu" name="ghiChu" class="m2-input" maxlength="255" value="<?= htmlspecialchars($_POST['ghiChu'] ?? ($editDD['ghiChu'] ?? '')) ?>">
                        </div>
                        <div class="full" style="display:flex;gap:10px;">
                            <button type="submit" class="m2-btn m2-btn-success">Xác nhận cập nhật</button>
                            <a href="?uc=dia-diem" class="m2-btn m2-btn-secondary">Hủy</a>
                        </div>
                    </form>
                </div>
            <?php endif; ?>

        <?php elseif ($mode === 'delete' && $targetId !== ''):
            $delDD = $ctrlDiaDiem->layThongTinDiaDiem($targetId);
            $canDelDD = $delDD ? $ctrlDiaDiem->kiemTraDieuKienXoa($targetId) : false;
        ?>
            <?php if (!$delDD): ?>
                <div class="m2-alert m2-alert-error">Không tìm thấy địa điểm thi cần xóa.</div>
            <?php else: ?>
                <div class="m2-panel">
                    <div class="m2-panel-head">
                        <h3>Xác nhận xóa địa điểm thi</h3>
                    </div>
                    <p><strong>Mã địa điểm:</strong> <?= htmlspecialchars($delDD['maDiaDiem']) ?> — <strong>Tên:</strong> <?= htmlspecialchars($delDD['tenDiaDiem']) ?></p>
                    <p><strong>Địa chỉ:</strong> <?= htmlspecialchars($delDD['diaChi']) ?> | <strong>Số phòng:</strong> <?= (int)$delDD['soPhongThi'] ?> | <strong>Sức chứa:</strong> <?= (int)$delDD['sucChua'] ?></p>
                    <?php if (!$canDelDD): ?>
                        <div class="m2-alert m2-alert-warn">Cảnh báo: Địa điểm thi này đang được sử dụng để tổ chức kỳ thi hoặc đã được phân bổ thí sinh.</div>
                    <?php endif; ?>
                    <div style="display:flex;gap:10px;">
                        <form method="POST">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="dia-diem">
                            <input type="hidden" name="action" value="xoa_dia_diem">
                            <input type="hidden" name="maDiaDiem" value="<?= htmlspecialchars($delDD['maDiaDiem']) ?>">
                            <button type="submit" class="m2-btn m2-btn-danger">Xác nhận xóa</button>
                        </form>
                        <a href="?uc=dia-diem" class="m2-btn m2-btn-secondary">Hủy</a>
                    </div>
                </div>
            <?php endif; ?>

        <?php elseif ($mode === 'rooms' && $targetId !== ''):
            $siteInfo = $ctrlDiaDiem->layThongTinDiaDiem($targetId);
            $rooms = $ctrlDiaDiem->layDanhSachPhongTheoDiaDiem($targetId);
        ?>
            <div class="m2-panel">
                <div class="m2-panel-head">
                    <h3>Danh sách phòng thi — <?= htmlspecialchars($siteInfo['tenDiaDiem'] ?? $targetId) ?> (<?= count($rooms) ?> phòng)</h3>
                    <a href="?uc=dia-diem" class="m2-btn m2-btn-secondary m2-btn-sm">← Quay lại danh sách địa điểm</a>
                </div>
                <div class="m2-table-wrap">
                    <table class="m2-table">
                        <thead>
                            <tr><th>Mã phòng</th><th>Tên phòng</th><th>Sức chứa tối đa</th><th>Trạng thái</th></tr>
                        </thead>
                        <tbody>
                            <?php if (empty($rooms)): ?>
                                <tr><td colspan="4" style="text-align:center;color:#64748b;">Chưa có phòng thi nào thuộc địa điểm này.</td></tr>
                            <?php else: foreach ($rooms as $pt): ?>
                                <tr>
                                    <td><strong><?= htmlspecialchars($pt['maPhong']) ?></strong></td>
                                    <td><?= htmlspecialchars($pt['tenPhong']) ?></td>
                                    <td><?= (int)$pt['sucChua'] ?> thí sinh</td>
                                    <td><span class="m2-badge bg-green"><?= htmlspecialchars($pt['trangThai']) ?></span></td>
                                </tr>
                            <?php endforeach; endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        <?php endif; ?>

        <div class="m2-panel">
            <div class="m2-panel-head">
                <h3>Địa điểm thi — <?= htmlspecialchars($tenKyThiDiaDiem ?: 'chưa có kỳ thi') ?> (<?= count($dsDiaDiem) ?>)</h3>
                <a href="?uc=dia-diem&amp;mode=add&amp;maKyThi=<?= urlencode($selectedKyThi) ?>" class="m2-btn m2-btn-primary">+ Thêm địa điểm thi (Excel)</a>
            </div>
            <p style="margin:0 0 14px;color:#64748b;">Chọn kỳ thi để xem số thí sinh, phân công coi thi và túi bài thi tương ứng tại từng địa điểm.</p>
            <form method="GET" class="m2-filter-row">
                <input type="hidden" name="uc" value="dia-diem">
                <div class="m2-field">
                    <label for="dd_maKyThi">Kỳ thi</label>
                    <select id="dd_maKyThi" name="maKyThi" class="m2-select" required>
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($kt['tenKyThi'] . ' (' . $kt['maKyThi'] . ')') ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m2-field">
                    <label for="q_dd">Tìm kiếm mã, tên hoặc địa chỉ</label>
                    <input id="q_dd" name="q" class="m2-input" placeholder="Nhập từ khóa..." value="<?= htmlspecialchars($tuKhoa) ?>">
                </div>
                <button type="submit" class="m2-btn m2-btn-secondary">Áp dụng</button>
                <?php if ($tuKhoa !== ''): ?><a href="?uc=dia-diem&amp;maKyThi=<?= urlencode($selectedKyThi) ?>" class="m2-btn m2-btn-secondary">Xóa từ khóa</a><?php endif; ?>
            </form>
            <div class="m2-table-wrap">
                <table class="m2-table">
                    <thead>
                        <tr>
                            <th>Mã ĐĐ</th>
                            <th>Tên địa điểm thi</th>
                            <th>Địa chỉ</th>
                            <th>Số phòng</th>
                            <th>Sức chứa</th>
                            <th>Ghi chú</th>
                            <th>Tình trạng</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (empty($dsDiaDiem)): ?>
                            <tr><td colspan="8" style="text-align:center;color:#64748b;">Chưa có dữ liệu địa điểm thi.</td></tr>
                        <?php else: foreach ($dsDiaDiem as $dd): ?>
                            <tr>
                                <td><strong><?= htmlspecialchars($dd['maDiaDiem']) ?></strong></td>
                                <td><?= htmlspecialchars($dd['tenDiaDiem']) ?></td>
                                <td><?= htmlspecialchars($dd['diaChi']) ?></td>
                                <td><?= (int)$dd['soPhongThi'] ?> <small style="color:#64748b;">(<?= (int)$dd['soPhongThucTe'] ?> phòng DB)</small></td>
                                <td><?= (int)$dd['sucChua'] ?></td>
                                <td><?= htmlspecialchars($dd['ghiChu'] ?? '—') ?></td>
                                <td>
                                    <span class="m2-badge <?= $dd['dangSuDung'] ? 'bg-amber' : 'bg-green' ?>">
                                        <?= $dd['dangSuDung'] ? 'Đang sử dụng' : 'Chưa sử dụng' ?>
                                    </span>
                                </td>
                                <td style="white-space:nowrap;">
                                    <a href="?uc=dia-diem&amp;mode=rooms&amp;id=<?= urlencode($dd['maDiaDiem']) ?>&amp;maKyThi=<?= urlencode($selectedKyThi) ?>" class="m2-btn m2-btn-secondary m2-btn-sm">Phòng</a>
                                    <a href="?uc=dia-diem&amp;mode=edit&amp;id=<?= urlencode($dd['maDiaDiem']) ?>&amp;maKyThi=<?= urlencode($selectedKyThi) ?>" class="m2-btn m2-btn-primary m2-btn-sm">Cập nhật</a>
                                    <a href="?uc=dia-diem&amp;mode=delete&amp;id=<?= urlencode($dd['maDiaDiem']) ?>&amp;maKyThi=<?= urlencode($selectedKyThi) ?>" class="m2-btn m2-btn-danger m2-btn-sm">Xóa</a>
                                </td>
                            </tr>
                        <?php endforeach; endif; ?>
                    </tbody>
                </table>
            </div>
        </div>

    <!-- ======================================================================
         USE CASE 3: QUẢN LÝ HỘI ĐỒNG RA ĐỀ THI
         ====================================================================== -->
    <?php elseif ($uc === 'hoi-dong'):
        $filterKyThi = $selectedKyThi;
        $dsHoiDong = $ctrlHoiDong->layDanhSachHoiDong($filterKyThi);
        $dsMonThi = $ctrlHoiDong->layDanhSachMonThi();
        $dsNhanSuRaDe = $ctrlHoiDong->layDanhSachNhanSuRaDe($filterKyThi);
        $hdPreview = $_SESSION['m2_hd_preview'] ?? [];
        $allHdValid = !empty($hdPreview) && count(array_filter($hdPreview, static fn($r) => !$r['hopLe'])) === 0;
    ?>

        <?php if ($mode === 'add'): ?>
            <div class="m2-panel">
                <div class="m2-panel-head">
                    <h3>Thêm Hội đồng Ra đề thi từ file Excel</h3>
                    <div style="display:flex;gap:8px;flex-wrap:wrap;">
                        <a href="?uc=hoi-dong&download_template=hoi-dong-xlsx" class="m2-btn m2-btn-secondary m2-btn-sm">⬇ Tải file mẫu (.xlsx)</a>
                        <a href="?uc=hoi-dong&download_template=hoi-dong-csv" class="m2-btn m2-btn-secondary m2-btn-sm">⬇ Tải file mẫu (.csv)</a>
                        <a href="?uc=hoi-dong" class="m2-btn m2-btn-secondary m2-btn-sm">← Danh sách</a>
                    </div>
                </div>
                <form method="POST" enctype="multipart/form-data" class="m2-filter-row">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="hoi-dong">
                    <input type="hidden" name="action" value="tai_file_hoi_dong">
                    <div class="m2-field">
                        <label for="excel_hd">Chọn file Excel (.xlsx, .xls, .csv) gồm: Mã Hội đồng, Tên Hội đồng, Môn thi, Thời gian thành lập, Ghi chú</label>
                        <input id="excel_hd" type="file" name="excel_file" accept=".xlsx,.xls,.csv" class="m2-input" required>
                    </div>
                    <button type="submit" class="m2-btn m2-btn-primary">Tải lên &amp; Kiểm tra</button>
                </form>

                <?php if (!empty($hdPreview)): ?>
                    <h4 style="margin:16px 0 10px;">Thông tin Hội đồng Ra đề thi (<?= count($hdPreview) ?> dòng)</h4>
                    <div class="m2-table-wrap" style="margin-bottom:14px;">
                        <table class="m2-table">
                            <thead>
                                <tr>
                                    <th>Dòng</th>
                                    <th>Mã Hội đồng</th>
                                    <th>Tên Hội đồng</th>
                                    <th>Môn thi</th>
                                    <th>Thời gian thành lập</th>
                                    <th>Ghi chú</th>
                                    <th>Kiểm tra</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($hdPreview as $r): ?>
                                    <tr>
                                        <td><?= (int)$r['dong'] ?></td>
                                        <td><strong><?= htmlspecialchars($r['maHoiDong']) ?></strong></td>
                                        <td><?= htmlspecialchars($r['tenHoiDong']) ?></td>
                                        <td><?= htmlspecialchars($r['monThiHienThi']) ?></td>
                                        <td><?= htmlspecialchars($r['thoiGianThanhLap']) ?></td>
                                        <td><?= htmlspecialchars($r['ghiChu']) ?></td>
                                        <td>
                                            <?php if ($r['hopLe']): ?>
                                                <span class="m2-badge bg-green">Hợp lệ</span>
                                            <?php else: ?>
                                                <span class="m2-badge bg-red"><?= htmlspecialchars($r['loi']) ?></span>
                                            <?php endif; ?>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <div style="display:flex;gap:10px;align-items:flex-end;flex-wrap:wrap;">
                        <?php if ($allHdValid): ?>
                            <form method="POST" style="display:flex;gap:10px;align-items:flex-end;flex-wrap:wrap;">
                                <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                                <input type="hidden" name="uc" value="hoi-dong">
                                <input type="hidden" name="action" value="luu_hoi_dong_excel">
                                <div class="m2-field">
                                    <label>Áp dụng cho kỳ thi (nếu file không ghi cột Kỳ thi)</label>
                                    <select name="maKyThi" class="m2-select">
                                        <?php foreach ($dsKyThi as $kt): ?>
                                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                                <?= htmlspecialchars($examLabel($kt, true)) ?>
                                            </option>
                                        <?php endforeach; ?>
                                    </select>
                                </div>
                                <button type="submit" class="m2-btn m2-btn-success">Lưu</button>
                            </form>
                        <?php endif; ?>
                        <form method="POST">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="hoi-dong">
                            <input type="hidden" name="action" value="huy_them_hoi_dong">
                            <button type="submit" class="m2-btn m2-btn-secondary">Hủy</button>
                        </form>
                    </div>
                <?php endif; ?>
            </div>

        <?php elseif ($mode === 'edit' && $targetId !== ''):
            $editHD = $ctrlHoiDong->layThongTinHoiDong($targetId);
        ?>
            <?php if (!$editHD): ?>
                <div class="m2-alert m2-alert-error">Không tìm thấy Hội đồng Ra đề thi cần cập nhật.</div>
            <?php else: ?>
                <div class="m2-panel">
                    <div class="m2-panel-head">
                        <h3>Cập nhật Hội đồng Ra đề thi: <?= htmlspecialchars($editHD['maHoiDong']) ?></h3>
                        <a href="?uc=hoi-dong" class="m2-btn m2-btn-secondary m2-btn-sm">← Quay lại</a>
                    </div>
                    <form method="POST" class="m2-form-grid">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="hoi-dong">
                        <input type="hidden" name="action" value="cap_nhat_hoi_dong">
                        <input type="hidden" name="maHoiDong" value="<?= htmlspecialchars($editHD['maHoiDong']) ?>">
                        <div class="m2-field">
                            <label>Mã Hội đồng</label>
                            <input class="m2-input" value="<?= htmlspecialchars($editHD['maHoiDong']) ?>" disabled>
                        </div>
                        <div class="m2-field">
                            <label for="tenHoiDong">Tên Hội đồng</label>
                            <input id="tenHoiDong" name="tenHoiDong" class="m2-input" required maxlength="150" value="<?= htmlspecialchars($_POST['tenHoiDong'] ?? $editHD['tenHoiDong']) ?>">
                        </div>
                        <div class="m2-field">
                            <label for="maMon">Môn thi</label>
                            <select id="maMon" name="maMon" class="m2-select" required>
                                <?php $curMon = $_POST['maMon'] ?? $editHD['maMon']; ?>
                                <?php foreach ($dsMonThi as $m): ?>
                                    <option value="<?= htmlspecialchars($m['maMon']) ?>" <?= $m['maMon'] === $curMon ? 'selected' : '' ?>>
                                        <?= htmlspecialchars($m['tenMon']) ?> (<?= htmlspecialchars($m['maMon']) ?>)
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="m2-field">
                            <label for="maKyThiEdit">Kỳ thi</label>
                            <select id="maKyThiEdit" name="maKyThi" class="m2-select">
                                <option value="">-- Không gắn kỳ thi --</option>
                                <?php $curKT = $_POST['maKyThi'] ?? ($editHD['maKyThi'] ?? ''); ?>
                                <?php foreach ($dsKyThi as $kt): ?>
                                    <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $curKT ? 'selected' : '' ?>>
                                        <?= htmlspecialchars($examLabel($kt, true)) ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="m2-field">
                            <label for="thoiGianThanhLap">Thời gian thành lập</label>
                            <input id="thoiGianThanhLap" name="thoiGianThanhLap" type="date" class="m2-input" required value="<?= htmlspecialchars($_POST['thoiGianThanhLap'] ?? $editHD['thoiGianThanhLap']) ?>">
                        </div>
                        <div class="m2-field">
                            <label for="ghiChuHD">Ghi chú</label>
                            <input id="ghiChuHD" name="ghiChu" class="m2-input" maxlength="255" value="<?= htmlspecialchars($_POST['ghiChu'] ?? ($editHD['ghiChu'] ?? '')) ?>">
                        </div>
                        <div class="full" style="display:flex;gap:10px;">
                            <button type="submit" class="m2-btn m2-btn-success">Xác nhận cập nhật</button>
                            <a href="?uc=hoi-dong" class="m2-btn m2-btn-secondary">Hủy</a>
                        </div>
                    </form>
                </div>
            <?php endif; ?>

        <?php elseif ($mode === 'delete' && $targetId !== ''):
            $delHD = $ctrlHoiDong->layThongTinHoiDong($targetId);
            $canDelHD = $delHD ? $ctrlHoiDong->kiemTraDieuKienXoa($targetId) : false;
        ?>
            <?php if (!$delHD): ?>
                <div class="m2-alert m2-alert-error">Không tìm thấy Hội đồng Ra đề thi cần xóa.</div>
            <?php else: ?>
                <div class="m2-panel">
                    <div class="m2-panel-head"><h3>Xác nhận xóa Hội đồng Ra đề thi</h3></div>
                    <p><strong>Mã Hội đồng:</strong> <?= htmlspecialchars($delHD['maHoiDong']) ?> — <strong>Tên:</strong> <?= htmlspecialchars($delHD['tenHoiDong']) ?></p>
                    <p><strong>Môn thi:</strong> <?= htmlspecialchars($delHD['tenMon']) ?> | <strong>Thành lập:</strong> <?= htmlspecialchars($delHD['thoiGianThanhLap']) ?></p>
                    <?php if (!$canDelHD): ?>
                        <div class="m2-alert m2-alert-warn">Cảnh báo: Hội đồng Ra đề thi này đang có cán bộ được phân công thực hiện công tác ra đề.</div>
                    <?php endif; ?>
                    <div style="display:flex;gap:10px;">
                        <form method="POST">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="hoi-dong">
                            <input type="hidden" name="action" value="xoa_hoi_dong">
                            <input type="hidden" name="maHoiDong" value="<?= htmlspecialchars($delHD['maHoiDong']) ?>">
                            <button type="submit" class="m2-btn m2-btn-danger">Xác nhận xóa</button>
                        </form>
                        <a href="?uc=hoi-dong" class="m2-btn m2-btn-secondary">Hủy</a>
                    </div>
                </div>
            <?php endif; ?>

        <?php elseif ($mode === 'assign' && $targetId !== ''):
            $assignHD = $ctrlHoiDong->layThongTinHoiDong($targetId);
            $members = $assignHD ? $ctrlHoiDong->layPhanCongTheoHoiDong($targetId) : [];
        ?>
            <?php if (!$assignHD): ?>
                <div class="m2-alert m2-alert-error">Không tìm thấy Hội đồng Ra đề thi.</div>
            <?php else: ?>
                <div class="m2-panel">
                    <div class="m2-panel-head">
                        <h3>Phân công cán bộ ra đề — <?= htmlspecialchars($assignHD['tenHoiDong']) ?> (<?= htmlspecialchars($assignHD['tenMon']) ?>)</h3>
                        <a href="?uc=hoi-dong" class="m2-btn m2-btn-secondary m2-btn-sm">← Quay lại danh sách</a>
                    </div>
                    <form method="POST" class="m2-filter-row">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="hoi-dong">
                        <input type="hidden" name="action" value="phan_cong_ra_de">
                        <input type="hidden" name="maHoiDong" value="<?= htmlspecialchars($assignHD['maHoiDong']) ?>">
                        <div class="m2-field">
                            <label for="maNhanSuRD">Cán bộ ra đề</label>
                            <select id="maNhanSuRD" name="maNhanSu" class="m2-select" required>
                                <option value="">-- Chọn cán bộ --</option>
                                <?php foreach ($dsNhanSuRaDe as $ns): ?>
                                    <option value="<?= htmlspecialchars($ns['maNhanSu']) ?>">
                                        <?= htmlspecialchars($ns['hoTen']) ?> (<?= htmlspecialchars($ns['chuyenMon'] ?? $ns['maNhanSu']) ?>)
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="m2-field">
                            <label for="vaiTroRD">Vai trò trong hội đồng</label>
                            <select id="vaiTroRD" name="vaiTro" class="m2-select" required>
                                <option value="Chủ tịch hội đồng">Chủ tịch hội đồng</option>
                                <option value="Phó chủ tịch">Phó chủ tịch</option>
                                <option value="Cán bộ ra đề" selected>Cán bộ ra đề</option>
                                <option value="Thư ký">Thư ký</option>
                            </select>
                        </div>
                        <button type="submit" class="m2-btn m2-btn-success">Phân công</button>
                    </form>

                    <div class="m2-table-wrap">
                        <table class="m2-table">
                            <thead>
                                <tr><th>Mã phân công</th><th>Cán bộ</th><th>Chuyên môn</th><th>Liên hệ</th><th>Vai trò</th><th>Thao tác</th></tr>
                            </thead>
                            <tbody>
                                <?php if (empty($members)): ?>
                                    <tr><td colspan="6" style="text-align:center;color:#64748b;">Chưa có cán bộ nào được phân công vào hội đồng này.</td></tr>
                                <?php else: foreach ($members as $mb): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($mb['maPhanCong']) ?></td>
                                        <td><strong><?= htmlspecialchars($mb['hoTen']) ?></strong></td>
                                        <td><?= htmlspecialchars($mb['chuyenMon'] ?? '—') ?></td>
                                        <td><?= htmlspecialchars($mb['soDienThoai'] ?? $mb['email'] ?? '—') ?></td>
                                        <td><span class="m2-badge bg-blue"><?= htmlspecialchars($mb['vaiTro']) ?></span></td>
                                        <td>
                                            <form method="POST" style="margin:0;">
                                                <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                                                <input type="hidden" name="uc" value="hoi-dong">
                                                <input type="hidden" name="action" value="go_phan_cong_ra_de">
                                                <input type="hidden" name="maHoiDong" value="<?= htmlspecialchars($assignHD['maHoiDong']) ?>">
                                                <input type="hidden" name="maPhanCong" value="<?= htmlspecialchars($mb['maPhanCong']) ?>">
                                                <button type="submit" class="m2-btn m2-btn-danger m2-btn-sm">Gỡ</button>
                                            </form>
                                        </td>
                                    </tr>
                                <?php endforeach; endif; ?>
                            </tbody>
                        </table>
                    </div>
                </div>
            <?php endif; ?>
        <?php endif; ?>

        <div class="m2-panel">
            <div class="m2-panel-head">
                <h3>Danh sách Hội đồng Ra đề thi (<?= count($dsHoiDong) ?>)</h3>
                <a href="?uc=hoi-dong&mode=add" class="m2-btn m2-btn-primary">+ Thêm Hội đồng Ra đề thi (Excel)</a>
            </div>
            <form method="GET" class="m2-filter-row">
                <input type="hidden" name="uc" value="hoi-dong">
                <div class="m2-field">
                    <label>Lọc theo kỳ thi</label>
                    <select name="maKyThi" class="m2-select" onchange="this.form.submit()">
                        <option value="">-- Tất cả các kỳ thi --</option>
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $filterKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($examLabel($kt, true)) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </form>
            <div class="m2-table-wrap">
                <table class="m2-table">
                    <thead>
                        <tr>
                            <th>Mã HĐ</th>
                            <th>Tên Hội đồng</th>
                            <th>Môn thi</th>
                            <th>Kỳ thi</th>
                            <th>Thời gian thành lập</th>
                            <th>Cán bộ phân công</th>
                            <th>Ghi chú</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (empty($dsHoiDong)): ?>
                            <tr><td colspan="8" style="text-align:center;color:#64748b;">Chưa có Hội đồng Ra đề thi nào.</td></tr>
                        <?php else: foreach ($dsHoiDong as $hd): ?>
                            <tr>
                                <td><strong><?= htmlspecialchars($hd['maHoiDong']) ?></strong></td>
                                <td><?= htmlspecialchars($hd['tenHoiDong']) ?></td>
                                <td><span class="m2-badge bg-blue"><?= htmlspecialchars($hd['tenMon']) ?></span></td>
                                <td><?= htmlspecialchars($hd['maKyThi'] ?? '—') ?></td>
                                <td><?= htmlspecialchars(date('d/m/Y', strtotime($hd['thoiGianThanhLap']))) ?></td>
                                <td>
                                    <span class="m2-badge <?= $hd['dangSuDung'] ? 'bg-amber' : 'bg-green' ?>">
                                        <?= (int)$hd['soCanBoPhanCong'] ?> cán bộ
                                    </span>
                                </td>
                                <td><?= htmlspecialchars($hd['ghiChu'] ?? '—') ?></td>
                                <td style="white-space:nowrap;">
                                    <a href="?uc=hoi-dong&mode=assign&id=<?= urlencode($hd['maHoiDong']) ?>" class="m2-btn m2-btn-success m2-btn-sm">Phân công</a>
                                    <a href="?uc=hoi-dong&mode=edit&id=<?= urlencode($hd['maHoiDong']) ?>" class="m2-btn m2-btn-primary m2-btn-sm">Cập nhật</a>
                                    <a href="?uc=hoi-dong&mode=delete&id=<?= urlencode($hd['maHoiDong']) ?>" class="m2-btn m2-btn-danger m2-btn-sm">Xóa</a>
                                </td>
                            </tr>
                        <?php endforeach; endif; ?>
                    </tbody>
                </table>
            </div>
        </div>

    <!-- ======================================================================
         USE CASE 4: PHÂN CÔNG NHÂN SỰ COI THI
         ====================================================================== -->
    <?php elseif ($uc === 'phan-cong'):
        $kyThiVaDiaDiem = $ctrlPhanCong->layDanhSachKyThiVaDiaDiem($selectedKyThi);
        $dsDiaDiemPC = $kyThiVaDiaDiem['diaDiem'];
        $selectedDiaDiem = $_REQUEST['maDiaDiem'] ?? ($dsDiaDiemPC[0]['maDiaDiem'] ?? '');
        if ($dsDiaDiemPC && !in_array($selectedDiaDiem, array_column($dsDiaDiemPC, 'maDiaDiem'), true)) {
            $selectedDiaDiem = $dsDiaDiemPC[0]['maDiaDiem'];
        }
        $dsCaThi = $selectedKyThi ? $ctrlPhanCong->layDanhSachCaThi($selectedKyThi) : [];
        $selectedCaThi = $_REQUEST['maCaThi'] ?? ($dsCaThi[0]['maCaThi'] ?? '');
        if ($dsCaThi && !in_array($selectedCaThi, array_column($dsCaThi, 'maCaThi'), true)) {
            $selectedCaThi = $dsCaThi[0]['maCaThi'];
        }

        $roomAndStaff = ($selectedKyThi && $selectedDiaDiem && $selectedCaThi)
            ? $ctrlPhanCong->layPhongThiVaGiamThi($selectedKyThi, $selectedDiaDiem, $selectedCaThi)
            : ['tatCaPhong' => [], 'phongCanPhanCong' => [], 'giamThiChuaPhanCong' => []];

        $pcPreview = $_SESSION['m2_pcct_preview'] ?? null;
        $hasMatchingPreview = $pcPreview
            && ($pcPreview['maKyThi'] ?? '') === $selectedKyThi
            && ($pcPreview['maDiaDiem'] ?? '') === $selectedDiaDiem
            && ($pcPreview['maCaThi'] ?? '') === $selectedCaThi
            && !empty($pcPreview['rows']);

        $daPhanCong = $ctrlPhanCong->layDanhSachDaPhanCong($selectedKyThi, $selectedDiaDiem, $selectedCaThi);
    ?>
        <div class="m2-panel">
            <div class="m2-panel-head">
                <h3>Chọn Kỳ thi, Địa điểm thi và Ca thi</h3>
                <span class="m2-badge bg-blue">Giám thị chưa phân công trong ca: <?= count($roomAndStaff['giamThiChuaPhanCong']) ?></span>
            </div>
            <form method="GET" class="m2-filter-row">
                <input type="hidden" name="uc" value="phan-cong">
                <div class="m2-field">
                    <label>Kỳ thi</label>
                    <select name="maKyThi" class="m2-select" onchange="this.form.submit()">
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($examLabel($kt, true)) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m2-field">
                    <label>Địa điểm thi</label>
                    <select name="maDiaDiem" class="m2-select" onchange="this.form.submit()">
                        <?php foreach ($dsDiaDiemPC as $dd): ?>
                            <option value="<?= htmlspecialchars($dd['maDiaDiem']) ?>" <?= $dd['maDiaDiem'] === $selectedDiaDiem ? 'selected' : '' ?>>
                                <?= htmlspecialchars($dd['tenDiaDiem']) ?> (<?= htmlspecialchars($dd['maDiaDiem']) ?>)
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m2-field">
                    <label>Ca thi</label>
                    <select name="maCaThi" class="m2-select" onchange="this.form.submit()">
                        <?php if (empty($dsCaThi)): ?>
                            <option value="">-- Kỳ thi chưa có ca thi --</option>
                        <?php else: foreach ($dsCaThi as $ca): ?>
                            <option value="<?= htmlspecialchars($ca['maCaThi']) ?>" <?= $ca['maCaThi'] === $selectedCaThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($ca['tenCa']) ?>
                            </option>
                        <?php endforeach; endif; ?>
                    </select>
                </div>
            </form>

            <?php if (empty($dsCaThi)): ?>
                <div class="m2-alert m2-alert-warn">Kỳ thi này chưa thiết lập ca thi.</div>
            <?php elseif (empty($roomAndStaff['phongCanPhanCong'])): ?>
                <div class="m2-alert m2-alert-warn">Không có phòng thi cần phân công.</div>
            <?php else: ?>
                <form method="POST">
                    <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                    <input type="hidden" name="uc" value="phan-cong">
                    <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                    <input type="hidden" name="maDiaDiem" value="<?= htmlspecialchars($selectedDiaDiem) ?>">
                    <input type="hidden" name="maCaThi" value="<?= htmlspecialchars($selectedCaThi) ?>">
                    <input type="hidden" name="action" value="tao_phan_cong_tam">

                    <div class="m2-table-wrap" style="margin-bottom:14px;">
                        <table class="m2-table">
                            <thead>
                                <tr>
                                    <th>Mã phòng</th>
                                    <th>Tên phòng thi</th>
                                    <th>Sức chứa</th>
                                    <th>Giám thị 1</th>
                                    <th>Giám thị 2</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach ($roomAndStaff['phongCanPhanCong'] as $pt):
                                    $postPair = $_POST['rooms'][$pt['maPhong']] ?? [];
                                ?>
                                    <tr>
                                        <td><strong><?= htmlspecialchars($pt['maPhong']) ?></strong></td>
                                        <td><?= htmlspecialchars($pt['tenPhong']) ?></td>
                                        <td><?= (int)$pt['sucChua'] ?></td>
                                        <td>
                                            <select name="rooms[<?= htmlspecialchars($pt['maPhong']) ?>][gt1]" class="m2-select">
                                                <option value="">-- Chọn Giám thị 1 --</option>
                                                <?php foreach ($roomAndStaff['giamThiChuaPhanCong'] as $gt): ?>
                                                    <option value="<?= htmlspecialchars($gt['maNhanSu']) ?>" <?= ($postPair['gt1'] ?? '') === $gt['maNhanSu'] ? 'selected' : '' ?>>
                                                        <?= htmlspecialchars($gt['hoTen']) ?> (<?= htmlspecialchars($gt['maNhanSu']) ?>)
                                                    </option>
                                                <?php endforeach; ?>
                                            </select>
                                        </td>
                                        <td>
                                            <select name="rooms[<?= htmlspecialchars($pt['maPhong']) ?>][gt2]" class="m2-select">
                                                <option value="">-- Chọn Giám thị 2 --</option>
                                                <?php foreach ($roomAndStaff['giamThiChuaPhanCong'] as $gt): ?>
                                                    <option value="<?= htmlspecialchars($gt['maNhanSu']) ?>" <?= ($postPair['gt2'] ?? '') === $gt['maNhanSu'] ? 'selected' : '' ?>>
                                                        <?= htmlspecialchars($gt['hoTen']) ?> (<?= htmlspecialchars($gt['maNhanSu']) ?>)
                                                    </option>
                                                <?php endforeach; ?>
                                            </select>
                                        </td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    <button type="submit" class="m2-btn m2-btn-primary">Ghi nhận &amp; Xem kết quả phân công</button>
                </form>
            <?php endif; ?>
        </div>

        <?php if ($hasMatchingPreview): ?>
            <div class="m2-panel" style="border-color:#93c5fd;background:#f8fbff;">
                <div class="m2-panel-head">
                    <h3>Kết quả phân công dự kiến — Chờ xác nhận</h3>
                    <span class="m2-badge bg-amber">Chưa lưu chính thức</span>
                </div>
                <div class="m2-table-wrap" style="margin-bottom:14px;">
                    <table class="m2-table">
                        <thead>
                            <tr><th>Điểm thi</th><th>Ca thi</th><th>Phòng thi</th><th>Giám thị 1</th><th>Giám thị 2</th></tr>
                        </thead>
                        <tbody>
                            <?php foreach ($pcPreview['rows'] as $pr): ?>
                                <tr>
                                    <td><?= htmlspecialchars($pr['tenDiaDiem']) ?></td>
                                    <td><?= htmlspecialchars($pr['tenCa']) ?></td>
                                    <td><strong><?= htmlspecialchars($pr['tenPhong']) ?></strong></td>
                                    <td><?= htmlspecialchars($pr['tenGiamThi1']) ?></td>
                                    <td><?= htmlspecialchars($pr['tenGiamThi2']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <div style="display:flex;gap:10px;">
                    <form method="POST">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="phan-cong">
                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                        <input type="hidden" name="maDiaDiem" value="<?= htmlspecialchars($selectedDiaDiem) ?>">
                        <input type="hidden" name="maCaThi" value="<?= htmlspecialchars($selectedCaThi) ?>">
                        <input type="hidden" name="action" value="xac_nhan_phan_cong">
                        <button type="submit" class="m2-btn m2-btn-success">Xác nhận phân công</button>
                    </form>
                    <form method="POST">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="phan-cong">
                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                        <input type="hidden" name="maDiaDiem" value="<?= htmlspecialchars($selectedDiaDiem) ?>">
                        <input type="hidden" name="maCaThi" value="<?= htmlspecialchars($selectedCaThi) ?>">
                        <input type="hidden" name="action" value="huy_phan_cong_tam">
                        <button type="submit" class="m2-btn m2-btn-secondary">Hủy</button>
                    </form>
                </div>
            </div>
        <?php endif; ?>

        <div class="m2-panel">
            <div class="m2-panel-head">
                <h3>Danh sách phân công nhân sự coi thi đã lưu (<?= count($daPhanCong) ?> phòng)</h3>
            </div>
            <div class="m2-table-wrap">
                <table class="m2-table">
                    <thead>
                        <tr><th>Điểm thi</th><th>Ca thi</th><th>Phòng thi</th><th>Giám thị 1</th><th>Giám thị 2</th><th>Thao tác</th></tr>
                    </thead>
                    <tbody>
                        <?php if (empty($daPhanCong)): ?>
                            <tr><td colspan="6" style="text-align:center;color:#64748b;">Chưa có phân công nào cho điểm thi và ca thi đang chọn.</td></tr>
                        <?php else: foreach ($daPhanCong as $pc): ?>
                            <tr>
                                <td><?= htmlspecialchars($pc['tenDiaDiem']) ?></td>
                                <td><?= htmlspecialchars($pc['tenCa']) ?></td>
                                <td><strong><?= htmlspecialchars($pc['tenPhong']) ?></strong></td>
                                <td><?= htmlspecialchars($pc['tenGT1'] ?? '—') ?></td>
                                <td><?= htmlspecialchars($pc['tenGT2'] ?? '—') ?></td>
                                <td>
                                    <form method="POST" style="margin:0;" onsubmit="return confirm('Hủy phân công coi thi của phòng này?');">
                                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                                        <input type="hidden" name="uc" value="phan-cong">
                                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                                        <input type="hidden" name="maDiaDiem" value="<?= htmlspecialchars($selectedDiaDiem) ?>">
                                        <input type="hidden" name="maCaThi" value="<?= htmlspecialchars($pc['maCaThi']) ?>">
                                        <input type="hidden" name="maPhong" value="<?= htmlspecialchars($pc['maPhong']) ?>">
                                        <input type="hidden" name="action" value="huy_phan_cong_phong">
                                        <button type="submit" class="m2-btn m2-btn-danger m2-btn-sm">Hủy phân công</button>
                                    </form>
                                </td>
                            </tr>
                        <?php endforeach; endif; ?>
                    </tbody>
                </table>
            </div>
        </div>

    <!-- ======================================================================
         USE CASE 5: PHÂN BỔ THÍ SINH VÀO PHÒNG THI
         ====================================================================== -->
    <?php elseif ($uc === 'phan-bo'):
        $thongTinPB = $selectedKyThi ? $ctrlPhanBo->layTruongVaDiaDiemPhuHop($selectedKyThi) : [
            'truongTHCS' => [], 'diaDiemThi' => [], 'tongChuaPhanBo' => 0, 'tongChoTrong' => 0, 'duDieuKien' => false
        ];
        $pbPreview = $_SESSION['m2_pbts_preview'] ?? null;
        $hasMatchingPBPreview = $pbPreview && ($pbPreview['maKyThi'] ?? '') === $selectedKyThi && !empty($pbPreview['danhSachPhanBo']);
        $filterDD = $_GET['filterDiaDiem'] ?? '';
        $filterTHCS = $_GET['filterTruong'] ?? '';
        $daPhanBo = $selectedKyThi ? $ctrlPhanBo->layDanhSachDaPhanBo($selectedKyThi, $filterDD, $filterTHCS) : [];
    ?>
        <div class="m2-panel">
            <div class="m2-panel-head">
                <h3>Phân bổ thí sinh &amp; đánh số báo danh theo kỳ thi</h3>
            </div>
            <form method="GET" class="m2-filter-row">
                <input type="hidden" name="uc" value="phan-bo">
                <div class="m2-field">
                    <label>Chọn kỳ thi</label>
                    <select name="maKyThi" class="m2-select" onchange="this.form.submit()">
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($examLabel($kt, true)) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </form>

            <div class="m2-stats-grid">
                <div class="m2-stat-box">
                    <div class="lbl">Thí sinh chờ phân bổ (hồ sơ đã duyệt)</div>
                    <div class="num"><?= (int)$thongTinPB['tongChuaPhanBo'] ?></div>
                </div>
                <div class="m2-stat-box">
                    <div class="lbl">Chỗ phòng thi sẵn sàng còn trống</div>
                    <div class="num"><?= (int)$thongTinPB['tongChoTrong'] ?></div>
                </div>
                <div class="m2-stat-box">
                    <div class="lbl">Thí sinh đã có SBD &amp; phòng thi</div>
                    <div class="num"><?= count($daPhanBo) ?></div>
                </div>
                <div class="m2-stat-box">
                    <div class="lbl">Điều kiện phân bổ</div>
                    <div class="num" style="font-size:1.05rem;margin-top:8px;">
                        <?php if ($thongTinPB['duDieuKien']): ?>
                            <span class="m2-badge bg-green">Đủ điều kiện phân bổ</span>
                        <?php else: ?>
                            <span class="m2-badge bg-amber"><?= (int)$thongTinPB['tongChuaPhanBo'] === 0 ? 'Không còn thí sinh chờ phân bổ' : 'Không đủ sức chứa phòng thi' ?></span>
                        <?php endif; ?>
                    </div>
                </div>
            </div>

            <div class="m2-two-col" style="margin-bottom:16px;">
                <div>
                    <h4 style="margin:0 0 8px;">Danh sách trường THCS có thí sinh dự thi</h4>
                    <div class="m2-table-wrap">
                        <table class="m2-table">
                            <thead><tr><th>Trường THCS</th><th>Đã duyệt</th><th>Đã phân bổ</th><th>Chờ phân bổ</th></tr></thead>
                            <tbody>
                                <?php if (empty($thongTinPB['truongTHCS'])): ?>
                                    <tr><td colspan="4" style="text-align:center;color:#64748b;">Chưa có hồ sơ đã duyệt cho kỳ thi này.</td></tr>
                                <?php else: foreach ($thongTinPB['truongTHCS'] as $tr): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($tr['tenTruong']) ?></td>
                                        <td><?= (int)$tr['tongHoSoDuDuyet'] ?></td>
                                        <td><?= (int)$tr['daPhanBo'] ?></td>
                                        <td><strong><?= (int)$tr['chuaPhanBo'] ?></strong></td>
                                    </tr>
                                <?php endforeach; endif; ?>
                            </tbody>
                        </table>
                    </div>
                </div>
                <div>
                    <h4 style="margin:0 0 8px;">Địa điểm thi &amp; Phòng thi phù hợp</h4>
                    <div class="m2-table-wrap">
                        <table class="m2-table">
                            <thead><tr><th>Địa điểm thi</th><th>Phòng sẵn sàng</th><th>Tổng chỗ</th><th>Còn trống</th></tr></thead>
                            <tbody>
                                <?php if (empty($thongTinPB['diaDiemThi'])): ?>
                                    <tr><td colspan="4" style="text-align:center;color:#64748b;">Chưa có phòng thi sẵn sàng.</td></tr>
                                <?php else: foreach ($thongTinPB['diaDiemThi'] as $dd): ?>
                                    <tr>
                                        <td><?= htmlspecialchars($dd['tenDiaDiem']) ?></td>
                                        <td><?= (int)$dd['soPhongSanSang'] ?></td>
                                        <td><?= (int)$dd['tongSucChua'] ?></td>
                                        <td><strong><?= (int)$dd['choConTrong'] ?></strong></td>
                                    </tr>
                                <?php endforeach; endif; ?>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <form method="POST">
                <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                <input type="hidden" name="uc" value="phan-bo">
                <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                <input type="hidden" name="action" value="tao_phan_bo_tam">
                <button type="submit" class="m2-btn m2-btn-primary">Phân bổ</button>
            </form>
        </div>

        <?php if ($hasMatchingPBPreview): ?>
            <div class="m2-panel" style="border-color:#93c5fd;background:#f8fbff;">
                <div class="m2-panel-head">
                    <h3>Kết quả phân bổ dự kiến (<?= (int)$pbPreview['tongThiSinh'] ?> thí sinh · <?= (int)$pbPreview['soPhongSuDung'] ?> phòng thi)</h3>
                    <span class="m2-badge bg-amber">Chờ xác nhận</span>
                </div>
                <div class="m2-table-wrap" style="margin-bottom:14px;">
                    <table class="m2-table">
                        <thead>
                            <tr><th>STT</th><th>Số báo danh</th><th>Mã TS</th><th>Họ tên thí sinh</th><th>Trường THCS</th><th>Địa điểm thi</th><th>Phòng thi</th></tr>
                        </thead>
                        <tbody>
                            <?php foreach ($pbPreview['danhSachPhanBo'] as $idx => $item): ?>
                                <tr>
                                    <td><?= $idx + 1 ?></td>
                                    <td><strong><?= htmlspecialchars($item['soBaoDanh']) ?></strong></td>
                                    <td><?= htmlspecialchars($item['maThiSinh']) ?></td>
                                    <td><?= htmlspecialchars($item['hoTen']) ?></td>
                                    <td><?= htmlspecialchars($item['tenTruong']) ?></td>
                                    <td><?= htmlspecialchars($item['tenDiaDiem']) ?></td>
                                    <td><?= htmlspecialchars($item['tenPhong']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <div style="display:flex;gap:10px;">
                    <form method="POST">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="phan-bo">
                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                        <input type="hidden" name="action" value="xac_nhan_phan_bo">
                        <button type="submit" class="m2-btn m2-btn-success">Xác nhận</button>
                    </form>
                    <form method="POST">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="phan-bo">
                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                        <input type="hidden" name="action" value="huy_phan_bo_tam">
                        <button type="submit" class="m2-btn m2-btn-secondary">Hủy</button>
                    </form>
                </div>
            </div>
        <?php endif; ?>

        <div class="m2-panel">
            <div class="m2-panel-head">
                <h3>Danh sách thí sinh đã phân bổ &amp; số báo danh (<?= count($daPhanBo) ?>)</h3>
            </div>
            <form method="GET" class="m2-filter-row">
                <input type="hidden" name="uc" value="phan-bo">
                <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                <div class="m2-field">
                    <label>Lọc địa điểm thi</label>
                    <select name="filterDiaDiem" class="m2-select" onchange="this.form.submit()">
                        <option value="">-- Tất cả địa điểm --</option>
                        <?php foreach ($thongTinPB['diaDiemThi'] as $dd): ?>
                            <option value="<?= htmlspecialchars($dd['maDiaDiem']) ?>" <?= $dd['maDiaDiem'] === $filterDD ? 'selected' : '' ?>>
                                <?= htmlspecialchars($dd['tenDiaDiem']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m2-field">
                    <label>Lọc trường THCS</label>
                    <select name="filterTruong" class="m2-select" onchange="this.form.submit()">
                        <option value="">-- Tất cả trường THCS --</option>
                        <?php foreach ($thongTinPB['truongTHCS'] as $tr): ?>
                            <option value="<?= htmlspecialchars($tr['maTruongTHCS']) ?>" <?= $tr['maTruongTHCS'] === $filterTHCS ? 'selected' : '' ?>>
                                <?= htmlspecialchars($tr['tenTruong']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </form>
            <div class="m2-table-wrap">
                <table class="m2-table">
                    <thead>
                        <tr><th>Số báo danh</th><th>Mã TS</th><th>Họ và tên</th><th>Trường THCS</th><th>Địa điểm thi</th><th>Phòng thi</th><th>Trạng thái</th></tr>
                    </thead>
                    <tbody>
                        <?php if (empty($daPhanBo)): ?>
                            <tr><td colspan="7" style="text-align:center;color:#64748b;">Chưa có thí sinh nào được phân bổ trong kỳ thi này.</td></tr>
                        <?php else: foreach ($daPhanBo as $pb): ?>
                            <tr>
                                <td><strong><?= htmlspecialchars($pb['soBaoDanh']) ?></strong></td>
                                <td><?= htmlspecialchars($pb['maThiSinh']) ?></td>
                                <td><?= htmlspecialchars($pb['hoTen']) ?></td>
                                <td><?= htmlspecialchars($pb['tenTruong']) ?></td>
                                <td><?= htmlspecialchars($pb['tenDiaDiem']) ?></td>
                                <td><?= htmlspecialchars($pb['tenPhong']) ?></td>
                                <td><span class="m2-badge bg-green"><?= htmlspecialchars($pb['trangThai']) ?></span></td>
                            </tr>
                        <?php endforeach; endif; ?>
                    </tbody>
                </table>
            </div>
        </div>
    <?php endif; ?>
<?php endif; ?>

<?php require __DIR__ . '/../../includes/footer.php'; ?>
