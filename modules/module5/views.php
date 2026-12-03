<?php
// modules/module5_views.php
// Giao diện chi tiết từng Use Case của Module 5 (kế thừa header.php & footer.php của theme)

$currentPage = 'module5';
$pageTitle   = 'Tuyển sinh & Báo cáo';

require_once __DIR__ . '/backend.php';

$dbError = null;
try {
    $pdo          = getModule5PDO();
    $ctrlPheDuyet = new DK_PheDuyetKQTS($pdo);
    $ctrlTiepNhan = new DK_TiepNhanDS($pdo);
    $ctrlNhapHoc  = new DK_XacNhanNhapHoc($pdo);
    $ctrlBaoCao   = new DK_XuatBaoCaoTK($pdo);
} catch (Throwable $e) {
    $dbError = "Lỗi kết nối cơ sở dữ liệu: " . $e->getMessage();
}

$currentUserId   = $_SESSION['maNguoiDung'];
$currentUserName = $_SESSION['hoTen'];
$currentRole     = $_SESSION['vaiTro'];

$uc = $_REQUEST['uc'] ?? 'phe-duyet';
$validUcs = ['tiep-nhan', 'nhap-hoc', 'phe-duyet', 'bao-cao'];
if (!in_array($uc, $validUcs, true)) {
    header('Location: ' . $baseUrl . 'modules/module5/index.php');
    exit;
}
$module5PermissionByUc = [
    'tiep-nhan' => 'Q_TN_DSTT',
    'nhap-hoc' => 'Q_XN_NH',
    'phe-duyet' => 'Q_PD_KQTS',
    'bao-cao' => 'Q_BC_TK',
];
$module5PermissionByAction = [
    'tai_ds_trung_tuyen' => 'Q_TN_DSTT',
    'xac_nhan_tiep_nhan' => 'Q_TN_DSTT',
    'cap_nhat_ho_so_thieu' => 'Q_XN_NH',
    'xac_nhan_nhap_hoc' => 'Q_XN_NH',
    'tao_kq_du_kien' => 'Q_PD_KQTS',
    'mo_xac_nhan_phe_duyet' => 'Q_PD_KQTS',
    'xac_nhan_phe_duyet' => 'Q_PD_KQTS',
    'tai_bao_cao_csv' => 'Q_BC_TK',
];
$module5Permissions = [];
if (!$dbError) {
    try {
        $permissionStmt = $pdo->prepare('SELECT maQuyen FROM VAI_TRO_QUYEN WHERE maVaiTro = ?');
        $permissionStmt->execute([$currentRole]);
        $module5Permissions = $permissionStmt->fetchAll(PDO::FETCH_COLUMN);
    } catch (Throwable $e) {
        $dbError = 'Không thể đọc quyền Module 5 từ bảng VAI_TRO_QUYEN. Hãy kiểm tra schema chung của hệ thống.';
    }
}
$hasModule5Permission = static fn(string $permission): bool => in_array($permission, $module5Permissions, true);

if (!$dbError && !$hasModule5Permission($module5PermissionByUc[$uc])) {
    http_response_code(403);
    $pageTitle = [
        'tiep-nhan' => 'Tiếp nhận danh sách trúng tuyển',
        'nhap-hoc' => 'Xác nhận nhập học',
        'phe-duyet' => 'Phê duyệt kết quả tuyển sinh',
        'bao-cao' => 'Xuất báo cáo thống kê',
    ][$uc];
    require __DIR__ . '/../../includes/header.php';
    ?>
    <div class="panel" style="max-width:720px;margin:32px auto;border-top:4px solid #dc2626;background:#fff">
        <div style="font-size:32px;margin-bottom:8px" aria-hidden="true">🔒</div>
        <h1 style="margin:0 0 8px;color:#0f172a;font-size:22px">Bạn không có quyền truy cập</h1>
        <p style="margin:0 0 18px;color:#475569">Tài khoản hiện tại chưa được cấp quyền <strong><?= htmlspecialchars($pageTitle) ?></strong>. Vui lòng liên hệ quản trị viên để được cấp quyền phù hợp.</p>
        <a href="<?= htmlspecialchars($baseUrl) ?>modules/module5/index.php" style="display:inline-flex;align-items:center;padding:10px 16px;border-radius:8px;background:#2563eb;color:#fff;text-decoration:none;font-weight:600">Quay lại danh sách chức năng</a>
    </div>
    <?php
    require __DIR__ . '/../../includes/footer.php';
    exit;
}

$flashSuccess = null;
$flashError   = null;
$branchLoadError = null;
$showConfirmPheDuyetModal = false;

$dsKyThi      = [];
$dsTruongTHPT = [];
$formatKyThiLabel = static fn(array $kyThi): string => $examLabel($kyThi, true);
if (!$dbError) {
    $dsKyThi      = $pdo->query("SELECT * FROM KY_THI ORDER BY CASE WHEN trangThai IN ('Đang xét tuyển', 'Đang diễn ra', 'Đang mở') THEN 0 ELSE 1 END, ngayBatDau DESC, maKyThi DESC")->fetchAll();
    $dsTruongTHPT = $pdo->query("SELECT * FROM TRUONG_THPT ORDER BY maTruongTHPT ASC")->fetchAll();
}

