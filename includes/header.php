<?php require_once __DIR__ . '/config.php'; ?>
<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
  <title>
<?= htmlspecialchars($pageTitle ?? 'Dashboard') ?> | <?= htmlspecialchars($siteName) ?>
</title>
  <link rel="stylesheet" href="<?= $baseUrl ?>assets/css/theme.css?v=<?= filemtime(__DIR__ . '/../assets/css/theme.css') ?>">
</head>
<body>
<div class="app-shell">
  <aside class="sidebar" id="sidebar">
    <div class="brand">
<div class="brand-mark">🎓</div>
<div>
<strong>TUYỂN SINH 10 TP.HCM</strong>
<small>Cổng quản lý tuyển sinh thành phố</small>
</div>
</div>
    <?php if (isset($_SESSION['maNguoiDung'])): ?>
    <div class="sidebar-label">TỔNG QUAN</div>
<a class="nav-link <?= $currentPage==='dashboard'?'active':'' ?>" href="<?= $baseUrl ?>index.php">
<span class="nav-icon">⌂</span>Dashboard</a>
<div class="sidebar-label">NGHIỆP VỤ</div>
<?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_THCS', 'VT_TS'], true)): ?>
<a class="nav-link <?= $currentPage==='module1'?'active':'' ?>" href="<?= $baseUrl ?>modules/module1/index.php">
<span class="nav-icon">📋</span>Hồ sơ & Nguyện vọng</a>
<?php endif; ?>
<?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>
<a class="nav-link <?= $currentPage==='module2'?'active':'' ?>" href="<?= $baseUrl ?>modules/module2/index.php">
<span class="nav-icon">🏫</span>Tổ chức kỳ thi</a>
<a class="nav-link <?= $currentPage==='module3'?'active':'' ?>" href="<?= $baseUrl ?>modules/module3/index.php">
<span class="nav-icon">📝</span>Công tác chấm thi</a>
<?php endif; ?>
<?php if (in_array($_SESSION['vaiTro'] ?? '', ['VT_SO', 'VT_HDT', 'VT_HDPK'], true)): ?>
<a class="nav-link <?= $currentPage==='module4'?'active':'' ?>" href="<?= $baseUrl ?>modules/module4/index.php">
<span class="nav-icon">📊</span>Điểm & Phúc khảo</a>
<?php endif; ?>
<?php if (($_SESSION['vaiTro'] ?? '') === 'VT_TS'): ?>
<a class="nav-link <?= $currentPage==='module4'?'active':'' ?>" href="<?= $baseUrl ?>modules/module4/index.php">
<span class="nav-icon">🔎</span>Tra cứu điểm thi</a>
<?php endif; ?>
<?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>
<a class="nav-link <?= $currentPage==='module5'?'active':'' ?>" href="<?= $baseUrl ?>modules/module5/index.php">
<span class="nav-icon">🎯</span>Tuyển sinh & Báo cáo</a>
<?php elseif (($_SESSION['vaiTro'] ?? '') === 'VT_THPT'): ?>
<a class="nav-link <?= $currentPage === 'module5' && ($_GET['uc'] ?? '') === 'tiep-nhan' ? 'active' : '' ?>" href="<?= $baseUrl ?>modules/module5/index.php?uc=tiep-nhan">
<span class="nav-icon">📥</span>Tiếp nhận danh sách trúng tuyển</a>
<a class="nav-link <?= $currentPage === 'module5' && ($_GET['uc'] ?? '') === 'nhap-hoc' ? 'active' : '' ?>" href="<?= $baseUrl ?>modules/module5/index.php?uc=nhap-hoc">
<span class="nav-icon">🎓</span>Xác nhận nhập học</a>
<?php endif; ?>
    <?php else: ?>
    <div class="sidebar-label">TÀI KHOẢN</div>
    <a class="nav-link" href="<?= $baseUrl ?>login.php"><span class="nav-icon">↪</span>Đăng nhập</a>
    <a class="nav-link" href="<?= $baseUrl ?>account.php"><span class="nav-icon">＋</span>Đăng ký thí sinh</a>
    <?php endif; ?>
    <?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>
    <div class="sidebar-label">QUẢN TRỊ</div>
    <a class="nav-link <?= $currentPage==='account'?'active':'' ?>" href="<?= $baseUrl ?>account.php"><span class="nav-icon">👤</span>Quản lý tài khoản</a>
    <?php endif; ?>
