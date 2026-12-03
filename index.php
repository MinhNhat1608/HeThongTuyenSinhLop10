<?php $currentPage='dashboard'; $pageTitle='Dashboard'; require 'includes/header.php';
$dashExamId = trim((string)($_GET['maKyThi'] ?? ($activeExamId ?? '')));
$dashExams = [];
$dashExamLabel = $examName;
$statThiSinh = '—';
$statHoSo = '—';
$statDaCham = '—';
$statKetQua = '—';
$pctM1 = 0; $pctM2 = 0; $pctM3 = 0; $pctM4 = 0; $pctM5 = 0;
try {
    $pdoDash = getDatabaseConnection();
    $dashExams = $pdoDash->query("SELECT maKyThi, tenKyThi, trangThai FROM KY_THI ORDER BY ngayBatDau DESC, maKyThi DESC")->fetchAll();
    if ($dashExams && ($dashExamId === '' || !in_array($dashExamId, array_column($dashExams, 'maKyThi'), true))) {
        $dashExamId = $dashExams[0]['maKyThi'];
    }
    foreach ($dashExams as $ex) {
        if ($ex['maKyThi'] === $dashExamId) {
            $dashExamLabel = $ex['tenKyThi'] . ' (' . $ex['trangThai'] . ')';
            break;
        }
    }
    if ($dashExamId !== '') {
        $stHS = $pdoDash->prepare("SELECT COUNT(*) FROM HO_SO_DU_THI WHERE maKyThi = ?");
        $stHS->execute([$dashExamId]);
        $tongHoSo = (int)$stHS->fetchColumn();

        $stHSDuyet = $pdoDash->prepare("SELECT COUNT(*) FROM HO_SO_DU_THI WHERE maKyThi = ? AND trangThai = 'Đã duyệt'");
        $stHSDuyet->execute([$dashExamId]);
        $hoSoDuyet = (int)$stHSDuyet->fetchColumn();

        $stNV = $pdoDash->prepare("SELECT COUNT(DISTINCT nv.maHoSo) FROM NGUYEN_VONG nv JOIN HO_SO_DU_THI hs ON hs.maHoSo = nv.maHoSo WHERE hs.maKyThi = ? AND nv.trangThai = 'Đã xác nhận'");
        $stNV->execute([$dashExamId]);
        $coNguyenVong = (int)$stNV->fetchColumn();

        $stPB = $pdoDash->prepare("SELECT COUNT(*) FROM PHAN_BO_THI_SINH pb JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo WHERE hs.maKyThi = ?");
        $stPB->execute([$dashExamId]);
        $daPhanBo = (int)$stPB->fetchColumn();

        $stBT = $pdoDash->prepare("SELECT COUNT(*), SUM(CASE WHEN bt.maPhach IS NOT NULL AND bt.maPhach <> '' THEN 1 ELSE 0 END) FROM BAI_THI bt JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo WHERE hs.maKyThi = ?");
        $stBT->execute([$dashExamId]);
        $btRow = $stBT->fetch(PDO::FETCH_NUM);
        $tongBai = (int)($btRow[0] ?? 0);
        $daPhach = (int)($btRow[1] ?? 0);

        $stDT = $pdoDash->prepare("SELECT COUNT(*), SUM(CASE WHEN dt.trangThai = 'Đã chốt' THEN 1 ELSE 0 END) FROM DIEM_THI dt JOIN BAI_THI bt ON bt.maBaiThi = dt.maBaiThi JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo WHERE hs.maKyThi = ?");
        $stDT->execute([$dashExamId]);
        $dtRow = $stDT->fetch(PDO::FETCH_NUM);
        $daNhapDiem = (int)($dtRow[0] ?? 0);
        $daChotDiem = (int)($dtRow[1] ?? 0);

        $stKQ = $pdoDash->prepare("SELECT COUNT(*) FROM KET_QUA_XET_TUYEN kq JOIN HO_SO_DU_THI hs ON hs.maHoSo = kq.maHoSo WHERE hs.maKyThi = ? AND kq.trangThai = 'Đã phê duyệt'");
        $stKQ->execute([$dashExamId]);
        $kqDuyet = (int)$stKQ->fetchColumn();

        $statThiSinh = (string)$tongHoSo;
        $statHoSo = (string)$hoSoDuyet;
        $statDaCham = (string)$daChotDiem;
        $statKetQua = (string)$kqDuyet;

        $pctM1 = $hoSoDuyet > 0 ? (int)round(($coNguyenVong / $hoSoDuyet) * 100) : 0;
        $pctM2 = $hoSoDuyet > 0 ? (int)round(($daPhanBo / $hoSoDuyet) * 100) : 0;
        $pctM3 = $tongBai > 0 ? (int)round(($daPhach / $tongBai) * 100) : 0;
        $pctM4 = $tongBai > 0 ? (int)round(($daChotDiem / $tongBai) * 100) : 0;
        $pctM5 = $hoSoDuyet > 0 ? (int)round(($kqDuyet / $hoSoDuyet) * 100) : 0;
    }
} catch (Throwable $e) {
}
?>
<div class="page-heading">
<div>
<h1>Tổng quan hệ thống</h1>
<p>Chào mừng bạn đến với cổng quản lý tuyển sinh. Theo dõi tình hình kỳ tuyển sinh đồng bộ 5 module tại đây.</p>
</div>
<form method="get" style="display:flex;gap:8px;align-items:center;flex-wrap:wrap">
<?php if ($dashExams): ?>
<select name="maKyThi" onchange="this.form.submit()" style="padding:7px 12px;border:1px solid var(--border);border-radius:999px;background:#fff;font:inherit;font-size:13px;font-weight:600;color:var(--navy)">
<?php foreach ($dashExams as $ex): ?>
<option value="<?= htmlspecialchars($ex['maKyThi']) ?>" <?= $ex['maKyThi'] === $dashExamId ? 'selected' : '' ?>>
<?= htmlspecialchars($ex['tenKyThi']) ?> (<?= htmlspecialchars($ex['trangThai']) ?>)
</option>
<?php endforeach; ?>
</select>
<?php else: ?>
<span class="pill pill-blue">● <?= htmlspecialchars($dashExamLabel) ?></span>
<?php endif; ?>
</form>
</div>
<div class="stats-grid">
  <div class="stat-card">