$selectedKyThi  = $_REQUEST['maKyThi'] ?? ($activeExamId ?? ($dsKyThi[0]['maKyThi'] ?? ''));
if ($dsKyThi && !in_array($selectedKyThi, array_column($dsKyThi, 'maKyThi'), true)) {
    $selectedKyThi = $dsKyThi[0]['maKyThi'];
}
if ($uc === 'bao-cao' && !isset($_REQUEST['maKyThi']) && !$dbError) {
    $stmtKyThiCoKetQua = $pdo->query("SELECT hs.maKyThi FROM KET_QUA_XET_TUYEN kq JOIN HO_SO_DU_THI hs ON hs.maHoSo=kq.maHoSo JOIN KY_THI kt ON kt.maKyThi=hs.maKyThi WHERE kq.trangThai='Đã phê duyệt' ORDER BY kt.ngayBatDau DESC LIMIT 1");
    $selectedKyThi = $stmtKyThiCoKetQua->fetchColumn() ?: $selectedKyThi;
}
$selectedTruong = $_REQUEST['maTruongTHPT'] ?? ($dsTruongTHPT[0]['maTruongTHPT'] ?? 'THPT01');
if ($currentRole === 'VT_THPT') {
    $selectedTruong = $_SESSION['maTruongTHPT'] ?? '';
    if ($selectedTruong === '' || (!$dbError && !in_array($selectedTruong, array_column($dsTruongTHPT, 'maTruongTHPT'), true))) {
        http_response_code(403);
        exit('Tài khoản cán bộ chưa được gán trường THPT. Vui lòng liên hệ cán bộ quản lý Sở.');
    }
} elseif ($dsTruongTHPT && !in_array($selectedTruong, array_column($dsTruongTHPT, 'maTruongTHPT'), true)) {
    $selectedTruong = $dsTruongTHPT[0]['maTruongTHPT'];
}

// ============================================================================
// XỬ LÝ TẢI FILE CSV & CÁC ACTION POST THEO QUY TRÌNH SRS
// ============================================================================
if (!$dbError) {
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        $action = $_POST['action'] ?? '';
        try {
            if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
                throw new RuntimeException('Phiên thao tác không hợp lệ. Vui lòng tải lại trang và thử lại.');
            }
            $requiredActionPermission = $module5PermissionByAction[$action] ?? null;
            if ($requiredActionPermission !== null && !$hasModule5Permission($requiredActionPermission)) {
                throw new RuntimeException('Bạn không có quyền thực hiện thao tác này. Vui lòng liên hệ quản trị viên để được cấp quyền.');
            }
            if ($action === 'tai_ds_trung_tuyen') {
                $ctrlTiepNhan->taoTepDanhSach($selectedTruong, $selectedKyThi);
            } elseif ($action === 'tai_bao_cao_csv') {
                $loaiBC = $_POST['loaiBaoCao'] ?? 'BC_TRUNG_TUYEN_TRUONG';
                $truongLoc = $_POST['truongLoc'] ?? '';
                $ctrlBaoCao->taiBaoCaoCSV($loaiBC, $selectedKyThi, $truongLoc, $currentUserId);
            } elseif ($action === 'tao_kq_du_kien') {
                $ctrlPheDuyet->taoKetQuaXetTuyen($selectedKyThi);
                $flashSuccess = "Đã tạo danh sách kết quả xét tuyển ở trạng thái 'Dự kiến'. Vui lòng kiểm tra trước khi phê duyệt.";
            } elseif ($action === 'mo_xac_nhan_phe_duyet') {
                $showConfirmPheDuyetModal = true;
            } elseif ($action === 'xac_nhan_phe_duyet') {
                $soLuong = $ctrlPheDuyet->xacNhanPheDuyet($selectedKyThi, $currentUserId);
                $flashSuccess = "Phê duyệt kết quả tuyển sinh thành công ({$soLuong} hồ sơ đã chuyển sang trạng thái 'Đã phê duyệt').";
            }

            // 2. Tiếp nhận danh sách trúng tuyển
            elseif ($action === 'xac_nhan_tiep_nhan') {
                $ctrlTiepNhan->xacNhanTiepNhan($selectedTruong, $selectedKyThi, $currentUserId);
                $flashSuccess = "Tiếp nhận danh sách trúng tuyển thành công! Dữ liệu thí sinh đã sẵn sàng cho bước Xác nhận nhập học.";
            }

            // 3. Xác nhận nhập học cho thí sinh
            elseif ($action === 'cap_nhat_ho_so_thieu') {
                $maKetQua = $_POST['maKetQua'] ?? '';
                $ghiChu   = trim($_POST['ghiChu'] ?? '') ?: 'Thiếu giấy tờ bản cứng';
                $ctrlNhapHoc->capNhatHoSoNhapHoc($maKetQua, $selectedTruong, $selectedKyThi, 'Thiếu hồ sơ', $ghiChu);
                $flashSuccess = "Đã ghi nhận tình trạng 'Thiếu hồ sơ' cho thí sinh.";
            } elseif ($action === 'xac_nhan_nhap_hoc') {
                $maKetQua = $_POST['maKetQua'] ?? '';
                $ghiChu   = trim($_POST['ghiChu'] ?? '');
                $maXN     = $ctrlNhapHoc->xacNhanNhapHoc($maKetQua, $selectedTruong, $selectedKyThi, $currentUserId, $ghiChu);
                $flashSuccess = "Xác nhận nhập học thành công! Mã xác nhận: {$maXN}.";
            }
        } catch (Throwable $e) {
            $flashError = $e->getMessage();
        }
    }
}

require __DIR__ . '/../../includes/header.php';

