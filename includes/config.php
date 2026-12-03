<?php
// Cấu hình giao diện dùng chung. Tích hợp DB/session hiện tại của nhóm tại đây.
if (!defined('DB_HOST')) define('DB_HOST', getenv('DB_HOST') ?: '127.0.0.1');
if (!defined('DB_PORT')) define('DB_PORT', getenv('DB_PORT') ?: '3306');
// Tên database được thống nhất cho toàn nhóm; chỉ host/tài khoản MySQL tùy máy.
if (!defined('DB_NAME')) define('DB_NAME', 'tuyen_sinh_10');
if (!defined('DB_USER')) define('DB_USER', getenv('DB_USER') ?: 'root');
if (!defined('DB_PASS')) define('DB_PASS', getenv('DB_PASS') ?: '');

if (session_status() === PHP_SESSION_NONE) {
    session_set_cookie_params([
        'httponly' => true,
        'secure' => !empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off',
        'samesite' => 'Lax',
    ]);
    session_start();
}
if (empty($_SESSION['csrf'])) $_SESSION['csrf'] = bin2hex(random_bytes(32));

function getDatabaseConnection(): PDO
{
    static $connection = null;
    if ($connection instanceof PDO) return $connection;
    if (!in_array('mysql', PDO::getAvailableDrivers(), true)) {
        throw new RuntimeException('PHP PDO MySQL driver (pdo_mysql) is not enabled.');
    }
    $dsn = 'mysql:host=' . DB_HOST . ';port=' . DB_PORT . ';dbname=' . DB_NAME . ';charset=utf8mb4';
    $connection = new PDO($dsn, DB_USER, DB_PASS, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false,
    ]);
    return $connection;
}

function databaseConnectionHint(?Throwable $error = null): string
{
    if (!in_array('mysql', PDO::getAvailableDrivers(), true)) {
        return 'PHP chưa bật driver pdo_mysql. Bật extension=pdo_mysql trong php.ini đang dùng bởi Apache, rồi khởi động lại Apache.';
    }
    $detail = $error ? $error->getMessage() : '';
    if (stripos($detail, 'Unknown database') !== false) {
        return 'Chưa có CSDL tuyen_sinh_10. Import database/tuyen_sinh_10.sql trong phpMyAdmin.';
    }
    if (stripos($detail, "doesn't exist") !== false || stripos($detail, 'Base table or view not found') !== false) {
        return 'CSDL đang thiếu bảng hoặc view theo schema chung. Xem database/README.md; import database/tuyen_sinh_10.sql cho máy mới hoặc chạy migration dành cho CSDL cũ.';
    }
    if (stripos($detail, 'Access denied') !== false) {
        return 'MySQL từ chối đăng nhập. Kiểm tra DB_USER và DB_PASS trong includes/config.php hoặc biến môi trường.';
    }
    if (stripos($detail, 'Connection refused') !== false || stripos($detail, 'actively refused') !== false) {
        return 'MySQL chưa chạy hoặc DB_HOST/port chưa đúng. Khởi động MySQL trong XAMPP và kiểm tra DB_HOST.';
    }
    return 'Lỗi MySQL: ' . ($detail ?: 'kiểm tra cấu hình kết nối trong includes/config.php.');
}

$scriptName = str_replace('\\', '/', $_SERVER['SCRIPT_NAME'] ?? '');
$insideModules = strpos($scriptName, '/modules/') !== false;
$insideModuleFolder = (bool)preg_match('~/modules/module[1-5]/~', $scriptName);
$baseUrl = $insideModuleFolder ? '../../' : ($insideModules ? '../' : '');
function groupSchoolsByWard(array $schools): array
{
    $groups = [];
    foreach ($schools as $school) {
        $wardName = trim((string)($school['tenPhuongXa'] ?? ''));
        $wardType = trim((string)($school['loaiDonVi'] ?? ''));
        $ward = $wardName !== '' ? trim($wardType . ' ' . $wardName) : 'Chưa cập nhật địa bàn';
        $groups[$ward][] = $school;
    }
    ksort($groups, SORT_NATURAL | SORT_FLAG_CASE);
    return $groups;
}

function getSchoolsWithLocality(PDO $pdo): array
{
    try {
        return $pdo->query(
            "SELECT thpt.*, px.tenPhuongXa, px.loaiDonVi
             FROM TRUONG_THPT thpt
             LEFT JOIN PHUONG_XA px ON px.maPhuongXa = thpt.maPhuongXa
             ORDER BY px.tenPhuongXa, thpt.tenTruong"
        )->fetchAll();
    } catch (PDOException $error) {
        // Keep older shared databases usable until the locality migration is imported.
        if ($error->getCode() !== '42S02' && $error->getCode() !== '42S22') {
            throw $error;
        }
        return $pdo->query(
            "SELECT thpt.*, NULL AS tenPhuongXa, NULL AS loaiDonVi
             FROM TRUONG_THPT thpt
             ORDER BY thpt.tenTruong"
        )->fetchAll();
    }
}

