<?php
require_once __DIR__ . '/includes/config.php';

$currentPage = 'dashboard';
$pageTitle = 'Dashboard';
$dashboardError = null;
$examList = [];
$dashboardExam = null;
$dashboardMetrics = [
    'profiles' => 0, 'approvedProfiles' => 0, 'confirmedPreferences' => 0,
    'assignedProfiles' => 0, 'scheduledSubjects' => 0, 'examPapers' => 0,
    'finalizedScores' => 0, 'results' => 0, 'approvedResults' => 0,
    'admitted' => 0, 'enrollmentConfirmations' => 0, 'receivedLists' => 0,
];

try {
    $dashboardDb = getDatabaseConnection();
    $examList = $dashboardDb->query("
        SELECT maKyThi, tenKyThi, ngayBatDau, ngayKetThuc,
               YEAR(ngayBatDau) AS namTuyenSinh
        FROM KY_THI
        ORDER BY CASE
                     WHEN DATE(ngayBatDau) >= CURRENT_DATE THEN 0
                     WHEN trangThai IN ('Đang xét tuyển', 'Đang diễn ra', 'Đang mở')
                          AND DATE(COALESCE(ngayKetThuc, ngayBatDau)) >= CURRENT_DATE THEN 1
                     WHEN trangThai IN ('Đang xét tuyển', 'Đang diễn ra', 'Đang mở') THEN 2
                     ELSE 3
                 END,
                 CASE WHEN DATE(ngayBatDau) >= CURRENT_DATE THEN ngayBatDau END ASC,
                 ngayBatDau DESC, maKyThi DESC
    ")->fetchAll();

    $requestedExam = (string)($_GET['maKyThi'] ?? $activeExamId ?? '');
    foreach ($examList as $examRow) {
        if ($examRow['maKyThi'] === $requestedExam) {
            $dashboardExam = $examRow;
            break;
        }
    }
    if (!$dashboardExam && $examList) {
        $dashboardExam = $examList[0];
    }

    if ($dashboardExam) {
        $examId = $dashboardExam['maKyThi'];
        $stmt = $dashboardDb->prepare("
            SELECT COUNT(*) AS total,
                   COALESCE(SUM(trangThai = 'Đã duyệt'), 0) AS approved
            FROM HO_SO_DU_THI
            WHERE maKyThi = ?
        ");
        $stmt->execute([$examId]);
        $row = $stmt->fetch();
        $dashboardMetrics['profiles'] = (int)$row['total'];
        $dashboardMetrics['approvedProfiles'] = (int)$row['approved'];

        $stmt = $dashboardDb->prepare("
            SELECT COUNT(DISTINCT nv.maHoSo)
            FROM NGUYEN_VONG nv
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = nv.maHoSo
            WHERE hs.maKyThi = ? AND nv.trangThai = 'Đã xác nhận'
        ");
        $stmt->execute([$examId]);
        $dashboardMetrics['confirmedPreferences'] = (int)$stmt->fetchColumn();

        $stmt = $dashboardDb->prepare("
            SELECT COUNT(DISTINCT pb.maHoSo)
            FROM PHAN_BO_THI_SINH pb
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
            WHERE hs.maKyThi = ?
        ");
        $stmt->execute([$examId]);
        $dashboardMetrics['assignedProfiles'] = (int)$stmt->fetchColumn();

        $stmt = $dashboardDb->prepare("SELECT COUNT(DISTINCT maMon) FROM CA_THI WHERE maKyThi = ? AND maMon IS NOT NULL");
        $stmt->execute([$examId]);
        $dashboardMetrics['scheduledSubjects'] = (int)$stmt->fetchColumn();

        $stmt = $dashboardDb->prepare("
            SELECT COUNT(DISTINCT bt.maBaiThi) AS papers,
                   COUNT(DISTINCT CASE WHEN dt.trangThai = 'Đã chốt' THEN dt.maDiemThi END) AS finalized
            FROM HO_SO_DU_THI hs
            JOIN PHAN_BO_THI_SINH pb ON pb.maHoSo = hs.maHoSo
            JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo
            LEFT JOIN DIEM_THI dt ON dt.maBaiThi = bt.maBaiThi
            WHERE hs.maKyThi = ?
        ");
        $stmt->execute([$examId]);
        $row = $stmt->fetch();
        $dashboardMetrics['examPapers'] = (int)$row['papers'];
        $dashboardMetrics['finalizedScores'] = (int)$row['finalized'];

        $stmt = $dashboardDb->prepare("
            SELECT COUNT(*) AS total,
                   COALESCE(SUM(kq.trangThai = 'Đã phê duyệt'), 0) AS approved,
                   COALESCE(SUM(kq.trangThai = 'Đã phê duyệt' AND kq.ketQua = 'Trúng tuyển'), 0) AS admitted
            FROM KET_QUA_XET_TUYEN kq
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = kq.maHoSo
            WHERE hs.maKyThi = ?
        ");
        $stmt->execute([$examId]);
        $row = $stmt->fetch();
        $dashboardMetrics['results'] = (int)$row['total'];
        $dashboardMetrics['approvedResults'] = (int)$row['approved'];
        $dashboardMetrics['admitted'] = (int)$row['admitted'];

        $stmt = $dashboardDb->prepare("
            SELECT COUNT(DISTINCT xn.maXacNhan)
            FROM XAC_NHAN_NHAP_HOC xn
            JOIN HO_SO_NHAP_HOC hsnh ON hsnh.maHoSoNhapHoc = xn.maHoSoNhapHoc
            JOIN KET_QUA_XET_TUYEN kq ON kq.maKetQua = hsnh.maKetQua
            JOIN HO_SO_DU_THI hs ON hs.maHoSo = kq.maHoSo
            WHERE hs.maKyThi = ? AND kq.trangThai = 'Đã phê duyệt'
        ");
        $stmt->execute([$examId]);
        $dashboardMetrics['enrollmentConfirmations'] = (int)$stmt->fetchColumn();

        $stmt = $dashboardDb->prepare("SELECT COUNT(*) FROM DANH_SACH_TRUNG_TUYEN WHERE maKyThi = ?");
        $stmt->execute([$examId]);
        $dashboardMetrics['receivedLists'] = (int)$stmt->fetchColumn();
    }
} catch (Throwable $e) {
    $dashboardError = 'Không thể tải số liệu Dashboard từ cơ sở dữ liệu. Hãy kiểm tra kết nối MySQL và schema chung.';
}

if ($dashboardExam) {
    $examName = $examLabel($dashboardExam);
}
$dashboardName = trim((string)($_SESSION['hoTen'] ?? ''));
$currentHour = (int)date('G');
$dashboardGreeting = $currentHour < 11 ? 'Chào buổi sáng' : ($currentHour < 18 ? 'Chào buổi chiều' : 'Chào buổi tối');
$expectedScores = $dashboardMetrics['approvedProfiles'] * $dashboardMetrics['scheduledSubjects'];
$percent = static function (int $done, int $total): int {
    return $total > 0 ? max(0, min(100, (int)round($done * 100 / $total))) : 0;
};
$progressStages = [
    ['label' => '1. Hồ sơ & nguyện vọng', 'done' => $dashboardMetrics['confirmedPreferences'], 'total' => $dashboardMetrics['approvedProfiles'], 'color' => 'blue-bar'],
    ['label' => '2. Tổ chức kỳ thi', 'done' => $dashboardMetrics['assignedProfiles'], 'total' => $dashboardMetrics['approvedProfiles'], 'color' => 'teal-bar'],
    ['label' => '3. Công tác chấm thi', 'done' => $dashboardMetrics['examPapers'], 'total' => $expectedScores, 'color' => 'orange-bar'],
    ['label' => '4. Điểm & phúc khảo', 'done' => $dashboardMetrics['finalizedScores'], 'total' => $expectedScores, 'color' => 'purple-bar'],
    ['label' => '5. Tuyển sinh & báo cáo', 'done' => $dashboardMetrics['approvedResults'], 'total' => $dashboardMetrics['approvedProfiles'], 'color' => 'green-bar'],
];
require __DIR__ . '/includes/header.php';
?>
<section class="dashboard-welcome">
    <div class="dashboard-welcome-copy">
        <span class="dashboard-kicker"><span aria-hidden="true">✦</span> CỔNG TUYỂN SINH LỚP 10 TP.HCM</span>
        <h1><?= htmlspecialchars($dashboardGreeting) ?><?= $dashboardName !== '' ? ', ' . htmlspecialchars($dashboardName) : '' ?>!</h1>
        <p>Các bước tuyển sinh được gom lại tại đây để bạn tiện theo dõi.</p>
        <span class="dashboard-welcome-note"><span aria-hidden="true">✓</span> Số liệu theo hồ sơ và nghiệp vụ đã cập nhật</span>
    </div>
    <div class="dashboard-welcome-art" aria-hidden="true"><span class="welcome-spark spark-one">✦</span><span class="welcome-spark spark-two">✧</span><span class="welcome-cap">🎓</span><span class="welcome-orbit orbit-one"></span><span class="welcome-orbit orbit-two"></span></div>
    <div class="dashboard-exam-card">
        <span class="dashboard-exam-label"><span aria-hidden="true">🗓️</span> KỲ THI ĐANG XEM</span>
        <?php if ($dashboardExam): ?>
            <form method="get" class="dashboard-exam-filter">
                <label class="visually-hidden" for="dashboardExam">Chọn kỳ tuyển sinh</label>
                <select id="dashboardExam" name="maKyThi" onchange="this.form.submit()">
                    <?php foreach ($examList as $examRow): ?>
                        <option value="<?= htmlspecialchars($examRow['maKyThi']) ?>" <?= $examRow['maKyThi'] === $dashboardExam['maKyThi'] ? 'selected' : '' ?>>
                            <?= htmlspecialchars($examLabel($examRow, true)) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </form>
            <small>Chọn kỳ thi để xem số liệu tương ứng</small>
        <?php else: ?>
            <strong>Chưa có kỳ thi</strong>
            <small>Tạo kỳ thi để bắt đầu theo dõi</small>
        <?php endif; ?>
    </div>
</section>
<?php if ($dashboardError): ?>
    <div class="dashboard-alert"><?= htmlspecialchars($dashboardError) ?></div>
<?php elseif (!$dashboardExam): ?>
    <div class="dashboard-alert">Chưa có kỳ thi trong cơ sở dữ liệu. Hãy tạo kỳ thi ở Module 2 để bắt đầu theo dõi.</div>
<?php endif; ?>
<div class="dashboard-section-heading"><div><span class="dashboard-section-kicker">BỨC TRANH CHUNG</span><h2>Tiến độ tuyển sinh</h2><p>Nhìn nhanh tình hình của kỳ thi đang chọn.</p></div><span class="dashboard-section-star" aria-hidden="true">✦</span></div>
<div class="stats-grid dashboard-stats-grid">
    <div class="stat-card dashboard-stat-card dashboard-stat-violet">
        <div class="stat-top"><span>Hồ sơ dự thi</span><span class="stat-icon blue">👥</span></div>
        <strong class="stat-value"><?= number_format($dashboardMetrics['profiles']) ?></strong>
        <small><?= number_format($dashboardMetrics['approvedProfiles']) ?> hồ sơ đã duyệt</small>
    </div>
    <div class="stat-card dashboard-stat-card dashboard-stat-peach">
        <div class="stat-top"><span>Điểm thi đã chốt</span><span class="stat-icon orange">✍</span></div>
        <strong class="stat-value"><?= number_format($dashboardMetrics['finalizedScores']) ?> / <?= number_format($expectedScores) ?></strong>
        <small><?= number_format($dashboardMetrics['examPapers']) ?> bài thi đã tạo · <?= number_format($dashboardMetrics['scheduledSubjects']) ?> môn trong lịch</small>
    </div>
    <div class="stat-card dashboard-stat-card dashboard-stat-lilac">
        <div class="stat-top"><span>Trúng tuyển chính thức</span><span class="stat-icon purple">🎯</span></div>
        <strong class="stat-value"><?= number_format($dashboardMetrics['admitted']) ?></strong>
        <small><?= number_format($dashboardMetrics['approvedResults']) ?> / <?= number_format($dashboardMetrics['results']) ?> kết quả đã duyệt</small>
    </div>
    <div class="stat-card dashboard-stat-card dashboard-stat-mint">
        <div class="stat-top"><span>Đã xác nhận nhập học</span><span class="stat-icon green">🎓</span></div>
        <strong class="stat-value"><?= number_format($dashboardMetrics['enrollmentConfirmations']) ?></strong>
        <small><?= number_format($dashboardMetrics['receivedLists']) ?> danh sách trúng tuyển đã phát hành</small>
    </div>
</div>
<div class="content-grid">
    <div class="panel dashboard-panel dashboard-progress-panel">
        <div class="panel-header">
            <div><h2>Các chặng trong kỳ tuyển sinh</h2><p>Theo dõi từng bước từ hồ sơ đến nhập học.</p></div>
            <span class="pill pill-blue">5 chặng</span>
        </div>
        <div class="progress-list">
            <?php foreach ($progressStages as $stage):
                $stagePercent = $percent((int)$stage['done'], (int)$stage['total']);
                $stageText = $stage['total'] > 0
                    ? number_format((int)$stage['done']) . ' / ' . number_format((int)$stage['total']) . ' · ' . $stagePercent . '%'
                    : 'Chưa có dữ liệu';
            ?>
                <div class="progress-item dashboard-stage">
                    <div class="progress-label"><span><?= htmlspecialchars($stage['label']) ?></span><b><?= htmlspecialchars($stageText) ?></b></div>
                    <div class="progress-track"><div class="progress-bar <?= htmlspecialchars($stage['color']) ?>" style="width:<?= $stagePercent ?>%"></div></div>
                </div>
            <?php endforeach; ?>
        </div>
    </div>
    <div class="panel dashboard-panel dashboard-quick-panel">
        <div class="panel-header"><div><h2>Bắt đầu công việc</h2><p>Đi thẳng đến khu vực bạn thường dùng.</p></div><span class="quick-panel-spark" aria-hidden="true">✦</span></div>
        <div class="quick-links">
            <?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_THCS', 'VT_TS'], true)): ?>
                <a href="modules/module1/index.php"><span>📋</span><div><b>Hồ sơ & Nguyện vọng</b><small>Hồ sơ thí sinh, đăng ký nguyện vọng</small></div><span class="arrow">→</span></a>
            <?php endif; ?>
            <?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>
                <a href="modules/module2/index.php"><span>🏫</span><div><b>Tổ chức kỳ thi</b><small>Địa điểm, phòng thi, phân công</small></div><span class="arrow">→</span></a>
                <a href="modules/module3/index.php"><span>📝</span><div><b>Công tác chấm thi</b><small>Phách, túi bài, hội đồng chấm</small></div><span class="arrow">→</span></a>
            <?php endif; ?>
            <?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_HDT', 'VT_HDPK'], true)): ?>
                <a href="modules/module4/index.php"><span>📊</span><div><b>Điểm & Phúc khảo</b><small>Nhập điểm, tra cứu, phúc khảo</small></div><span class="arrow">→</span></a>
            <?php elseif (($_SESSION['vaiTro'] ?? '') === 'VT_TS'): ?>
                <a href="modules/module4/index.php"><span>🔎</span><div><b>Tra cứu điểm thi</b><small>Xem điểm thi và kết quả tuyển sinh</small></div><span class="arrow">→</span></a>
            <?php endif; ?>
            <?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_THPT'], true)): ?>
                <a href="modules/module5/index.php"><span>🎯</span><div><b>Tuyển sinh & Báo cáo</b><small>Kết quả tuyển sinh và nhập học</small></div><span class="arrow">→</span></a>
            <?php endif; ?>
        </div>
    </div>
</div>
<?php if (!$dashboardError && $dashboardExam): ?>
<?php endif; ?>
<?php require __DIR__ . '/includes/footer.php'; ?>
