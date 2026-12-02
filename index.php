<?php $currentPage='dashboard'; $pageTitle='Dashboard'; require 'includes/header.php'; ?>
<div class="page-heading">
<div>
<h1>Tổng quan hệ thống</h1>
<p>Chào mừng bạn đến với cổng quản lý tuyển sinh. Theo dõi tình hình kỳ tuyển sinh tại đây.</p>
</div>
<span class="pill pill-blue">● Kỳ thi tuyển sinh vào lớp 10</span>
</div>
<div class="stats-grid">
  <div class="stat-card">
<div class="stat-top">
<span>Tổng thí sinh</span>
<span class="stat-icon blue">👥</span>
</div>
<strong class="stat-value">—</strong>
<small>Thí sinh trong hệ thống</small>
</div>
<div class="stat-card">
<div class="stat-top">
<span>Hồ sơ đã tiếp nhận</span>
<span class="stat-icon green">📄</span>
</div>
<strong class="stat-value">—</strong>
<small>Hồ sơ hợp lệ</small>
</div>
<div class="stat-card">
<div class="stat-top">
<span>Đã hoàn thành chấm</span>
<span class="stat-icon orange">✍</span>
</div>
<strong class="stat-value">—</strong>
<small>Bài thi đã thống nhất điểm</small>
</div>
<div class="stat-card">
<div class="stat-top">
<span>Kết quả tuyển sinh</span>
<span class="stat-icon purple">🎯</span>
</div>
<strong class="stat-value">—</strong>
<small>Kết quả đã xử lý</small>
</div>
</div>
<div class="content-grid">
  <div class="panel">
<div class="panel-header">
<div>
<h2>Tiến độ nghiệp vụ</h2>
<p>Trạng thái các giai đoạn tuyển sinh</p>
</div>
<span class="pill pill-gray">Tiến độ kỳ thi</span>
</div>
    <div class="progress-list">
<div class="progress-item">
<div class="progress-label">
<span>1. Hồ sơ & nguyện vọng</span>
<b>—</b>
</div>
<div class="progress-track">
<div class="progress-bar blue-bar" style="width:0%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>2. Tổ chức kỳ thi</span>
<b>—</b>
</div>
<div class="progress-track">
<div class="progress-bar teal-bar" style="width:0%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>3. Công tác chấm thi</span>
<b>—</b>
</div>
<div class="progress-track">
<div class="progress-bar orange-bar" style="width:0%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>4. Điểm & phúc khảo</span>
<b>—</b>
</div>
<div class="progress-track">
<div class="progress-bar purple-bar" style="width:0%">
</div>
</div>
</div>
<div class="progress-item">
<div class="progress-label">
<span>5. Tuyển sinh & báo cáo</span>
<b>—</b>
</div>
<div class="progress-track">
<div class="progress-bar green-bar" style="width:0%">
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
<b><?= htmlspecialchars(match ($_SESSION['vaiTro'] ?? '') { 'VT_SO' => 'Phân bổ chỉ tiêu', 'VT_THCS' => 'Lập hồ sơ dự thi', default => 'Hồ sơ & Nguyện vọng' }) ?></b>
<small><?= htmlspecialchars(match ($_SESSION['vaiTro'] ?? '') { 'VT_SO' => 'Quản lý chỉ tiêu tuyển sinh cấp Sở', 'VT_THCS' => 'Tiếp nhận hồ sơ và cấp tài khoản thí sinh', default => 'Đăng ký và điều chỉnh nguyện vọng' }) ?></small>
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
<b>Lưu ý</b>
<p>Dashboard hiện là giao diện khung. Các số liệu sẽ được nối với cơ sở dữ liệu khi tích hợp module.</p>
</div>
</div>
<?php require 'includes/footer.php'; ?>