<div class="stat-top">
<span>Thí sinh dự thi</span>
<span class="stat-icon blue">👥</span>
</div>
<strong class="stat-value"><?= htmlspecialchars($statThiSinh) ?></strong>
<small>Thí sinh trong kỳ thi đang chọn</small>
</div>
<div class="stat-card">
<div class="stat-top">
<span>Hồ sơ đã duyệt</span>
<span class="stat-icon green">📄</span>
</div>
<strong class="stat-value"><?= htmlspecialchars($statHoSo) ?></strong>
<small>Hồ sơ đủ điều kiện dự thi</small>
</div>
<div class="stat-card">
<div class="stat-top">
<span>Bài thi đã chốt điểm</span>
<span class="stat-icon orange">✍</span>
</div>
<strong class="stat-value"><?= htmlspecialchars($statDaCham) ?></strong>
<small>Bài thi đã hoàn tất chấm &amp; chốt</small>
</div>
<div class="stat-card">
<div class="stat-top">
<span>Kết quả đã phê duyệt</span>
<span class="stat-icon purple">🎯</span>
</div>
<strong class="stat-value"><?= htmlspecialchars($statKetQua) ?></strong>
<small>Hồ sơ đã công bố kết quả</small>
</div>
</div>
<div class="content-grid">
  <div class="panel">
<div class="panel-header">
<div>
<h2>Tiến độ nghiệp vụ</h2>
<p>Trạng thái đồng bộ 5 giai đoạn tuyển sinh</p>
</div>
<span class="pill pill-gray"><?= htmlspecialchars($dashExamId ?: 'Tiến độ kỳ thi') ?></span>
</div>
    <div class="progress-list">
