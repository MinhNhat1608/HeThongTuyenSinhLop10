<?php
require_once __DIR__ . '/includes/config.php';
$pdo = null; $schools = []; $highSchools = []; $errors = []; $success = '';
if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32));
try {
    $pdo = getDatabaseConnection();
    $schools = $pdo->query('SELECT maTruongTHCS, tenTruong FROM TRUONG_THCS ORDER BY tenTruong')->fetchAll();
    $highSchools = $pdo->query('SELECT maTruongTHPT, tenTruong FROM TRUONG_THPT ORDER BY tenTruong')->fetchAll();
} catch (Throwable $e) { $errors[] = databaseConnectionHint($e); }

if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['account_action'] ?? '') === 'unlock') {
    if (!hash_equals($_SESSION['csrf'], $_POST['csrf'] ?? '')) $errors[] = 'Phiên gửi biểu mẫu đã hết hạn. Hãy tải lại trang.';
    elseif (($_SESSION['vaiTro'] ?? '') !== 'VT_SO') $errors[] = 'Chỉ cán bộ quản lý Sở được mở khóa tài khoản.';
    elseif ($pdo) {
        $unlock = $pdo->prepare("UPDATE NGUOI_DUNG SET trangThaiTaiKhoan = 'Hoạt động', soLanDangNhapSai = 0 WHERE maNguoiDung = ?");
        $unlock->execute([$_POST['user_id'] ?? '']);
        $success = $unlock->rowCount() ? 'Tài khoản đã được mở khóa.' : 'Không tìm thấy tài khoản cần mở khóa.';
    }
} elseif ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!hash_equals($_SESSION['csrf'], $_POST['csrf'] ?? '')) $errors[] = 'Phiên gửi biểu mẫu đã hết hạn. Hãy tải lại trang.';
    $isStaffCreation = ($_POST['account_type'] ?? '') === 'staff';
    $name = trim($_POST['name'] ?? '');
    $username = strtolower(trim($_POST['username'] ?? ''));
    $password = $_POST['password'] ?? '';
    $confirm = $_POST['confirm_password'] ?? '';
    $role = $isStaffCreation ? ($_POST['staff_role'] ?? '') : 'VT_TS';

    if ($isStaffCreation && ($_SESSION['vaiTro'] ?? '') !== 'VT_SO') $errors[] = 'Chỉ cán bộ quản lý Sở mới được tạo tài khoản cán bộ.';
    if ($name === '' || mb_strlen($name) > 100) $errors[] = 'Vui lòng nhập họ tên hợp lệ (tối đa 100 ký tự).';
    if (!preg_match('/^[a-zA-Z0-9._-]{4,50}$/', $username)) $errors[] = 'Tên đăng nhập gồm 4–50 ký tự chữ, số, dấu chấm, gạch ngang hoặc gạch dưới.';
    if (strlen($password) < 10 || !preg_match('/[A-Z]/', $password) || !preg_match('/[a-z]/', $password) || !preg_match('/[0-9]/', $password)) $errors[] = 'Mật khẩu cần ít nhất 10 ký tự, có chữ hoa, chữ thường và chữ số.';
    if ($password !== $confirm) $errors[] = 'Mật khẩu xác nhận không khớp.';
    if ($isStaffCreation && !in_array($role, ['VT_SO', 'VT_THPT', 'VT_THCS'], true)) $errors[] = 'Vai trò cán bộ không hợp lệ.';
    if (!$isStaffCreation) {
        $cccd = preg_replace('/\s+/', '', $_POST['cccd'] ?? '');
        $birth = $_POST['birth'] ?? '';
        $gender = $_POST['gender'] ?? '';
        $school = $_POST['school'] ?? '';
        if (!preg_match('/^[0-9]{9,20}$/', $cccd)) $errors[] = 'CCCD/mã định danh cần từ 9 đến 20 chữ số.';
        if (!$birth || $birth >= date('Y-m-d')) $errors[] = 'Ngày sinh không hợp lệ.';
        if (!in_array($gender, ['Nam', 'Nữ', 'Khác'], true)) $errors[] = 'Vui lòng chọn giới tính.';
        if (!$school) $errors[] = 'Vui lòng chọn trường THCS.';
        if ($school && !in_array($school, array_column($schools, 'maTruongTHCS'), true)) $errors[] = 'Trường THCS đã chọn không hợp lệ.';
    }
    if ($isStaffCreation && $role === 'VT_THPT' && empty($_POST['high_school'])) $errors[] = 'Hãy gán cán bộ vào trường THPT phụ trách.';
    if ($isStaffCreation && $role === 'VT_THPT' && !in_array($_POST['high_school'] ?? '', array_column($highSchools, 'maTruongTHPT'), true)) $errors[] = 'Trường THPT đã chọn không hợp lệ.';
    if ($isStaffCreation && $role === 'VT_THCS' && empty($_POST['middle_school'])) $errors[] = 'Hãy gán cán bộ vào trường THCS phụ trách.';
    if ($isStaffCreation && $role === 'VT_THCS' && !in_array($_POST['middle_school'] ?? '', array_column($schools, 'maTruongTHCS'), true)) $errors[] = 'Trường THCS đã chọn không hợp lệ.';
    if (!$pdo) $errors[] = 'Cơ sở dữ liệu chưa kết nối nên chưa thể lưu tài khoản.';

    if (!$errors) {
        try {
            $pdo->beginTransaction();
            $userId = 'ND' . strtoupper(bin2hex(random_bytes(4)));
            $stmt = $pdo->prepare("INSERT INTO NGUOI_DUNG (maNguoiDung, tenDangNhap, matKhauHash, hoTen, trangThaiTaiKhoan, soLanDangNhapSai) VALUES (?, ?, ?, ?, 'Hoạt động', 0)");
            $stmt->execute([$userId, $username, password_hash($password, PASSWORD_DEFAULT), $name]);
            $assignRole = $pdo->prepare('INSERT INTO NGUOI_DUNG_VAI_TRO (maNguoiDung, maVaiTro) VALUES (?, ?)');
            $assignRole->execute([$userId, $role]);
            if ($isStaffCreation && $role === 'VT_THPT') {
                $assignSchool = $pdo->prepare('INSERT INTO NGUOI_DUNG_TRUONG_THPT (maNguoiDung, maTruongTHPT) VALUES (?, ?)');
                $assignSchool->execute([$userId, $_POST['high_school']]);
            } elseif ($isStaffCreation && $role === 'VT_THCS') {
                $assignThcs = $pdo->prepare('INSERT INTO NGUOI_DUNG_TRUONG_THCS (maNguoiDung, maTruongTHCS) VALUES (?, ?)');
                $assignThcs->execute([$userId, $_POST['middle_school']]);
            } elseif (!$isStaffCreation) {
                $candidateId = 'TS' . strtoupper(bin2hex(random_bytes(4)));
                $candidate = $pdo->prepare('INSERT INTO THI_SINH (maThiSinh, cccdMaDinhDanh, hoTen, ngaySinh, gioiTinh, diaChi, maTruongTHCS, maNguoiDung) VALUES (?, ?, ?, ?, ?, ?, ?, ?)');
                $candidate->execute([$candidateId, $cccd, $name, $birth, $gender, trim($_POST['address'] ?? '') ?: null, $school, $userId]);
            }
            $pdo->commit();
            if ($isStaffCreation) $success = 'Đã tạo tài khoản cán bộ ' . $username . ' (mã ' . $userId . ').';
            else { $_SESSION['register_success'] = 'Đăng ký thành công. Bạn có thể đăng nhập.'; header('Location: login.php'); exit; }
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            $errors[] = $e instanceof PDOException && $e->getCode() === '23000'
                ? 'Tên đăng nhập, CCCD hoặc liên kết trường đã tồn tại. Hãy kiểm tra lại thông tin.'
                : 'Không thể tạo tài khoản: ' . databaseConnectionHint($e);
        }
    }
}
$isManager = ($_SESSION['vaiTro'] ?? '') === 'VT_SO';
$managedUsers = [];
if ($isManager && $pdo) {
    $managedUsers = $pdo->query('SELECT nd.maNguoiDung, nd.tenDangNhap, nd.hoTen, nd.trangThaiTaiKhoan, vt.tenVaiTro, ndtt.maTruongTHPT, t.tenTruong FROM NGUOI_DUNG nd LEFT JOIN NGUOI_DUNG_VAI_TRO ndvt ON ndvt.maNguoiDung=nd.maNguoiDung LEFT JOIN VAI_TRO vt ON vt.maVaiTro=ndvt.maVaiTro LEFT JOIN NGUOI_DUNG_TRUONG_THPT ndtt ON ndtt.maNguoiDung=nd.maNguoiDung LEFT JOIN TRUONG_THPT t ON t.maTruongTHPT=ndtt.maTruongTHPT ORDER BY nd.hoTen')->fetchAll();
}
$currentPage = 'account'; $pageTitle = 'Quản lý tài khoản';
require __DIR__ . '/includes/header.php';
?>
<style>
.account-panel{max-width:760px;margin:0 auto 22px;background:#fff;border:1px solid var(--border);border-radius:14px;padding:24px;box-shadow:var(--shadow)}.account-panel h2{margin:0 0 8px}.account-panel p{color:var(--muted);line-height:1.55}.account-form{display:grid;grid-template-columns:1fr 1fr;gap:0 16px}.account-form .full{grid-column:1/-1}.account-panel label{display:block;font-weight:600;margin:14px 0 6px}.account-panel input,.account-panel select{width:100%;padding:11px;border:1px solid var(--border);border-radius:8px;font:inherit}.account-panel button{margin-top:18px;padding:11px 16px;border:0;border-radius:8px;background:var(--blue);color:white;font-weight:700;cursor:pointer}.account-message{padding:12px;border-radius:8px;margin:0 auto 12px;max-width:760px;background:#ecfdf3;color:#166534}.account-error{background:#fff1f2;color:#9f1239}.auth-note{font-size:12px}@media(max-width:700px){.account-form{grid-template-columns:1fr}.account-form .full{grid-column:auto}}
</style>
<div class="page-heading"><div><h1>Quản lý tài khoản</h1><p>Đăng ký thí sinh hoặc quản lý tài khoản cán bộ theo đúng quyền hạn.</p></div></div>
<?php if ($success): ?><div class="account-message"><?= htmlspecialchars($success) ?></div><?php endif; ?>
<?php foreach ($errors as $error): ?><div class="account-message account-error"><?= htmlspecialchars($error) ?></div><?php endforeach; ?>
<section class="account-panel"><h2>Đăng ký tài khoản thí sinh</h2><p>Thí sinh tự đăng ký. Hệ thống tạo tài khoản và hồ sơ dự thi trong cùng một giao dịch.</p>
<form class="account-form" method="post"><input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>">
<label>Họ và tên<input name="name" required maxlength="100" value="<?= htmlspecialchars($_POST['name'] ?? '') ?>"></label>
<label>Tên đăng nhập<input name="username" required maxlength="50" autocomplete="username" value="<?= htmlspecialchars($_POST['username'] ?? '') ?>"></label>
<label>Mật khẩu<input type="password" name="password" required minlength="10" autocomplete="new-password"></label>
<label>Xác nhận mật khẩu<input type="password" name="confirm_password" required minlength="10" autocomplete="new-password"></label>
<label>CCCD / mã định danh<input name="cccd" required maxlength="20" inputmode="numeric"></label>
<label>Ngày sinh<input type="date" name="birth" required max="<?= date('Y-m-d') ?>"></label>
<label>Giới tính<select name="gender" required><option value="">Chọn</option><option>Nam</option><option>Nữ</option><option>Khác</option></select></label>
<label>Trường THCS<select name="school" required><option value="">Chọn trường</option><?php foreach ($schools as $s): ?><option value="<?= htmlspecialchars($s['maTruongTHCS']) ?>"><?= htmlspecialchars($s['tenTruong']) ?></option><?php endforeach; ?></select></label>
<label class="full">Địa chỉ<input name="address" maxlength="255"></label><div class="full"><button type="submit" name="account_type" value="candidate">Tạo tài khoản thí sinh</button></div></form></section>
<?php if ($isManager): ?><section class="account-panel"><h2>Tạo tài khoản cán bộ</h2><p>Chỉ cán bộ quản lý Sở mới thấy và sử dụng được chức năng này.</p><form class="account-form" method="post"><input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>"><input type="hidden" name="account_type" value="staff">
<label>Họ và tên<input name="name" required maxlength="100"></label><label>Tên đăng nhập<input name="username" required maxlength="50" autocomplete="username"></label>
<label>Mật khẩu tạm<input type="password" name="password" required minlength="10" autocomplete="new-password"></label><label>Xác nhận mật khẩu<input type="password" name="confirm_password" required minlength="10"></label>
<label>Vai trò<select name="staff_role" id="staff-role"><option value="VT_THPT">Cán bộ tuyển sinh trường THPT</option><option value="VT_THCS">Cán bộ Trường THCS</option><option value="VT_SO">Cán bộ quản lý Sở GD&amp;ĐT</option></select></label>
<label id="school-field">Trường THPT<select name="high_school"><option value="">Chọn trường phụ trách</option><?php foreach ($highSchools as $s): ?><option value="<?= htmlspecialchars($s['maTruongTHPT']) ?>"><?= htmlspecialchars($s['tenTruong']) ?></option><?php endforeach; ?></select></label>
<label id="thcs-field" hidden>Trường THCS<select name="middle_school"><option value="">Chọn trường THCS phụ trách</option><?php foreach ($schools as $s): ?><option value="<?= htmlspecialchars($s['maTruongTHCS']) ?>"><?= htmlspecialchars($s['tenTruong']) ?></option><?php endforeach; ?></select></label><div class="full"><button type="submit">Tạo tài khoản cán bộ</button></div></form></section><script>const role=document.getElementById('staff-role'),school=document.querySelector('#school-field select'),thcs=document.querySelector('#thcs-field select');function updateStaffFields(){school.required=role.value==='VT_THPT';document.getElementById('school-field').hidden=role.value!=='VT_THPT';thcs.required=role.value==='VT_THCS';document.getElementById('thcs-field').hidden=role.value!=='VT_THCS';}role.addEventListener('change',updateStaffFields);updateStaffFields();</script><?php endif; ?>
<?php if ($isManager): ?><section class="account-panel"><h2>Tài khoản trong hệ thống</h2><div style="overflow-x:auto"><table style="width:100%;border-collapse:collapse"><thead><tr><th style="text-align:left;padding:10px">Người dùng</th><th style="text-align:left;padding:10px">Vai trò / Trường</th><th style="text-align:left;padding:10px">Trạng thái</th><th></th></tr></thead><tbody><?php foreach ($managedUsers as $managed): ?><tr style="border-top:1px solid var(--border)"><td style="padding:10px"><?= htmlspecialchars($managed['hoTen']) ?><br><small><?= htmlspecialchars($managed['tenDangNhap']) ?></small></td><td style="padding:10px"><?= htmlspecialchars($managed['tenVaiTro'] ?? 'Chưa gán') ?><?= $managed['tenTruong'] ? '<br>' . htmlspecialchars($managed['tenTruong']) : '' ?></td><td style="padding:10px"><?= htmlspecialchars($managed['trangThaiTaiKhoan']) ?></td><td style="padding:10px"><?php if ($managed['trangThaiTaiKhoan'] !== 'Hoạt động'): ?><form method="post"><input type="hidden" name="csrf" value="<?= htmlspecialchars($_SESSION['csrf']) ?>"><input type="hidden" name="account_action" value="unlock"><input type="hidden" name="user_id" value="<?= htmlspecialchars($managed['maNguoiDung']) ?>"><button type="submit">Mở khóa</button></form><?php endif; ?></td></tr><?php endforeach; ?></tbody></table></div></section><?php endif; ?>
<?php require __DIR__ . '/includes/footer.php'; ?>
