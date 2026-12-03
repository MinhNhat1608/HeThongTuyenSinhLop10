<?php
require_once __DIR__ . '/includes/config.php';
$error = '';
$notice = $_SESSION['register_success'] ?? '';
unset($_SESSION['register_success']);
if ($notice === '' && ($_GET['logged_out'] ?? '') === '1') {
    $notice = 'Đăng xuất thành công. Phiên làm việc đã được kết thúc an toàn.';
}
if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32));
$databaseHint = '';
try { getDatabaseConnection(); } catch (Throwable $e) { $databaseHint = databaseConnectionHint($e); }

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!hash_equals($_SESSION['csrf'], $_POST['csrf'] ?? '')) {
        $error = 'Phiên đăng nhập đã hết hạn. Tải lại trang và thử lại.';
    } elseif (!$databaseHint) {
        try {
            $pdo = getDatabaseConnection();
            $stmt = $pdo->prepare("SELECT nd.maNguoiDung, nd.hoTen, nd.matKhauHash, nd.trangThaiTaiKhoan, nd.soLanDangNhapSai, vt.maVaiTro, vt.tenVaiTro, ndtt.maTruongTHPT FROM NGUOI_DUNG nd JOIN NGUOI_DUNG_VAI_TRO ndvt ON ndvt.maNguoiDung = nd.maNguoiDung JOIN VAI_TRO vt ON vt.maVaiTro = ndvt.maVaiTro LEFT JOIN NGUOI_DUNG_TRUONG_THPT ndtt ON ndtt.maNguoiDung = nd.maNguoiDung LEFT JOIN THI_SINH ts ON ts.maNguoiDung = nd.maNguoiDung WHERE (nd.tenDangNhap = ? OR ts.cccdMaDinhDanh = ?) LIMIT 1");
            $loginInput = strtolower(trim($_POST['username'] ?? ''));
            $stmt->execute([$loginInput, $loginInput]);
            $user = $stmt->fetch();
            if (!$user || $user['trangThaiTaiKhoan'] !== 'Hoạt động' || !password_verify($_POST['password'] ?? '', $user['matKhauHash'])) {
                if ($user && $user['trangThaiTaiKhoan'] === 'Hoạt động') {
                    $attempts = (int)$user['soLanDangNhapSai'] + 1;
                    $status = $attempts >= 5 ? 'Bị khóa' : 'Hoạt động';
                    $update = $pdo->prepare('UPDATE NGUOI_DUNG SET soLanDangNhapSai = ?, trangThaiTaiKhoan = ? WHERE maNguoiDung = ?');
                    $update->execute([$attempts, $status, $user['maNguoiDung']]);
                }
                $error = 'Tên đăng nhập hoặc mật khẩu không đúng, hoặc tài khoản đã bị khóa.';
            } else {
                $reset = $pdo->prepare('UPDATE NGUOI_DUNG SET soLanDangNhapSai = 0 WHERE maNguoiDung = ?');
                $reset->execute([$user['maNguoiDung']]);
                session_regenerate_id(true);
                unset($_SESSION['m1_excel_preview'], $_SESSION['m1_created_accounts']);
                $_SESSION['csrf'] = bin2hex(random_bytes(32));
                $_SESSION['maNguoiDung'] = $user['maNguoiDung'];
                $_SESSION['hoTen'] = $user['hoTen'];
                $_SESSION['vaiTro'] = $user['maVaiTro'];
                $_SESSION['maTruongTHPT'] = $user['maTruongTHPT'];
                $_SESSION['user'] = ['name' => $user['hoTen'], 'role' => $user['tenVaiTro']];
                header('Location: index.php'); exit;
            }
        } catch (Throwable $e) { $error = databaseConnectionHint($e); }
    } else { $error = $databaseHint; }
}
?>
<!doctype html><html lang="vi"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Đăng nhập | <?= htmlspecialchars($siteName) ?></title><link rel="stylesheet" href="assets/css/theme.css"><style>
body{min-height:100vh;display:grid;place-items:center;padding:24px}.login-card{width:min(100%,480px);background:#fff;border:1px solid var(--border);border-radius:16px;padding:32px;box-shadow:var(--shadow)}.login-card h1{margin:0 0 8px}.login-card p{color:var(--muted);line-height:1.55}.login-card label{display:block;margin:16px 0 6px;font-weight:600}.login-card input{width:100%;padding:12px;border:1px solid var(--border);border-radius:8px;font:inherit}.login-card button,.login-card .button{display:inline-flex;justify-content:center;width:100%;margin-top:18px;padding:12px;border:0;border-radius:8px;background:var(--blue);color:white;font-weight:700;text-decoration:none;cursor:pointer}.login-card .button{background:#eef4fa;color:var(--navy)}.notice,.error{padding:12px;border-radius:8px;margin:14px 0;font-size:13px;line-height:1.5}.notice{background:#ecfdf3;color:#166534}.error{background:#fff1f2;color:#9f1239}.login-brand{font-size:24px;margin-bottom:16px}
</style></head><body><main class="login-card"><div class="login-brand">🎓 <?= htmlspecialchars($siteName) ?></div><h1><?= isset($_SESSION['maNguoiDung']) ? 'Đổi tài khoản' : 'Đăng nhập' ?></h1><p><?php if (isset($_SESSION['maNguoiDung'])): ?>Đang dùng vai trò <strong><?= htmlspecialchars($_SESSION['user']['role'] ?? $_SESSION['vaiTro']) ?></strong>. Nhập tài khoản khác để chuyển sang vai trò đó.<?php else: ?>Đăng nhập bằng tài khoản đã được cấp hoặc đăng ký thí sinh mới.<?php endif; ?></p>
<?php if ($notice): ?><div class="notice"><?= htmlspecialchars($notice) ?></div><?php endif; ?><?php if ($error): ?><div class="error"><?= htmlspecialchars($error) ?></div><?php endif; ?>
<form method="post"><input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>"><label for="username">Tên đăng nhập</label><input id="username" name="username" required autocomplete="username" value="<?= htmlspecialchars($_POST['username'] ?? '') ?>"><label for="password">Mật khẩu</label><input id="password" type="password" name="password" required autocomplete="current-password"><button type="submit">Đăng nhập</button></form>
<a class="button" href="account.php">Đăng ký tài khoản thí sinh</a><?php if ($databaseHint): ?><div class="error"><strong>Cơ sở dữ liệu chưa sẵn sàng:</strong><br><?= htmlspecialchars($databaseHint) ?></div><?php endif; ?>
</main></body></html>