$siteName = 'Tuyển Sinh 10 TP.HCM';
$examName = 'Kỳ thi tuyển sinh lớp 10 TP.HCM';
$examLabel = static function (array $exam, bool $includeCode = false) use ($examName): string {
    $label = trim((string)($exam['tenKyThi'] ?? ''));
    if ($label === '') {
        $year = (int)($exam['namTuyenSinh'] ?? 0);
        if ($year === 0 && !empty($exam['ngayBatDau'])) {
            $year = (int)date('Y', strtotime((string)$exam['ngayBatDau']));
        }
        $label = $examName . ($year > 0 ? ' năm ' . $year : '');
    }
    if ($includeCode && !empty($exam['maKyThi']) && strpos($label, (string)$exam['maKyThi']) === false) {
        $label .= ' (' . (string)$exam['maKyThi'] . ')';
    }
    return $label;
};
$admissionYear = null;
$activeExamId = null;
try {
    $examQuery = getDatabaseConnection()->query("\n        SELECT maKyThi, tenKyThi, ngayBatDau, ngayKetThuc, YEAR(ngayBatDau) AS namTuyenSinh\n        FROM KY_THI\n        ORDER BY CASE\n                     WHEN DATE(ngayBatDau) >= CURRENT_DATE THEN 0\n                     WHEN trangThai IN ('Đang xét tuyển', 'Đang diễn ra', 'Đang mở')\n                          AND DATE(COALESCE(ngayKetThuc, ngayBatDau)) >= CURRENT_DATE THEN 1\n                     WHEN trangThai IN ('Đang xét tuyển', 'Đang diễn ra', 'Đang mở') THEN 2\n                     ELSE 3\n                 END,\n                 CASE WHEN DATE(ngayBatDau) >= CURRENT_DATE THEN ngayBatDau END ASC,\n                 ngayBatDau DESC, maKyThi DESC\n        LIMIT 1\n    ");
    $activeExam = $examQuery->fetch();
    if ($activeExam) {
        $activeExamId = $activeExam['maKyThi'];
        $admissionYear = (int)$activeExam['namTuyenSinh'];
        $examName = $examLabel($activeExam);
    }
} catch (Throwable $error) {
    // Giao diện vẫn tải được khi DB chưa sẵn sàng; backend nghiệp vụ sẽ báo lỗi kết nối cụ thể.
}
$publicPages = ['login.php', 'account.php', 'logout.php'];
$requestedPage = basename($scriptName);
if (preg_match('~/modules/(module[1-5])(?:/index\.php)?$~', $scriptName, $moduleMatch)) {
    $requestedPage = $moduleMatch[1] . '.php';
}
if (!isset($_SESSION['maNguoiDung']) && !in_array($requestedPage, $publicPages, true)) {
    header('Location: ' . $baseUrl . 'login.php');
    exit;
}
$requiredRoles = [
    'module1.php' => ['VT_SO', 'VT_THCS', 'VT_TS'],
    'module2.php' => ['VT_SO'],
    'module3.php' => ['VT_SO'],
    'module4.php' => ['VT_SO', 'VT_TS', 'VT_HDT', 'VT_HDPK'],
    'module5.php' => ['VT_SO', 'VT_THPT'],
];
if (isset($requiredRoles[$requestedPage]) && !in_array($_SESSION['vaiTro'] ?? '', $requiredRoles[$requestedPage], true)) {
    http_response_code(403);
    exit('<!doctype html><html lang="vi"><meta charset="utf-8"><title>Không có quyền</title><body style="font:16px Arial;padding:48px;color:#172b43"><h1>Không có quyền truy cập</h1><p>Tài khoản hiện tại không được phép mở chức năng này.</p><a href="' . htmlspecialchars($baseUrl ?? '') . 'index.php">Quay về trang chủ</a></body></html>');
}
$currentUser = $_SESSION['user'] ?? [
    'name' => 'Khách',
    'role' => 'Chưa đăng nhập',
];
if (isset($_SESSION['hoTen'], $_SESSION['vaiTro'])) {
    $currentUser = ['name' => $_SESSION['hoTen'], 'role' => [
        'VT_SO' => 'Cán bộ quản lý Sở GD&ĐT',
        'VT_THCS' => 'Cán bộ Trường THCS',
        'VT_THPT' => 'Cán bộ tuyển sinh trường',
        'VT_HDT' => 'Hội đồng thi',
        'VT_HDPK' => 'Hội đồng phúc khảo',
        'VT_TS' => 'Thí sinh',
    ][$_SESSION['vaiTro']] ?? $_SESSION['vaiTro']];
}
$currentPage = $currentPage ?? 'dashboard';