<div class="sidebar-bottom">
<div class="system-status">
<span class="status-dot">
</span> Hệ thống hoạt động</div>
<small>© <?= date('Y') ?> · Nhóm Một Nhà</small>
</div>
</aside>
  <main class="main-area">
    <header class="topbar">
<div class="topbar-left">
<button class="icon-btn menu-toggle" id="menuToggle" aria-label="Mở menu">☰</button>
<div>
<div class="crumb">Hệ thống / <?= htmlspecialchars($pageTitle ?? 'Dashboard') ?>
</div>
<strong>
<?= htmlspecialchars($examName) ?>
</strong>
</div>
</div>
<div class="topbar-right">
<div class="notification-menu" id="notificationMenu">
<button class="icon-btn notification-trigger" id="notificationTrigger" type="button" title="Thông báo" aria-label="Mở thông báo" aria-expanded="false" aria-controls="notificationPanel">
<svg class="notification-bell" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9M10 21h4" /></svg>
</button>
<section class="notification-panel" id="notificationPanel" aria-labelledby="notificationHeading" hidden>
<div class="notification-panel-heading"><strong id="notificationHeading">Thông báo</strong><span>Mới nhất</span></div>
<div class="notification-empty"><span class="notification-empty-icon" aria-hidden="true">♧</span><strong>Chưa có thông báo</strong><p>Khi có cập nhật về hồ sơ, kỳ tuyển sinh hoặc hệ thống, thông báo sẽ hiển thị tại đây.</p></div>
</section>
</div>
<?php if (isset($_SESSION['maNguoiDung'])): ?>
<details class="user-menu" id="userMenu">
<summary class="user-menu-trigger" id="userMenuTrigger" aria-controls="userMenuDropdown">
<span class="avatar"> <?= htmlspecialchars(mb_substr($currentUser['name'],0,1)) ?> </span>
<span class="user-text">
<strong>
<?= htmlspecialchars($currentUser['name']) ?>
</strong>
<small>
<?= htmlspecialchars($currentUser['role']) ?>
</small>
</span>
<span class="user-menu-chevron" aria-hidden="true">⌄</span>
</summary>
<div class="user-dropdown" id="userMenuDropdown">
<div class="dropdown-heading"><strong><?= htmlspecialchars($currentUser['name']) ?></strong><small><?= htmlspecialchars($currentUser['role']) ?></small></div>
<a href="<?= $baseUrl ?>profile.php"><span>◉</span> Hồ sơ cá nhân &amp; mật khẩu</a>
<a href="<?= $baseUrl ?>login.php"><span>⇄</span> Đổi tài khoản</a>
<?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?><a href="<?= $baseUrl ?>account.php"><span>♙</span> Quản lý tài khoản</a><?php endif; ?>
<div class="dropdown-divider"></div>
<form action="<?= $baseUrl ?>logout.php" method="post" id="logoutForm"><input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf'] ?? '') ?>"><input type="hidden" name="confirmed" value="1"><button type="button" id="logoutTrigger"><span>↪</span> Đăng xuất</button></form>
</div>
</details>
<?php else: ?><a class="account-link" href="<?= $baseUrl ?>login.php">Đăng nhập</a><?php endif; ?>
</div>
</header>
<?php if (isset($_SESSION['maNguoiDung'])): ?>
<div class="modal-backdrop" id="logoutConfirmModal" role="dialog" aria-modal="true" aria-labelledby="logoutModalTitle" hidden>
  <div class="modal-dialog">
    <h2 id="logoutModalTitle">Xác nhận đăng xuất</h2>
    <p>Bạn có chắc chắn muốn kết thúc phiên làm việc và đăng xuất khỏi hệ thống không?</p>
    <div class="modal-actions">
      <button type="button" class="btn-modal-cancel" id="logoutCancelBtn">Hủy</button>
      <button type="button" class="btn-modal-danger" id="logoutConfirmBtn">Xác nhận đăng xuất</button>
    </div>
  </div>
</div>
<?php endif; ?>
    <section class="page-content">
<?php if (!empty($_SESSION['logout_error'])): ?>
  <div class="global-alert-error"><?= htmlspecialchars($_SESSION['logout_error']) ?></div>
  <?php unset($_SESSION['logout_error']); ?>
<?php endif; ?>
