<?php
require_once __DIR__ . '/includes/config.php';
$pdo = getDatabaseConnection();
$id = $_SESSION['maNguoiDung'];
$message = '';
$error = '';
$stmt = $pdo->prepare("SELECT nd.maNguoiDung, nd.tenDangNhap, nd.hoTen, nd.trangThaiTaiKhoan, vt.tenVaiTro, t.tenTruong FROM NGUOI_DUNG nd LEFT JOIN NGUOI_DUNG_VAI_TRO nvr ON nvr.maNguoiDung=nd.maNguoiDung LEFT JOIN VAI_TRO vt ON vt.maVaiTro=nvr.maVaiTro LEFT JOIN NGUOI_DUNG_TRUONG_THPT nt ON nt.maNguoiDung=nd.maNguoiDung LEFT JOIN TRUONG_THPT t ON t.maTruongTHPT=nt.maTruongTHPT WHERE nd.maNguoiDung=? LIMIT 1");
$stmt->execute([$id]);
$profile = $stmt->fetch();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!hash_equals($_SESSION['csrf'], $_POST['csrf'] ?? '')) {
        $error = 'Phiên đã hết hạn. Hãy tải lại trang rồi thử lại.';
    } else {
        $currentPassword = $_POST['current_password'] ?? '';
        $newPassword = $_POST['new_password'] ?? '';
        $confirmPassword = $_POST['confirm_password'] ?? '';
        $hashQuery = $pdo->prepare('SELECT matKhauHash FROM NGUOI_DUNG WHERE maNguoiDung=?');
        $hashQuery->execute([$id]);
        $hash = $hashQuery->fetchColumn();
        if (!$hash || !password_verify($currentPassword, $hash)) {
            $error = 'Mật khẩu hiện tại không chính xác.';
        } elseif (strlen($newPassword) < 10 || !preg_match('/[A-Z]/', $newPassword) || !preg_match('/[a-z]/', $newPassword) || !preg_match('/[0-9]/', $newPassword)) {
            $error = 'Mật khẩu mới cần ít nhất 10 ký tự, gồm chữ hoa, chữ thường và chữ số.';
        } elseif ($newPassword !== $confirmPassword) {
            $error = 'Mật khẩu xác nhận không khớp.';
        } elseif (password_verify($newPassword, $hash)) {
            $error = 'Mật khẩu mới phải khác mật khẩu hiện tại.';
        } else {
            $update = $pdo->prepare('UPDATE NGUOI_DUNG SET matKhauHash=?, soLanDangNhapSai=0 WHERE maNguoiDung=?');
            $update->execute([password_hash($newPassword, PASSWORD_DEFAULT), $id]);
            $message = 'Đổi mật khẩu thành công.';
        }
    }
}

$currentPage = 'profile';
$pageTitle = 'Hồ sơ cá nhân';
require __DIR__ . '/includes/header.php';
?>
<style>
.profile-grid{display:grid;grid-template-columns:minmax(260px,.9fr) minmax(320px,1.1fr);gap:20px;max-width:980px}.profile-card{background:#fff;border:1px solid var(--border);border-radius:14px;padding:24px;box-shadow:var(--shadow)}.profile-card h2{margin:0 0 8px}.profile-card p{color:var(--muted);line-height:1.5}.profile-avatar{width:58px;height:58px;display:grid;place-items:center;border-radius:50%;background:var(--blue2);color:var(--navy);font-size:24px;font-weight:700;margin-bottom:16px}.profile-row{padding:12px 0;border-bottom:1px solid var(--border)}.profile-row:last-child{border:0}.profile-row small{display:block;color:var(--muted);margin-bottom:4px}.profile-card label{display:block;margin:15px 0 6px;font-weight:600}.profile-card input{width:100%;padding:11px;border:1px solid var(--border);border-radius:8px;font:inherit}.profile-card button{margin-top:18px;padding:11px 16px;border:0;border-radius:8px;background:var(--blue);color:white;font-weight:700;cursor:pointer}.profile-alert{max-width:980px;padding:12px;border-radius:8px;margin:0 0 14px}.profile-alert.success{background:#ecfdf3;color:#166534}.profile-alert.error{background:#fff1f2;color:#9f1239}@media(max-width:760px){.profile-grid{grid-template-columns:1fr}}
</style>
<div class="page-heading"><div><h1>Hồ sơ cá nhân</h1><p>Xem thông tin tài khoản và cập nhật mật khẩu đăng nhập.</p></div></div>
<?php if ($message): ?><div class="profile-alert success"><?= htmlspecialchars($message) ?></div><?php endif; ?>
<?php if ($error): ?><div class="profile-alert error"><?= htmlspecialchars($error) ?></div><?php endif; ?>
<div class="profile-grid"><section class="profile-card"><div class="profile-avatar"><?= htmlspecialchars(mb_substr($profile['hoTen'] ?? 'U', 0, 1)) ?></div><h2><?= htmlspecialchars($profile['hoTen'] ?? '') ?></h2><p>Thông tin định danh tài khoản hiện tại.</p>
<div class="profile-row"><small>Tên đăng nhập</small><strong><?= htmlspecialchars($profile['tenDangNhap'] ?? '') ?></strong></div><div class="profile-row"><small>Vai trò</small><strong><?= htmlspecialchars($profile['tenVaiTro'] ?? '') ?></strong></div>
<?php if (!empty($profile['tenTruong'])): ?><div class="profile-row"><small>Trường phụ trách</small><strong><?= htmlspecialchars($profile['tenTruong']) ?></strong></div><?php endif; ?><div class="profile-row"><small>Trạng thái</small><strong><?= htmlspecialchars($profile['trangThaiTaiKhoan'] ?? '') ?></strong></div>
</section><section class="profile-card"><h2>Đổi mật khẩu</h2><p>Dùng mật khẩu mới tối thiểu 10 ký tự, gồm chữ hoa, chữ thường và chữ số.</p><form method="post"><input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>"><label>Mật khẩu hiện tại<input type="password" name="current_password" required autocomplete="current-password"></label><label>Mật khẩu mới<input type="password" name="new_password" required minlength="10" autocomplete="new-password"></label><label>Xác nhận mật khẩu mới<input type="password" name="confirm_password" required minlength="10" autocomplete="new-password"></label><button type="submit">Cập nhật mật khẩu</button></form></section></div>
<?php require __DIR__ . '/includes/footer.php'; ?>