$ucMeta = [
    'tiep-nhan' => ['title' => 'Tiếp nhận danh sách trúng tuyển'],
    'nhap-hoc'  => ['title' => 'Xác nhận nhập học'],
    'phe-duyet' => ['title' => 'Phê duyệt kết quả tuyển sinh'],
    'bao-cao'   => ['title' => 'Xuất báo cáo thống kê'],
];
?>

<style>
    .m5-back { display: inline-flex; align-items: center; gap: 6px; font-size: 0.9rem; font-weight: 600; color: #2563eb; text-decoration: none; margin-bottom: 12px; }
    .m5-back:hover { text-decoration: underline; }
    .m5-head { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: flex-start; gap: 12px; margin-bottom: 20px; }
    .m5-head h1 { font-size: 1.55rem; font-weight: 700; color: #0f172a; margin: 0 0 4px; }
    .m5-head p { font-size: 0.92rem; color: #64748b; margin: 0; }
    .m5-role-pill { display: inline-flex; align-items: center; gap: 6px; background: #fff; border: 1px solid #e2e8f0; padding: 6px 10px; border-radius: 10px; font-size: 0.84rem; color: #475569; }
    .m5-role-pill a { padding: 4px 10px; border-radius: 6px; text-decoration: none; font-weight: 600; color: #475569; }
    .m5-role-pill a.active { background: #2563eb; color: #fff; }
    .m5-panel { background: #fff; border: 1px solid #e6ebf1; border-radius: 14px; padding: 22px 24px; box-shadow: 0 2px 8px rgba(15, 23, 42, 0.04); margin-bottom: 20px; }
    .m5-panel-head { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 10px; padding-bottom: 14px; margin-bottom: 16px; border-bottom: 1px solid #f1f5f9; }
    .m5-panel-head h3 { margin: 0; font-size: 1.05rem; font-weight: 700; color: #0f172a; }
    .m5-alert { padding: 12px 16px; border-radius: 10px; margin-bottom: 16px; font-size: 0.92rem; }
    .m5-alert-success { background: #ecfdf5; color: #065f46; border: 1px solid #a7f3d0; }
    .m5-alert-error   { background: #fef2f2; color: #991b1b; border: 1px solid #fecaca; }
    .m5-alert-warn    { background: #fffbeb; color: #92400e; border: 1px solid #fde68a; }
    .m5-filter-row { display: flex; flex-wrap: wrap; gap: 14px; align-items: flex-end; margin-bottom: 16px; }
    .m5-field { display: flex; flex-direction: column; gap: 5px; }
    .m5-field label { font-size: 0.84rem; font-weight: 600; color: #475569; }
    .m5-input, .m5-select { padding: 8px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 0.9rem; color: #0f172a; background: #fff; min-width: 220px; }
    .m5-btn { padding: 9px 16px; border: none; border-radius: 8px; font-weight: 600; font-size: 0.88rem; cursor: pointer; text-decoration: none; display: inline-flex; align-items: center; gap: 6px; }
    .m5-btn-primary   { background: #2563eb; color: #fff; }
    .m5-btn-primary:hover { background: #1d4ed8; }
    .m5-btn-success   { background: #16a34a; color: #fff; }
    .m5-btn-success:hover { background: #15803d; }
    .m5-btn-secondary { background: #f1f5f9; color: #334155; border: 1px solid #cbd5e1; }
    .m5-btn-warning   { background: #f59e0b; color: #fff; }
    .m5-table-wrap { overflow-x: auto; }
    .m5-table { width: 100%; border-collapse: collapse; font-size: 0.9rem; }
    .m5-table th, .m5-table td { padding: 11px 12px; border-bottom: 1px solid #eef2f6; text-align: left; }
    .m5-table th { background: #f8fafc; font-weight: 600; color: #475569; font-size: 0.84rem; }
    .m5-badge { padding: 4px 10px; border-radius: 999px; font-size: 0.78rem; font-weight: 600; display: inline-block; }
    .bg-green { background: #dcfce7; color: #166534; }
    .bg-amber { background: #fef3c7; color: #92400e; }
    .bg-red   { background: #fee2e2; color: #991b1b; }
    .bg-blue  { background: #dbeafe; color: #1e40af; }
    .m5-stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(190px, 1fr)); gap: 14px; margin-bottom: 16px; }
    .m5-stat-box { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 14px; }
    .m5-stat-box .lbl { font-size: 0.84rem; color: #64748b; }
    .m5-stat-box .num { font-size: 1.45rem; font-weight: 700; color: #2563eb; margin-top: 4px; }
    @media print { .no-print, .m5-back, .m5-role-pill { display: none !important; } .m5-panel { border: none; box-shadow: none; padding: 0; } }
</style>

<a href="<?= htmlspecialchars($baseUrl) ?>modules/module5/index.php" class="m5-back">&larr; Quay lại Tuyển sinh &amp; Báo cáo</a>

<div class="m5-head">
    <div>
        <h1><?= htmlspecialchars($ucMeta[$uc]['title']) ?></h1>
    </div>
    <div class="m5-role-pill">
        <span>Vai trò đang đăng nhập: <?= htmlspecialchars($_SESSION['user']['role'] ?? $currentRole) ?></span>
    </div>
</div>

<?php if ($dbError): ?>
    <div class="m5-alert m5-alert-error"><?= htmlspecialchars($dbError) ?></div>
<?php else: ?>
    <?php if ($flashSuccess): ?>
        <div class="m5-alert m5-alert-success">&#10004; <?= htmlspecialchars($flashSuccess) ?></div>
    <?php endif; ?>
    <?php if ($flashError): ?>
        <div class="m5-alert m5-alert-error">&#10006; <?= htmlspecialchars($flashError) ?></div>
    <?php endif; ?>

    <!-- ======================================================================
         1. TIẾP NHẬN DANH SÁCH TRÚNG TUYỂN (GD_TiepNhanDS)
         ====================================================================== -->
    <?php if ($uc === 'tiep-nhan'):
        $duLieuTN = ['thongTinDanhSach' => null, 'danhSachThiSinh' => [], 'soLuong' => 0];
        try {
            $duLieuTN = $ctrlTiepNhan->yeuCauLayDanhSachTrungTuyen($selectedTruong, $selectedKyThi);
        } catch (Throwable $e) {
            $branchLoadError = 'Không thể tải danh sách trúng tuyển. Vui lòng thử lại.';
        }
        $ttDS     = $duLieuTN['thongTinDanhSach'];
        $dsTS_TT  = $duLieuTN['danhSachThiSinh'];
    ?>
        <div class="m5-panel">
            <div class="m5-panel-head">
                <h3>Thông tin tiếp nhận danh sách trúng tuyển</h3>
                <?php if ($ttDS): ?>
                    <span class="m5-badge <?= $ttDS['trangThaiTiepNhan'] === 'Đã tiếp nhận' ? 'bg-green' : 'bg-amber' ?>">
                        <?= htmlspecialchars($ttDS['trangThaiTiepNhan']) ?>
                    </span>
                <?php endif; ?>
            </div>
            <?php if ($branchLoadError): ?><div class="m5-alert m5-alert-error"><?= htmlspecialchars($branchLoadError) ?></div><?php endif; ?>

            <form method="GET" class="m5-filter-row">
                <input type="hidden" name="uc" value="tiep-nhan">
                <div class="m5-field">
                    <label>Kỳ thi</label>
                    <select name="maKyThi" class="m5-select" onchange="this.form.submit()">
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($formatKyThiLabel($kt)) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m5-field">
                    <label>Trường THPT</label>
                    <select name="maTruongTHPT" class="m5-select" onchange="this.form.submit()">
                        <?php foreach ($dsTruongTHPT as $tr): ?>
                            <option value="<?= htmlspecialchars($tr['maTruongTHPT']) ?>" <?= $tr['maTruongTHPT'] === $selectedTruong ? 'selected' : '' ?>>
                                <?= htmlspecialchars($tr['tenTruong']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </form>

            <?php if ($duLieuTN['soLuong'] === 0): ?>
                <div class="m5-alert m5-alert-warn">Trường THPT chưa có thí sinh trúng tuyển chính thức được Sở GD&amp;ĐT phê duyệt.</div>
            <?php else: ?>
                <div style="display:flex; flex-wrap:wrap; justify-content:space-between; align-items:center; gap:12px; background:#f8fafc; padding:14px 16px; border-radius:10px; border:1px solid #e2e8f0; margin-bottom:18px;">
                    <div>
                        Số lượng thí sinh trúng tuyển: <strong><?= $duLieuTN['soLuong'] ?></strong> thí sinh
                        <?php if ($ttDS && $ttDS['trangThaiTiepNhan'] === 'Đã tiếp nhận'): ?>
                            <br><small style="color:#166534;">Người tiếp nhận: <?= htmlspecialchars($ttDS['tenNguoiTiepNhan'] ?? $ttDS['nguoiTiepNhan']) ?> | Thời gian: <?= htmlspecialchars($ttDS['thoiGianTiepNhan']) ?></small>
                        <?php endif; ?>
                    </div>
                    <div style="display:flex; gap:10px;">
                        <?php if ($ttDS && $ttDS['trangThaiTiepNhan'] !== 'Đã tiếp nhận'): ?>
                            <form method="POST" onsubmit="return confirm('Xác nhận tiếp nhận danh sách trúng tuyển này vào trường?');">
                                <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                                <input type="hidden" name="uc" value="tiep-nhan">
                                <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                                <input type="hidden" name="maTruongTHPT" value="<?= htmlspecialchars($selectedTruong) ?>">
                                <input type="hidden" name="action" value="xac_nhan_tiep_nhan">
                                <button type="submit" class="m5-btn m5-btn-success">Xác nhận</button>
                            </form>
                            <a href="?uc=tiep-nhan&maKyThi=<?= urlencode($selectedKyThi) ?>&maTruongTHPT=<?= urlencode($selectedTruong) ?>" class="m5-btn m5-btn-secondary">Hủy</a>
                        <?php endif; ?>
                        <form method="POST">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="tiep-nhan">
                            <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                            <input type="hidden" name="maTruongTHPT" value="<?= htmlspecialchars($selectedTruong) ?>">
                            <input type="hidden" name="action" value="tai_ds_trung_tuyen">
                            <button type="submit" class="m5-btn m5-btn-primary">Tải danh sách (.CSV)</button>
                        </form>
                    </div>
                </div>

                <div class="m5-table-wrap">
                    <table class="m5-table">
                        <thead>
                            <tr>
                                <th>SBD</th>
                                <th>Họ và tên</th>
                                <th>Tổng điểm xét tuyển</th>
                                <th>Nguyện vọng trúng tuyển</th>
                                <th>Trường trúng tuyển</th>
                                <th>Trạng thái tiếp nhận</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($dsTS_TT as $ts): ?>
                                <tr>
                                    <td><strong><?= htmlspecialchars($ts['soBaoDanh']) ?></strong></td>
                                    <td><?= htmlspecialchars($ts['hoTen']) ?></td>
                                    <td><strong><?= number_format((float)$ts['tongDiemXetTuyen'], 2) ?></strong></td>
                                    <td>NV<?= (int)$ts['nguyenVongTrungTuyen'] ?></td>
                                    <td><?= htmlspecialchars($ts['tenTruongTHPT']) ?></td>
                                    <td>
                                        <span class="m5-badge <?= ($ttDS['trangThaiTiepNhan'] ?? '') === 'Đã tiếp nhận' ? 'bg-green' : 'bg-amber' ?>">
                                            <?= htmlspecialchars($ttDS['trangThaiTiepNhan'] ?? 'Chưa tiếp nhận') ?>
                                        </span>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>

    <!-- ======================================================================
         2. XÁC NHẬN NHẬP HỌC CHO THÍ SINH (GD_XacNhanNhapHoc)
         ====================================================================== -->
    <?php elseif ($uc === 'nhap-hoc'):
        $tuKhoa    = trim($_GET['q'] ?? '');
        try {
            $dsNhapHoc = $ctrlNhapHoc->yeuCauDanhSachTrungTuyen($selectedTruong, $selectedKyThi, $tuKhoa);
        } catch (Throwable $e) {
            $dsNhapHoc = [];
            $branchLoadError = 'Không thể tải danh sách nhập học. Vui lòng thử lại.';
        }
    ?>
        <div class="m5-panel">
            <div class="m5-panel-head">
                <h3>Danh sách thí sinh trúng tuyển chính thức</h3>
            </div>
            <?php if ($branchLoadError): ?><div class="m5-alert m5-alert-error"><?= htmlspecialchars($branchLoadError) ?></div><?php endif; ?>

            <form method="GET" class="m5-filter-row">
                <input type="hidden" name="uc" value="nhap-hoc">
                <div class="m5-field">
                    <label>Kỳ thi</label>
                    <select name="maKyThi" class="m5-select" onchange="this.form.submit()">
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($formatKyThiLabel($kt)) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m5-field">
                    <label>Trường THPT</label>
                    <select name="maTruongTHPT" class="m5-select" onchange="this.form.submit()">
                        <?php foreach ($dsTruongTHPT as $tr): ?>
                            <option value="<?= htmlspecialchars($tr['maTruongTHPT']) ?>" <?= $tr['maTruongTHPT'] === $selectedTruong ? 'selected' : '' ?>>
                                <?= htmlspecialchars($tr['tenTruong']) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m5-field">
                    <label>Tìm thí sinh (SBD / Họ tên / CCCD)</label>
                    <input type="text" name="q" value="<?= htmlspecialchars($tuKhoa) ?>" placeholder="Nhập SBD hoặc họ tên..." class="m5-input">
                </div>
                <button type="submit" class="m5-btn m5-btn-primary">Tìm kiếm</button>
            </form>

            <div class="m5-table-wrap">
                <table class="m5-table">
                    <thead>
                        <tr>
                            <th>SBD</th>
                            <th>Họ và tên</th>
                            <th>NV / Tổng điểm</th>
                            <th>Hồ sơ bản cứng</th>
                            <th>Trạng thái nhập học</th>
                            <th>Thao tác xác nhận</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (empty($dsNhapHoc)): ?>
                            <tr>
                                <td colspan="6" style="text-align:center; color:#64748b; padding:18px;">
                                    <strong>Chưa có thí sinh trúng tuyển chính thức cho kỳ thi và trường đang chọn.</strong><br>
                                    <?php if ($currentRole === 'VT_SO'): ?>
                                        <small>Sở cần tạo và phê duyệt kết quả tuyển sinh trước. Sau đó cán bộ trường tiếp nhận danh sách để mở bước xác nhận nhập học.</small><br>
                                        <a href="?uc=phe-duyet&amp;maKyThi=<?= urlencode($selectedKyThi) ?>" style="display:inline-block;margin-top:8px;font-weight:600;">Đi tới Phê duyệt kết quả tuyển sinh &rarr;</a>
                                    <?php else: ?>
                                        <small>Danh sách sẽ xuất hiện sau khi Sở phê duyệt kết quả và trường tiếp nhận danh sách trúng tuyển.</small><br>
                                        <a href="?uc=tiep-nhan&amp;maKyThi=<?= urlencode($selectedKyThi) ?>&amp;maTruongTHPT=<?= urlencode($selectedTruong) ?>" style="display:inline-block;margin-top:8px;font-weight:600;">Đi tới Tiếp nhận danh sách trúng tuyển &rarr;</a>
                                    <?php endif; ?>
                                </td>
                            </tr>
                        <?php else: ?>
                            <?php foreach ($dsNhapHoc as $row):
                                $daXacNhan = ($row['trangThaiNhapHoc'] === 'Đã xác nhận nhập học');
                            ?>
                                <tr>
                                    <td><strong><?= htmlspecialchars($row['soBaoDanh']) ?></strong></td>
                                    <td>
                                        <strong><?= htmlspecialchars($row['hoTen']) ?></strong><br>
                                        <small style="color:#64748b;">CCCD: <?= htmlspecialchars($row['cccdMaDinhDanh']) ?></small>
                                    </td>
                                    <td>NV<?= (int)$row['nguyenVongTrungTuyen'] ?> &mdash; <strong><?= number_format((float)$row['tongDiemXetTuyen'], 2) ?></strong></td>
                                    <td>
                                        <span class="m5-badge <?= $row['tinhTrangHoSo'] === 'Hợp lệ' ? 'bg-blue' : 'bg-amber' ?>">
                                            <?= htmlspecialchars($row['tinhTrangHoSo']) ?>
                                        </span>
                                        <?php if (!empty($row['ghiChuHoSo'])): ?>
                                            <br><small style="color:#64748b;"><?= htmlspecialchars($row['ghiChuHoSo']) ?></small>
                                        <?php endif; ?>
                                    </td>
                                    <td>
                                        <span class="m5-badge <?= $daXacNhan ? 'bg-green' : 'bg-amber' ?>">
                                            <?= htmlspecialchars($row['trangThaiNhapHoc']) ?>
                                        </span>
                                        <?php if ($daXacNhan): ?>
                                            <br><small style="color:#166534;">Mã XN: <?= htmlspecialchars($row['maXacNhan']) ?> (<?= htmlspecialchars($row['thoiGianXacNhan']) ?>)</small>
                                        <?php endif; ?>
                                    </td>
                                    <td>
                                        <?php if ($daXacNhan): ?>
                                            <span style="color:#166534; font-weight:600;">Đã hoàn tất</span>
                                        <?php else: ?>
                                            <form method="POST" style="display:flex; flex-direction:column; gap:6px; min-width:220px;">
                                                <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                                                <input type="hidden" name="uc" value="nhap-hoc">
                                                <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                                                <input type="hidden" name="maTruongTHPT" value="<?= htmlspecialchars($selectedTruong) ?>">
                                                <input type="hidden" name="maKetQua" value="<?= htmlspecialchars($row['maKetQua']) ?>">
                                                <input type="text" name="ghiChu" placeholder="Ghi chú hồ sơ (VD: Đủ học bạ)" class="m5-input" style="min-width:200px; padding:6px 8px; font-size:0.84rem;">
                                                <div style="display:flex; gap:6px;">
                                                    <button type="submit" name="action" value="xac_nhan_nhap_hoc" onclick="return confirm('Xác nhận hồ sơ hợp lệ và hoàn tất nhập học cho thí sinh <?= htmlspecialchars($row['hoTen']) ?>?');" class="m5-btn m5-btn-success" style="padding:6px 10px; font-size:0.82rem;">
                                                        Xác nhận nhập học
                                                    </button>
                                                    <button type="submit" name="action" value="cap_nhat_ho_so_thieu" class="m5-btn m5-btn-warning" style="padding:6px 10px; font-size:0.82rem;">
                                                        Thiếu HS
                                                    </button>
                                                </div>
                                            </form>
                                        <?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </div>

    <!-- ======================================================================
         3. PHÊ DUYỆT KẾT QUẢ TUYỂN SINH (GD_PheDuyetKetQuaTuyenSinh)
         ====================================================================== -->
    <?php elseif ($uc === 'phe-duyet'):
        try {
            $kiemTraDL = $ctrlPheDuyet->yeuCauKiemTraDuLieu($selectedKyThi);
            $dsKetQua = $ctrlPheDuyet->layDanhSachKetQuaXetTuyen($selectedKyThi);
        } catch (Throwable $e) {
            $kiemTraDL = ['hopLe' => false, 'duLieuThieu' => ['Không thể đọc dữ liệu tuyển sinh. Vui lòng thử lại.'], 'soHoSoDuDieuKien' => 0];
            $dsKetQua = [];
            $branchLoadError = 'Không thể tải dữ liệu phê duyệt. Vui lòng thử lại.';
        }
        $coDuKien   = false;
        $daPheDuyet = false;
        foreach ($dsKetQua as $item) {
            if ($item['trangThai'] === 'Dự kiến') $coDuKien = true;
            if ($item['trangThai'] === 'Đã phê duyệt') $daPheDuyet = true;
        }
    ?>
        <div class="m5-panel">
            <div class="m5-panel-head">
                <h3>Kiểm tra điều kiện &amp; Xét tuyển</h3>
                <span class="m5-badge <?= $daPheDuyet ? 'bg-green' : ($coDuKien ? 'bg-amber' : 'bg-blue') ?>">
                    <?= $daPheDuyet ? 'Trạng thái: Đã phê duyệt' : ($coDuKien ? 'Trạng thái: Dự kiến' : 'Chưa tạo kết quả') ?>
                </span>
            </div>
            <?php if ($branchLoadError): ?><div class="m5-alert m5-alert-error"><?= htmlspecialchars($branchLoadError) ?></div><?php endif; ?>

            <form method="GET" class="m5-filter-row">
                <input type="hidden" name="uc" value="phe-duyet">
                <div class="m5-field">
                    <label>Kỳ thi tuyển sinh</label>
                    <select name="maKyThi" class="m5-select" onchange="this.form.submit()">
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($formatKyThiLabel($kt)) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </form>

            <?php if (!$kiemTraDL['hopLe']): ?>
                <div class="m5-alert m5-alert-warn">
                    <strong>Thiếu dữ liệu phục vụ xét tuyển (Không thể tạo kết quả xét tuyển):</strong>
                    <ul style="margin: 6px 0 0 18px;">
                        <?php foreach ($kiemTraDL['duLieuThieu'] as $err): ?>
                            <li><?= htmlspecialchars($err) ?></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php else: ?>
                <div class="m5-alert m5-alert-success">
                    Dữ liệu đầu vào đầy đủ (Điểm thi đã chốt, Nguyện vọng đã xác nhận, Chỉ tiêu đã phê duyệt, Quy tắc xét tuyển đang áp dụng). Số hồ sơ đủ điều kiện: <strong><?= $kiemTraDL['soHoSoDuDieuKien'] ?></strong>.
                </div>
            <?php endif; ?>

            <div style="display:flex; flex-wrap:wrap; gap:10px;">
                <?php if ($kiemTraDL['hopLe'] && !$daPheDuyet): ?>
                    <form method="POST">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="phe-duyet">
                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                        <input type="hidden" name="action" value="tao_kq_du_kien">
                        <button type="submit" class="m5-btn m5-btn-primary">Tạo kết quả xét tuyển</button>
                    </form>
                <?php endif; ?>

                <?php if ($coDuKien && !$daPheDuyet): ?>
                    <form method="POST">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="phe-duyet">
                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                        <input type="hidden" name="action" value="mo_xac_nhan_phe_duyet">
                        <button type="submit" class="m5-btn m5-btn-success">Phê duyệt kết quả</button>
                    </form>
                <?php endif; ?>
            </div>
        </div>

        <?php if ($showConfirmPheDuyetModal && $coDuKien):
            $tongHop = $ctrlPheDuyet->layThongTinTongHop($selectedKyThi);
        ?>
            <div class="m5-panel" style="border-color:#93c5fd;">
                <div class="m5-panel-head">
                    <h3>Tổng hợp số liệu &amp; Xác nhận phê duyệt chính thức</h3>
                </div>
                <div class="m5-stats-grid">
                    <div class="m5-stat-box"><div class="lbl">Tổng thí sinh xét tuyển</div><div class="num"><?= $tongHop['tongXetTuyen'] ?></div></div>
                    <div class="m5-stat-box"><div class="lbl">Số thí sinh trúng tuyển</div><div class="num" style="color:#16a34a;"><?= $tongHop['soTrungTuyen'] ?></div></div>
                    <div class="m5-stat-box"><div class="lbl">Không trúng tuyển</div><div class="num" style="color:#dc2626;"><?= $tongHop['soKhongTrungTuyen'] ?></div></div>
                </div>
                <div class="m5-table-wrap" style="margin-bottom:16px;">
                    <table class="m5-table">
                        <thead>
                            <tr><th>Mã trường</th><th>Tên trường THPT</th><th>Chỉ tiêu duyệt</th><th>Số trúng tuyển</th></tr>
                        </thead>
                        <tbody>
                            <?php foreach ($tongHop['theoTruong'] as $tr): ?>
                                <tr>
                                    <td><?= htmlspecialchars($tr['maTruongTHPT']) ?></td>
                                    <td><?= htmlspecialchars($tr['tenTruong']) ?></td>
                                    <td><?= (int)$tr['tongChiTieu'] ?></td>
                                    <td><strong><?= (int)$tr['soTrungTuyen'] ?></strong></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <div style="display:flex; gap:10px;">
                    <form method="POST">
                        <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                        <input type="hidden" name="uc" value="phe-duyet">
                        <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                        <input type="hidden" name="action" value="xac_nhan_phe_duyet">
                        <button type="submit" class="m5-btn m5-btn-success">Xác nhận phê duyệt</button>
                    </form>
                    <a href="?uc=phe-duyet&maKyThi=<?= urlencode($selectedKyThi) ?>" class="m5-btn m5-btn-secondary">Hủy</a>
                </div>
            </div>
        <?php endif; ?>

        <div class="m5-panel">
            <div class="m5-panel-head">
                <h3>Danh sách kết quả xét tuyển (<?= count($dsKetQua) ?> thí sinh)</h3>
            </div>
            <div class="m5-table-wrap">
                <table class="m5-table">
                    <thead>
                        <tr>
                            <th>SBD</th>
                            <th>Họ và tên</th>
                            <th>Tổng điểm xét tuyển</th>
                            <th>Nguyện vọng trúng tuyển</th>
                            <th>Trường THPT trúng tuyển</th>
                            <th>Kết quả</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (empty($dsKetQua)): ?>
                            <tr><td colspan="7" style="text-align:center; color:#64748b;">Chưa có dữ liệu kết quả xét tuyển. Nhấn "Tạo kết quả xét tuyển" để thực hiện.</td></tr>
                        <?php else: ?>
                            <?php foreach ($dsKetQua as $kq): ?>
                                <tr>
                                    <td><strong><?= htmlspecialchars($kq['soBaoDanh']) ?></strong></td>
                                    <td><?= htmlspecialchars($kq['hoTen']) ?></td>
                                    <td><strong><?= number_format((float)$kq['tongDiemXetTuyen'], 2) ?></strong></td>
                                    <td><?= $kq['nguyenVongTrungTuyen'] ? 'NV' . (int)$kq['nguyenVongTrungTuyen'] : '—' ?></td>
                                    <td><?= htmlspecialchars($kq['tenTruongTrungTuyen'] ?? '—') ?></td>
                                    <td>
                                        <span class="m5-badge <?= $kq['ketQua'] === 'Trúng tuyển' ? 'bg-green' : 'bg-red' ?>">
                                            <?= htmlspecialchars($kq['ketQua']) ?>
                                        </span>
                                    </td>
                                    <td>
                                        <span class="m5-badge <?= $kq['trangThai'] === 'Đã phê duyệt' ? 'bg-blue' : 'bg-amber' ?>">
                                            <?= htmlspecialchars($kq['trangThai']) ?>
                                        </span>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        <?php endif; ?>
                    </tbody>
                </table>
            </div>
        </div>

    <!-- ======================================================================
         4. XUẤT BÁO CÁO THỐNG KÊ (GD_XuatBaoCaoTK)
         ====================================================================== -->
    <?php elseif ($uc === 'bao-cao'):
        $dsLoaiBC  = $ctrlBaoCao->layCacLoaiBaoCao();
        $loaiBC    = $_GET['loaiBaoCao'] ?? 'BC_TRUNG_TUYEN_TRUONG';
        if (!array_key_exists($loaiBC, $dsLoaiBC)) $loaiBC = 'BC_TRUNG_TUYEN_TRUONG';
        $truongLoc = $_GET['truongLoc'] ?? '';
        try {
            $ketQuaBC = $ctrlBaoCao->taoBaoCao($loaiBC, $selectedKyThi, $truongLoc);
        } catch (Throwable $e) {
            $ketQuaBC = ['tieuDe' => $dsLoaiBC[$loaiBC], 'headers' => [], 'rows' => []];
            $branchLoadError = 'Không thể tạo báo cáo thống kê. Vui lòng thử lại.';
        }
    ?>
        <div class="m5-panel">
            <div class="m5-panel-head">
                <h3>Tiêu chí lọc &amp; Kết quả thống kê</h3>
            </div>
            <?php if ($branchLoadError): ?><div class="m5-alert m5-alert-error"><?= htmlspecialchars($branchLoadError) ?></div><?php endif; ?>

            <form method="GET" class="m5-filter-row no-print">
                <input type="hidden" name="uc" value="bao-cao">
                <div class="m5-field">
                    <label>Loại báo cáo thống kê</label>
                    <select name="loaiBaoCao" class="m5-select" style="min-width:340px;">
                        <?php foreach ($dsLoaiBC as $k => $label): ?>
                            <option value="<?= htmlspecialchars($k) ?>" <?= $k === $loaiBC ? 'selected' : '' ?>>
                                <?= htmlspecialchars($label) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <div class="m5-field">
                    <label>Kỳ thi</label>
                    <select name="maKyThi" class="m5-select">
                        <?php foreach ($dsKyThi as $kt): ?>
                            <option value="<?= htmlspecialchars($kt['maKyThi']) ?>" <?= $kt['maKyThi'] === $selectedKyThi ? 'selected' : '' ?>>
                                <?= htmlspecialchars($formatKyThiLabel($kt)) ?>
                            </option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <?php if ($loaiBC !== 'BC_PHO_DIEM_MON_THI'): ?>
                    <div class="m5-field">
                        <label>Trường THPT (Bỏ qua = Tất cả)</label>
                        <select name="truongLoc" class="m5-select">
                            <option value="">-- Toàn bộ các trường THPT --</option>
                            <?php foreach ($dsTruongTHPT as $tr): ?>
                                <option value="<?= htmlspecialchars($tr['maTruongTHPT']) ?>" <?= $tr['maTruongTHPT'] === $truongLoc ? 'selected' : '' ?>>
                                    <?= htmlspecialchars($tr['tenTruong']) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                <?php endif; ?>
                <button type="submit" class="m5-btn m5-btn-primary">Xuất báo cáo</button>
            </form>

            <?php if (empty($ketQuaBC['rows'])): ?>
                <div class="m5-alert m5-alert-warn">Không tìm thấy dữ liệu thống kê phù hợp với tiêu chí lọc đã chọn. Vui lòng thay đổi tiêu chí lọc.</div>
            <?php else: ?>
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:14px; flex-wrap:wrap; gap:10px;">
                    <strong style="color:#0f172a;"><?= htmlspecialchars($ketQuaBC['tieuDe']) ?></strong>
                    <div style="display:flex; gap:8px;" class="no-print">
                        <form method="POST">
                            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
                            <input type="hidden" name="uc" value="bao-cao">
                            <input type="hidden" name="maKyThi" value="<?= htmlspecialchars($selectedKyThi) ?>">
                            <input type="hidden" name="loaiBaoCao" value="<?= htmlspecialchars($loaiBC) ?>">
                            <input type="hidden" name="truongLoc" value="<?= htmlspecialchars($truongLoc) ?>">
                            <input type="hidden" name="action" value="tai_bao_cao_csv">
                            <button type="submit" class="m5-btn m5-btn-success">Tải báo cáo (.CSV)</button>
                        </form>
                        <button type="button" onclick="window.print()" class="m5-btn m5-btn-secondary">In / Xuất PDF</button>
                    </div>
                </div>

                <div class="m5-table-wrap">
                    <table class="m5-table">
                        <thead>
                            <tr>
                                <th>STT</th>
                                <?php foreach ($ketQuaBC['headers'] as $h): ?>
                                    <th><?= htmlspecialchars($h) ?></th>
                                <?php endforeach; ?>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($ketQuaBC['rows'] as $i => $r): ?>
                                <tr>
                                    <td><?= $i + 1 ?></td>
                                    <?php foreach ($r as $val): ?>
                                        <td><?= htmlspecialchars((string)$val) ?></td>
                                    <?php endforeach; ?>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </div>
    <?php endif; ?>
<?php endif; ?>

<?php require __DIR__ . '/../../includes/footer.php'; ?>