<div class="progress-item">
<div class="progress-label">
<span>1. Hồ sơ &amp; nguyện vọng</span>
<b><?= $pctM1 ?>%</b>
</div>
<div class="progress-track">
<div class="progress-bar blue-bar" style="width:<?= $pctM1 ?>%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>2. Tổ chức kỳ thi (Phân bổ SBD)</span>
<b><?= $pctM2 ?>%</b>
</div>
<div class="progress-track">
<div class="progress-bar teal-bar" style="width:<?= $pctM2 ?>%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>3. Công tác chấm thi (Làm phách)</span>
<b><?= $pctM3 ?>%</b>
</div>
<div class="progress-track">
<div class="progress-bar orange-bar" style="width:<?= $pctM3 ?>%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>4. Điểm &amp; phúc khảo (Chốt điểm)</span>
<b><?= $pctM4 ?>%</b>
</div>
<div class="progress-track">
<div class="progress-bar purple-bar" style="width:<?= $pctM4 ?>%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>5. Tuyển sinh &amp; báo cáo (Phê duyệt)</span>
<b><?= $pctM5 ?>%</b>
</div>
<div class="progress-track">
<div class="progress-bar green-bar" style="width:<?= $pctM5 ?>%">
</div>
</div>
</div>
</div>
  </div>
<div class="panel">
<div class="panel-header">
<div>
<h2>Truy cập nhanh</h2>
<p>Đi đến các chức năng chính</p>
</div>
</div>
<div class="quick-links">
<?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_THCS', 'VT_TS'], true)): ?>
<a href="modules/module1/index.php">
<span>📋</span>
<div>
<b>Hồ sơ & Nguyện vọng</b>
<small>Hồ sơ thí sinh, đăng ký NV</small>
</div>
<span class="arrow">→</span>
</a>
<?php endif; ?>
<?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>
<a href="modules/module2/index.php">
<span>🏫</span>
<div>
<b>Tổ chức kỳ thi</b>
<small>Điểm thi, phòng thi, phân công</small>
</div>
<span class="arrow">→</span>
</a>
<a href="modules/module3/index.php">
<span>📝</span>
<div>
<b>Công tác chấm thi</b>
<small>Phách, mã bì, hội đồng chấm</small>
</div>
<span class="arrow">→</span>
</a>
<?php endif; ?>
<?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_HDT', 'VT_HDPK'], true)): ?>
<a href="modules/module4/index.php">
<span>📊</span>
<div>
<b>Điểm & Phúc khảo</b>
<small>Nhập điểm, tra cứu, phúc khảo</small>
</div>
<span class="arrow">→</span>
</a>
<?php endif; ?>
<?php if (($_SESSION['vaiTro'] ?? '') === 'VT_TS'): ?>
<a href="modules/module4/index.php">
<span>🔎</span>
<div>
<b>Tra cứu điểm thi</b>
<small>Xem điểm thi và kết quả tuyển sinh</small>
</div>
<span class="arrow">→</span>
</a>
<?php endif; ?>
<?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_THPT'], true)): ?>
<a href="modules/module5/index.php">
<span>🎯</span>
<div>
<b>Tuyển sinh & Báo cáo</b>
<small>Trúng tuyển, nhập học, thống kê</small>
</div>
<span class="arrow">→</span>
</a>
<?php endif; ?>
</div>
</div>
</div>
<div class="panel notice-panel">
<div class="notice-icon">ℹ</div>
<div>
<b>Đồng bộ dữ liệu 5 Module</b>
<p>Toàn bộ số liệu được truy xuất trực tiếp theo từng kỳ thi trong CSDL <code>tuyen_sinh_10</code> (KT2025 đã hoàn tất, KT2026 sẵn sàng xét tuyển, KT2027 đang mở tổ chức thi &amp; chấm thi).</p>
</div>
</div>
<?php require 'includes/footer.php'; ?>
