<?php require_once dirname(__FILE__) . '/config.php'; ?>
<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
  <title>
<?= htmlspecialchars($pageTitle ?? 'Dashboard') ?> | <?= htmlspecialchars($siteName) ?>
</title>
  <link rel="stylesheet" href="<?= $baseUrl ?>assets/css/theme.css">
</head>
<body>
<div class="app-shell">
  <aside class="sidebar" id="sidebar">
    <div class="brand">
<div class="brand-mark">🎓</div>
<div>
<strong>TUYỂN SINH 10</strong>
<small>Cổng quản lý tuyển sinh</small>
</div>
</div>
    <div class="sidebar-label">TỔNG QUAN</div>
<a class="nav-link <?= $currentPage==='dashboard'?'active':'' ?>" href="<?= $baseUrl ?>index.php">
<span class="nav-icon">⌂</span>Dashboard</a>
<div class="sidebar-label">MODULE NGHIỆP VỤ</div>
<a class="nav-link <?= $currentPage==='module1'?'active':'' ?>" href="<?= $baseUrl ?>modules/module1.php">
<span class="nav-icon">📋</span>Hồ sơ & Nguyện vọng</a>
<a class="nav-link <?= $currentPage==='module2'?'active':'' ?>" href="<?= $baseUrl ?>modules/module2.php">
<span class="nav-icon">🏫</span>Tổ chức kỳ thi</a>
<a class="nav-link <?= $currentPage==='module3'?'active':'' ?>" href="<?= $baseUrl ?>modules/module3.php">
<span class="nav-icon">📝</span>Công tác chấm thi</a>
<a class="nav-link <?= $currentPage==='module4'?'active':'' ?>" href="<?= $baseUrl ?>modules/module4.php">
<span class="nav-icon">📊</span>Điểm & Phúc khảo</a>
<a class="nav-link <?= $currentPage==='module5'?'active':'' ?>" href="<?= $baseUrl ?>modules/module5.php">
<span class="nav-icon">🎯</span>Tuyển sinh & Báo cáo</a>
<div class="sidebar-bottom">
<div class="system-status">
<span class="status-dot">
</span> Hệ thống hoạt động</div>
<small>© 2027 · Nhóm Một Nhà</small>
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
<button class="icon-btn" title="Thông báo">♢<span class="notification-dot">
</span>
</button>
<div class="user-menu">
<div class="avatar"> <?= htmlspecialchars(mb_substr($currentUser['name'],0,1)) ?> </div>
<div class="user-text">
<strong>
<?= htmlspecialchars($currentUser['name']) ?>
</strong>
<small>
<?= htmlspecialchars($currentUser['role']) ?>
</small>
</div>
<span>⌄</span>
</div>
</div>
</header>
    <section class="page-content">
