<?php
require_once __DIR__ . '/includes/config.php';

class XL_DangXuat
{
    public function huyTrangThaiDangNhap(): bool
    {
        if (session_status() !== PHP_SESSION_ACTIVE) {
            return false;
        }
        $_SESSION = [];
        if (ini_get('session.use_cookies')) {
            $params = session_get_cookie_params();
            setcookie(
                session_name(),
                '',
                time() - 42000,
                $params['path'],
                $params['domain'],
                $params['secure'],
                $params['httponly']
            );
        }
        return session_destroy();
    }
}

if (!isset($_SESSION['maNguoiDung'])) {
    header('Location: login.php');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
        $_SESSION['logout_error'] = 'Đăng xuất không thành công.';
        header('Location: index.php');
        exit;
    }
    if (($_POST['confirmed'] ?? '1') !== '1') {
        header('Location: index.php');
        exit;
    }

    $ctrl = new XL_DangXuat();
    if ($ctrl->huyTrangThaiDangNhap()) {
        header('Location: login.php?logged_out=1');
        exit;
    }

    $_SESSION['logout_error'] = 'Đăng xuất không thành công.';
    header('Location: index.php');
    exit;
}

// Fallback GD_XacNhanDangXuat khi truy cập trực tiếp bằng GET (không qua JS modal)
$currentPage = '';
$pageTitle = 'Xác nhận đăng xuất';
require __DIR__ . '/includes/header.php';
?>
<div class="panel" style="max-width:480px;margin:32px auto;">
    <div class="panel-header">
        <div>
            <h2>Xác nhận đăng xuất</h2>
            <p>Bạn có chắc chắn muốn kết thúc phiên làm việc hiện tại không?</p>
        </div>
    </div>
    <div style="display:flex;gap:10px;justify-content:flex-end;">
        <a href="index.php" class="btn-modal-cancel" style="text-decoration:none;display:inline-flex;align-items:center;">Hủy</a>
        <form action="logout.php" method="post" style="margin:0;">
            <input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf'] ?? '') ?>">
            <input type="hidden" name="confirmed" value="1">
            <button type="submit" class="btn-modal-danger">Xác nhận đăng xuất</button>
        </form>
    </div>
</div>
<?php require __DIR__ . '/includes/footer.php'; ?>
