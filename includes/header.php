
<?php require_once __DIR__ . '/config.php'; ?>

<!doctype html>
<html lang="vi">

<head>

    <meta charset="utf-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>
        <?= htmlspecialchars($pageTitle ?? 'Dashboard') ?>
        |
        <?= htmlspecialchars($siteName) ?>
    </title>

    <link rel="stylesheet"
          href="<?= $baseUrl ?>assets/css/theme.css?v=<?= filemtime(__DIR__ . '/../assets/css/theme.css') ?>">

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

        <?php if (isset($_SESSION['maNguoiDung'])): ?>

            <div class="sidebar-label">
                TỔNG QUAN
            </div>

            <a class="nav-link <?= $currentPage === 'dashboard' ? 'active' : '' ?>"
               href="<?= $baseUrl ?>index.php">

                <span class="nav-icon">⌂</span>
                Dashboard

            </a>

            <div class="sidebar-label">
                MODULE NGHIỆP VỤ
            </div>

            <!-- MODULE 1 -->

            <?php if (in_array(
                $_SESSION['vaiTro'] ?? '',
                ['VT_SO', 'VT_TS'],
                true
            )): ?>

                <a class="nav-link <?= $currentPage === 'module1' ? 'active' : '' ?>"
                   href="<?= $baseUrl ?>modules/module1/index.php">

                    <span class="nav-icon">📋</span>
                    Hồ sơ & Nguyện vọng

                </a>

            <?php endif; ?>

            <!-- MODULE 2 VÀ MODULE 3 -->

            <?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>

                <a class="nav-link <?= $currentPage === 'module2' ? 'active' : '' ?>"
                   href="<?= $baseUrl ?>modules/module2/index.php">

                    <span class="nav-icon">🏫</span>
                    Tổ chức kỳ thi

                </a>

                <a class="nav-link <?= $currentPage === 'module3' ? 'active' : '' ?>"
                   href="<?= $baseUrl ?>modules/module3/index.php">

                    <span class="nav-icon">📝</span>
                    Công tác chấm thi

                </a>

            <?php endif; ?>

            <!-- MODULE 4: CÁN BỘ SỞ VÀ THÍ SINH -->

            <?php if (in_array(
                $_SESSION['vaiTro'] ?? '',
                ['VT_SO', 'VT_TS'],
                true
            )): ?>

                <a class="nav-link <?= $currentPage === 'module4' ? 'active' : '' ?>"
                   href="<?= $baseUrl ?>modules/module4/index.php">

                    <span class="nav-icon">📊</span>

                    <?php if (($_SESSION['vaiTro'] ?? '') === 'VT_TS'): ?>

                        Tra cứu điểm thi

                    <?php else: ?>

                        Điểm & Phúc khảo

                    <?php endif; ?>

                </a>

            <?php endif; ?>

            <!-- MODULE 5 -->

            <?php if (in_array(
                $_SESSION['vaiTro'] ?? '',
                ['VT_SO', 'VT_THPT'],
                true
            )): ?>

                <a class="nav-link <?= $currentPage === 'module5' ? 'active' : '' ?>"
                   href="<?= $baseUrl ?>modules/module5/index.php">

                    <span class="nav-icon">🎯</span>
                    Tuyển sinh & Báo cáo

                </a>

            <?php endif; ?>

        <?php else: ?>

            <div class="sidebar-label">
                TÀI KHOẢN
            </div>

            <a class="nav-link"
               href="<?= $baseUrl ?>login.php">

                <span class="nav-icon">↪</span>
                Đăng nhập

            </a>

            <a class="nav-link"
               href="<?= $baseUrl ?>account.php">

                <span class="nav-icon">＋</span>
                Đăng ký thí sinh

            </a>

        <?php endif; ?>

        <!-- QUẢN TRỊ TÀI KHOẢN -->

        <?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>

            <div class="sidebar-label">
                QUẢN TRỊ
            </div>

            <a class="nav-link <?= $currentPage === 'account' ? 'active' : '' ?>"
               href="<?= $baseUrl ?>account.php">

                <span class="nav-icon">👤</span>
                Quản lý tài khoản

            </a>

        <?php endif; ?>

        <div class="sidebar-bottom">

            <div class="system-status">

                <span class="status-dot"></span>

                Hệ thống hoạt động

            </div>

            <small>
                © <?= date('Y') ?> · Nhóm Một Nhà
            </small>

        </div>

    </aside>

    <!-- PHẦN NỘI DUNG CHÍNH -->

    <main class="main-area">

        <header class="topbar">

            <div class="topbar-left">

                <button class="icon-btn menu-toggle"
                        id="menuToggle"
                        aria-label="Mở menu">

                    ☰

                </button>

                <div>

                    <div class="crumb">

                        Hệ thống /
                        <?= htmlspecialchars($pageTitle ?? 'Dashboard') ?>

                    </div>

                    <strong>

                        <?= htmlspecialchars($examName) ?>

                    </strong>

                </div>

            </div>

            <div class="topbar-right">

                <!-- THÔNG BÁO -->

                <div class="notification-menu"
                     id="notificationMenu">

                    <button class="icon-btn notification-trigger"
                            id="notificationTrigger"
                            type="button"
                            title="Thông báo"
                            aria-label="Mở thông báo"
                            aria-expanded="false"
                            aria-controls="notificationPanel">

                        <svg class="notification-bell"
                             viewBox="0 0 24 24"
                             aria-hidden="true"
                             focusable="false">

                            <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9M10 21h4" />

                        </svg>

                    </button>

                    <section class="notification-panel"
                             id="notificationPanel"
                             aria-labelledby="notificationHeading"
                             hidden>

                        <div class="notification-panel-heading">

                            <strong id="notificationHeading">
                                Thông báo
                            </strong>

                            <span>Mới nhất</span>

                        </div>

                        <div class="notification-empty">

                            <span class="notification-empty-icon"
                                  aria-hidden="true">

                                ♧

                            </span>

                            <strong>
                                Chưa có thông báo
                            </strong>

                            <p>
                                Khi có cập nhật về hồ sơ,
                                kỳ tuyển sinh hoặc hệ thống,
                                thông báo sẽ hiển thị tại đây.
                            </p>

                        </div>

                    </section>

                </div>

                <!-- TÀI KHOẢN NGƯỜI DÙNG -->

                <?php if (isset($_SESSION['maNguoiDung'])): ?>

                    <details class="user-menu"
                             id="userMenu">

                        <summary class="user-menu-trigger"
                                 id="userMenuTrigger"
                                 aria-controls="userMenuDropdown">

                            <span class="avatar">

                                <?= htmlspecialchars(
                                    mb_substr(
                                        $currentUser['name'],
                                        0,
                                        1
                                    )
                                ) ?>

                            </span>

                            <span class="user-text">

                                <strong>

                                    <?= htmlspecialchars(
                                        $currentUser['name']
                                    ) ?>

                                </strong>

                                <small>

                                    <?= htmlspecialchars(
                                        $currentUser['role']
                                    ) ?>

                                </small>

                            </span>

                            <span class="user-menu-chevron"
                                  aria-hidden="true">

                                ⌄

                            </span>

                        </summary>

                        <div class="user-dropdown"
                             id="userMenuDropdown">

                            <div class="dropdown-heading">

                                <strong>

                                    <?= htmlspecialchars(
                                        $currentUser['name']
                                    ) ?>

                                </strong>

                                <small>

                                    <?= htmlspecialchars(
                                        $currentUser['role']
                                    ) ?>

                                </small>

                            </div>

                            <a href="<?= $baseUrl ?>profile.php">

                                <span>◉</span>
                                Hồ sơ cá nhân &amp; mật khẩu

                            </a>

                            <a href="<?= $baseUrl ?>login.php">

                                <span>⇄</span>
                                Đổi tài khoản

                            </a>

                            <?php if (($_SESSION['vaiTro'] ?? '') === 'VT_SO'): ?>

                                <a href="<?= $baseUrl ?>account.php">

                                    <span>♙</span>
                                    Quản lý tài khoản

                                </a>

                            <?php endif; ?>

                            <div class="dropdown-divider"></div>

                            <form action="<?= $baseUrl ?>logout.php"
                                  method="post">

                                <input type="hidden"
                                       name="csrf"
                                       value="<?= htmlspecialchars($_SESSION['csrf'] ?? '') ?>">

                                <button type="submit">

                                    <span>↪</span>
                                    Đăng xuất

                                </button>

                            </form>

                        </div>

                    </details>

                <?php else: ?>

                    <a class="account-link"
                       href="<?= $baseUrl ?>login.php">

                        Đăng nhập

                    </a>

                <?php endif; ?>

            </div>

        </header>

        <section class="page-content">
