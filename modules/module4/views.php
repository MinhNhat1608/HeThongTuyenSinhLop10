<?php
// modules/module4/views.php
// Tầng Boundary - 4 Use Case của Module 4:
// GD_PhanQuyen, GD_TraCuuDiemThi, GD_CapNhatDiem, GD_CapNhat

$currentPage = 'module4';
$pageTitle = 'Điểm & Phúc khảo';

require_once __DIR__ . '/backend.php';

if (!function_exists('m4H')) {
    function m4H($v): string
    {
        return htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8');
    }
}

if (!function_exists('m4Url')) {
    function m4Url(array $params = []): string
    {
        global $baseUrl;
        $filtered = array_filter($params, static fn($v) => $v !== '' && $v !== null);
        return ($baseUrl ?? '../../') . 'modules/module4/index.php'
            . ($filtered ? '?' . http_build_query($filtered) : '');
    }
}

$ucMap = [
    'phanquyen' => 'phan-quyen',
    'tracuu'    => 'tra-cuu',
    'diemthi'   => 'cap-nhat-diem',
    'phuckhao'  => 'phuc-khao',
];
$rawUc = trim((string)($_REQUEST['uc'] ?? ''));
$uc = $ucMap[$rawUc] ?? $rawUc;

$ucConfig = [
    'phan-quyen'    => ['title' => 'Phân quyền người dùng',    'perm' => 'Q_PQ_ND'],
    'tra-cuu'       => ['title' => 'Tra cứu điểm thi & kết quả', 'perm' => 'Q_TC_DIEM'],
    'cap-nhat-diem' => ['title' => 'Cập nhật điểm thi',        'perm' => 'Q_CN_DIEM'],
    'phuc-khao'     => ['title' => 'Cập nhật điểm phúc khảo',  'perm' => 'Q_CN_PK'],
];

if (!isset($ucConfig[$uc])) {
    header('Location: ' . m4Url());
    exit;
}
$pageTitle = $ucConfig[$uc]['title'];

$currentUserId = (string)($_SESSION['maNguoiDung'] ?? '');
$currentRole = (string)($_SESSION['vaiTro'] ?? '');
$csrfToken = (string)($_SESSION['csrf'] ?? '');

$dbError = null;
$pdo = null;
$ctrlPhanQuyen = null;
$ctrlTraCuu = null;
$ctrlCapNhat = null;
$ctrlPhucKhao = null;
$userPerms = [];

try {
    $pdo = getModule4PDO();
    $ctrlPhanQuyen = new Ctrl_PhanQuyen($pdo);
    $ctrlTraCuu = new Ctrl_TraCuu($pdo);
    $ctrlCapNhat = new Ctrl_CapNhat($pdo);
    $ctrlPhucKhao = new Ctrl_CapNhatDiemPhucKhao($pdo);
    $userAuth = $ctrlPhanQuyen->LayQuyenCuaNguoiDung($currentUserId);
    $userPerms = $userAuth['quyen'];
} catch (Throwable $e) {
    $dbError = 'Lỗi kết nối cơ sở dữ liệu: ' . databaseConnectionHint($e);
}

$requiredPerm = $ucConfig[$uc]['perm'];
if (!$dbError && !in_array($requiredPerm, $userPerms, true)) {
    http_response_code(403);
    exit('<!doctype html><html lang="vi"><meta charset="utf-8"><title>Không có quyền</title><body style="font:16px Arial;padding:48px;color:#172b43"><h1>Không có quyền truy cập</h1><p>Tài khoản hiện tại không được cấp quyền "' . m4H($ucConfig[$uc]['title']) . '".</p><a href="' . m4H(m4Url()) . '">Quay lại</a></body></html>');
}

$_SESSION['m4_preview'] = $_SESSION['m4_preview'] ?? [];
$flashSuccess = $_SESSION['m4_flash_ok'] ?? null;
$flashError = $_SESSION['m4_flash_err'] ?? null;
unset($_SESSION['m4_flash_ok'], $_SESSION['m4_flash_err']);

// ============================================================================
// XỬ LÝ TẢI FILE (PDF / CSV / XLSX) TRƯỚC KHI XUẤT HTML
// ============================================================================
if (!$dbError && $uc === 'tra-cuu' && ($_GET['download'] ?? '') === 'pdf') {
    try {
        $maKyThi = trim((string)($_GET['maKyThi'] ?? ''));
        $ctrlTraCuu->TaiPhieuBaoDiem($currentUserId, $maKyThi !== '' ? $maKyThi : null);
    } catch (Throwable $e) {
        $flashError = $e->getMessage();
    }
}

$selectedKyThi = trim((string)($_REQUEST['maKyThi'] ?? ''));
$selectedSite = trim((string)($_REQUEST['diemthi'] ?? ''));
$selectedMon = trim((string)($_REQUEST['mon'] ?? ''));
$selectedBag = trim((string)($_REQUEST['tui'] ?? ''));
$isAppeal = ($uc === 'phuc-khao');
$dsKyThi = [];
if (!$dbError && ($uc === 'cap-nhat-diem' || $isAppeal)) {
    try {
        $ctrlInit = $isAppeal ? $ctrlPhucKhao : $ctrlCapNhat;
        $dsKyThi = $ctrlInit->layDanhSachKyThi();
        if ($dsKyThi && ($selectedKyThi === '' || !in_array($selectedKyThi, array_column($dsKyThi, 'maKyThi'), true))) {
            $selectedKyThi = $dsKyThi[0]['maKyThi'];
        }
    } catch (Throwable $e) {
        $dbError = 'Không thể truy xuất danh sách kỳ thi: ' . databaseConnectionHint($e);
    }
}
$bagArgs = ['uc' => $uc, 'maKyThi' => $selectedKyThi, 'diemthi' => $selectedSite, 'mon' => $selectedMon, 'tui' => $selectedBag];
$previewKey = implode('|', [$currentUserId, $uc, $selectedKyThi, $selectedSite, $selectedMon, $selectedBag]);

if (!$dbError && ($uc === 'cap-nhat-diem' || $isAppeal) && isset($_GET['download']) && $selectedBag !== '') {
    try {
        $papers = $isAppeal
            ? $ctrlPhucKhao->layThongTinCapNhat($selectedBag)
            : $ctrlCapNhat->layThongTinCapNhat($selectedBag);

        if (!$papers) {
            throw new RuntimeException('Không tìm thấy bài thi trong túi bài đã chọn.');
        }

        $dl = (string)$_GET['download'];
        if ($dl === 'csv-kiem-thu') {
            $safeBag = preg_replace('/[^A-Za-z0-9_-]/', '', $selectedBag);
            $testFile = __DIR__ . '/../../assets/CSV_Module4/' . ($isAppeal ? 'PhucKhao/phuckhao_' : 'DiemThi/diemthi_') . $safeBag . '.csv';
            if (is_file($testFile)) {
                header('Content-Type: text/csv; charset=UTF-8');
                header('Content-Disposition: attachment; filename="' . basename($testFile) . '"');
                readfile($testFile);
                exit;
            }
            $dl = 'mau-csv';
        }

        $headers = $isAppeal
            ? ['maBaiThi', 'maPhach', 'diemPhucKhao', 'bienBanGiaiTrinh']
            : ['maPhach', 'diem'];
        $rows = [];
        foreach ($papers as $p) {
            if ($isAppeal) {
                $rows[] = [$p['maBaiThi'], (string)$p['maPhach'], (string)$p['diemBanDau'], ''];
            } else {
                $rows[] = [(string)$p['maPhach'], $p['diem'] !== null ? (string)$p['diem'] : '8.0'];
            }
        }

        $baseName = ($isAppeal ? 'Mau_PhucKhao_' : 'Mau_DiemThi_') . preg_replace('/[^A-Za-z0-9_-]/', '', $selectedBag);
        if ($dl === 'mau-xlsx') {
            $bin = m4BuildXlsx($headers, $rows);
            header('Content-Type: application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
            header('Content-Disposition: attachment; filename="' . $baseName . '.xlsx"');
            header('Content-Length: ' . strlen($bin));
            echo $bin;
            exit;
        }
        if ($dl === 'mau-csv') {
            header('Content-Type: text/csv; charset=UTF-8');
            header('Content-Disposition: attachment; filename="' . $baseName . '.csv"');
            $out = fopen('php://output', 'w');
            fwrite($out, "\xEF\xBB\xBF");
            fputcsv($out, $headers);
            foreach ($rows as $r) {
                fputcsv($out, $r);
            }
            fclose($out);
            exit;
        }
    } catch (Throwable $e) {
        $flashError = $e->getMessage();
    }
}

// ============================================================================
// XỬ LÝ CÁC POST ACTION THEO TỪNG USE CASE
// ============================================================================
if (!$dbError && $_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = trim((string)($_POST['action'] ?? ''));
    try {
        if (!hash_equals($csrfToken, (string)($_POST['csrf'] ?? ''))) {
            throw new RuntimeException('Phiên làm việc đã hết hạn hoặc CSRF không hợp lệ. Vui lòng tải lại trang.');
        }

        if ($uc === 'phan-quyen') {
            if ($action === 'luu_phan_quyen') {
                $targetUser = trim((string)($_POST['maNguoiDung'] ?? ''));
                $newRole = trim((string)($_POST['maVaiTro'] ?? ''));
                $schoolTHPT = trim((string)($_POST['maTruongTHPT'] ?? ''));
                $schoolTHCS = trim((string)($_POST['maTruongTHCS'] ?? ''));
                $res = $ctrlPhanQuyen->CapNhatPhanQuyen($targetUser, $newRole, $currentUserId, $schoolTHPT, $schoolTHCS);
                $_SESSION['m4_flash_ok'] = 'Phân quyền người dùng thành công: ' . $res['user']['hoTen'] . ' → ' . $res['role']['tenVaiTro'] . '.';
                header('Location: ' . m4Url(['uc' => 'phan-quyen']));
                exit;
            } elseif ($action === 'cap_nhat_quyen_vai_tro') {
                $roleId = trim((string)($_POST['maVaiTroConfig'] ?? ''));
                $permsSelected = is_array($_POST['quyen'] ?? null) ? $_POST['quyen'] : [];
                $ctrlPhanQuyen->CapNhatQuyenVaiTro($roleId, $permsSelected, $currentUserId);
                $_SESSION['m4_flash_ok'] = 'Cập nhật danh sách quyền cho vai trò ' . $roleId . ' thành công.';
                header('Location: ' . m4Url(['uc' => 'phan-quyen', 'roleConfig' => $roleId]));
                exit;
            }
        } elseif ($uc === 'cap-nhat-diem') {
            $papers = $ctrlCapNhat->layThongTinCapNhat($selectedBag);
            if ($action === 'upload_diem') {
                unset($_SESSION['m4_preview'][$previewKey]);
                $checked = $ctrlCapNhat->docVaKiemTraFile($_FILES['fileDiem'] ?? [], $papers);
                $_SESSION['m4_preview'][$previewKey] = $checked;
            } elseif ($action === 'huy_cap_nhat') {
                unset($_SESSION['m4_preview'][$previewKey]);
                $_SESSION['m4_flash_ok'] = 'Đã hủy thao tác cập nhật điểm.';
                header('Location: ' . m4Url($bagArgs));
                exit;
            } elseif ($action === 'xac_nhan_diem') {
                $preview = $_SESSION['m4_preview'][$previewKey] ?? [];
                $count = $ctrlCapNhat->capNhatDiemThi($preview, $selectedBag, $currentUserId);
                unset($_SESSION['m4_preview'][$previewKey]);
                $_SESSION['m4_flash_ok'] = "Cập nhật điểm thi thành công ({$count} bài thi đã chuyển sang trạng thái 'Đã cập nhật điểm').";
                header('Location: ' . m4Url($bagArgs));
                exit;
            } elseif ($action === 'chot_diem_tui') {
                $count = $ctrlCapNhat->chotDiemTuiBai($selectedBag, $currentUserId);
                unset($_SESSION['m4_preview'][$previewKey]);
                $_SESSION['m4_flash_ok'] = "Đã chốt điểm chính thức cho {$count} bài thi trong túi {$selectedBag}.";
                header('Location: ' . m4Url($bagArgs));
                exit;
            }
        } elseif ($uc === 'phuc-khao') {
            $papers = $ctrlPhucKhao->layThongTinCapNhat($selectedBag);
            if ($action === 'upload_phuc_khao') {
                unset($_SESSION['m4_preview'][$previewKey]);
                $checked = $ctrlPhucKhao->docVaKiemTraFile($_FILES['filePhucKhao'] ?? [], $papers);
                $_SESSION['m4_preview'][$previewKey] = $checked;
            } elseif ($action === 'huy_phuc_khao') {
                unset($_SESSION['m4_preview'][$previewKey]);
                $_SESSION['m4_flash_ok'] = 'Đã hủy upload file điểm phúc khảo.';
                header('Location: ' . m4Url($bagArgs));
                exit;
            } elseif ($action === 'xac_nhan_phuc_khao') {
                $preview = $_SESSION['m4_preview'][$previewKey] ?? [];
                $count = $ctrlPhucKhao->capNhatDiemPhucKhao($preview, $selectedBag, $currentUserId);
                unset($_SESSION['m4_preview'][$previewKey]);
                $_SESSION['m4_flash_ok'] = "Cập nhật điểm phúc khảo thành công ({$count} bài thi).";
                header('Location: ' . m4Url($bagArgs));
                exit;
            }
        }
    } catch (Throwable $e) {
        $flashError = $e instanceof PDOException
            ? 'Lỗi kết nối hoặc giao tác cơ sở dữ liệu: ' . databaseConnectionHint($e)
            : $e->getMessage();
    }
}

// ============================================================================
// NẠP DỮ LIỆU HIỂN THỊ CHO TỪNG BOUNDARY
// ============================================================================
$dsUsers = [];
$dsRoles = [];
$dsQuyen = [];
$dsTruongTHPT = [];
$dsTruongTHCS = [];
$targetUserId = trim((string)($_REQUEST['mand'] ?? ''));
$targetUserInfo = null;
$roleConfigId = trim((string)($_REQUEST['roleConfig'] ?? ''));

$dsKyThiTS = [];
$traCuuStatus = null;
$traCuuData = null;

$dsSites = [];
$dsMons = [];
$dsBags = [];
$papers = [];
$previewRows = [];
$hasPreviewErrors = false;
$testCsvPath = '';

$logs = [];

if (!$dbError) {
    try {
        if ($uc === 'phan-quyen') {
            $dsUsers = $ctrlPhanQuyen->LayDSNguoiDung();
            $dsRoles = $ctrlPhanQuyen->LayDSVaiTro();
            $dsQuyen = $ctrlPhanQuyen->LayDSQuyen();
            $dsTruongTHPT = getSchoolsWithLocality($pdo);
            $dsTruongTHCS = $pdo->query("SELECT maTruongTHCS, tenTruong FROM TRUONG_THCS ORDER BY tenTruong")->fetchAll();
            if ($targetUserId !== '') {
                $targetUserInfo = $ctrlPhanQuyen->LayThongTinPhanQuyen($targetUserId);
            }
        } elseif ($uc === 'tra-cuu') {
            $dsKyThiTS = $ctrlTraCuu->LayCacKyThiCuaThiSinh($currentUserId);
            $traCuuStatus = $ctrlTraCuu->KiemTraTrangThaiCongBo($currentUserId, $selectedKyThi !== '' ? $selectedKyThi : null);
            if ($traCuuStatus['congBo']) {
                $selectedKyThi = $traCuuStatus['hoSo']['maKyThi'];
                $traCuuData = $ctrlTraCuu->LayDuLieuPhieuBaoDiem($currentUserId, $selectedKyThi);
            } elseif (!empty($traCuuStatus['hoSo']['maKyThi']) && $selectedKyThi === '') {
                $selectedKyThi = $traCuuStatus['hoSo']['maKyThi'];
            }
        } else {
            $ctrl = $isAppeal ? $ctrlPhucKhao : $ctrlCapNhat;
            $dsSites = $ctrl->layDanhSachDiemThi($selectedKyThi);
            if ($selectedSite !== '' && !in_array($selectedSite, array_column($dsSites, 'maDiaDiem'), true)) {
                $selectedSite = '';
            }
            if ($selectedSite !== '') {
                $dsMons = $ctrl->layDanhSachMonThi($selectedSite, $selectedKyThi);
                if ($selectedMon !== '' && !in_array($selectedMon, array_column($dsMons, 'maMon'), true)) {
                    $selectedMon = '';
                }
            } else {
                $selectedMon = '';
            }
            if ($selectedSite !== '' && $selectedMon !== '') {
                $dsBags = $ctrl->layDanhSachTuiBai($selectedSite, $selectedMon, $selectedKyThi);
            } else {
                $selectedBag = '';
            }
            if ($selectedBag !== '' && in_array($selectedBag, array_column($dsBags, 'maTuiBaiThi'), true)) {
                $papers = $ctrl->layThongTinCapNhat($selectedBag);
                $safeBag = preg_replace('/[^A-Za-z0-9_-]/', '', $selectedBag);
                $candidatePath = __DIR__ . '/../../assets/CSV_Module4/' . ($isAppeal ? 'PhucKhao/phuckhao_' : 'DiemThi/diemthi_') . $safeBag . '.csv';
                if (is_file($candidatePath)) {
                    $testCsvPath = $candidatePath;
                }
            }
            $bagArgs = ['uc' => $uc, 'maKyThi' => $selectedKyThi, 'diemthi' => $selectedSite, 'mon' => $selectedMon, 'tui' => $selectedBag];
            $previewRows = $_SESSION['m4_preview'][$previewKey] ?? [];
            $hasPreviewErrors = (bool)array_filter($previewRows, static fn($r) => ($r['error'] ?? '') !== '');
        }

        if ($uc !== 'tra-cuu') {
            $logActions = match ($uc) {
                'phan-quyen'    => ['PHAN_QUYEN_NGUOI_DUNG', 'CAP_NHAT_QUYEN_VAI_TRO'],
                'cap-nhat-diem' => ['CAP_NHAT_DIEM_THI', 'CHOT_DIEM_THI'],
                'phuc-khao'     => ['CAP_NHAT_DIEM_PHUC_KHAO'],
                default         => [],
            };
            if ($logActions) {
                $placeholders = implode(',', array_fill(0, count($logActions), '?'));
                $stmtLog = $pdo->prepare(
                    "SELECT nk.thoiGian, nk.thaoTac, nk.noiDung, nk.maNguoiDung, nd.hoTen
                     FROM NHAT_KY_HE_THONG nk
                     LEFT JOIN NGUOI_DUNG nd ON nd.maNguoiDung = nk.maNguoiDung
                     WHERE nk.thaoTac IN ({$placeholders})
                     ORDER BY nk.maNhatKy DESC
                     LIMIT 30"
                );
                $stmtLog->execute($logActions);
                $logs = $stmtLog->fetchAll();
            }
        }
    } catch (Throwable $e) {
        $dbError = 'Không thể truy xuất dữ liệu: ' . databaseConnectionHint($e);
    }
}

require __DIR__ . '/../../includes/header.php';
?>
<style>
.m4-panel{background:#fff;border:1px solid var(--border);border-radius:14px;padding:22px;margin-bottom:18px;box-shadow:var(--shadow)}
.m4-panel-head{display:flex;justify-content:space-between;align-items:flex-start;gap:12px;flex-wrap:wrap;margin-bottom:14px}
.m4-panel-head h2{margin:0;font-size:18px;color:var(--navy)}
.m4-panel-head p{margin:4px 0 0;color:var(--muted);font-size:13px}
.m4-scroll{overflow-x:auto}
.m4-table{width:100%;border-collapse:collapse;font-size:13.5px}
.m4-table th,.m4-table td{padding:10px 12px;border-bottom:1px solid var(--border);text-align:left;vertical-align:top}
.m4-table th{background:#f4f7fb;color:var(--navy);font-weight:600;white-space:nowrap}
.m4-table tr.is-error td{background:#fff5f5}
.m4-btn{display:inline-flex;align-items:center;gap:6px;padding:9px 15px;border:0;border-radius:8px;background:var(--blue);color:#fff;font:inherit;font-weight:600;text-decoration:none;cursor:pointer}
.m4-btn:hover{filter:brightness(1.06)}
.m4-btn:disabled{opacity:.5;cursor:not-allowed}
.m4-btn-secondary{background:#eef4fa;color:var(--navy)}
.m4-btn-success{background:var(--green)}
.m4-btn-danger{background:var(--red)}
.m4-btn-sm{padding:6px 11px;font-size:12.5px}
.m4-alert{padding:13px 16px;border-radius:10px;margin-bottom:16px;font-size:14px;line-height:1.5}
.m4-alert-ok{background:#ecfdf3;border:1px solid #bbf7d0;color:#166534}
.m4-alert-err{background:#fff1f2;border:1px solid #fecdd3;color:#9f1239}
.m4-alert-info{background:#eff6ff;border:1px solid #bfdbfe;color:#1e3a8a}
.m4-form-row{display:flex;gap:12px;flex-wrap:wrap;align-items:flex-end}
.m4-field{display:flex;flex-direction:column;gap:5px;min-width:210px}
.m4-field label{font-size:12.5px;font-weight:600;color:var(--navy)}
.m4-field select,.m4-field input[type=text],.m4-field input[type=file]{padding:9px 11px;border:1px solid #cbd5e1;border-radius:8px;font:inherit;background:#fff}
.m4-badge{display:inline-block;padding:3px 9px;border-radius:999px;font-size:12px;font-weight:600}
.m4-badge-blue{background:#e8f2fb;color:#1d5d90}
.m4-badge-green{background:#dcfce7;color:#166534}
.m4-badge-amber{background:#fef3c7;color:#92400e}
.m4-badge-red{background:#fee2e2;color:#991b1b}
.m4-badge-gray{background:#f1f5f9;color:#475569}
.m4-perm-box{background:#f8fafc;border:1px solid var(--border);border-radius:10px;padding:12px 14px;margin:12px 0}
.m4-check-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(250px,1fr));gap:10px;margin:12px 0}
.m4-check-item{display:flex;gap:8px;align-items:flex-start;padding:10px;border:1px solid var(--border);border-radius:8px;background:#fff}
.m4-slip-head{border-bottom:2px solid var(--navy);padding-bottom:12px;margin-bottom:16px;display:flex;justify-content:space-between;flex-wrap:wrap;gap:12px}
.m4-result-sheet{overflow:hidden;padding:0}
.m4-result-hero{display:flex;justify-content:space-between;align-items:flex-start;gap:18px;padding:25px 28px;background:linear-gradient(115deg,#123b65,#1d5d90);color:#fff}
.m4-result-eyebrow{font-size:11px;font-weight:700;letter-spacing:.11em;text-transform:uppercase;opacity:.78}
.m4-result-hero h2{margin:6px 0;font-size:22px;color:#fff}
.m4-result-hero p{margin:0;color:rgba(255,255,255,.8);font-size:13px}
.m4-result-status{display:inline-flex;align-items:center;gap:8px;padding:9px 13px;border-radius:999px;background:#fff;color:#166534;font-size:13px;font-weight:700;white-space:nowrap}
.m4-result-status.is-fail{color:#9a3412}
.m4-result-body{padding:22px 26px}
.m4-result-identity{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:12px;padding:0 0 20px;border-bottom:1px solid var(--border)}
.m4-result-identity div{min-width:0}
.m4-result-identity small{display:block;margin-bottom:5px;color:var(--muted);font-size:11px;text-transform:uppercase;letter-spacing:.04em}
.m4-result-identity strong{display:block;color:var(--navy);font-size:14px;overflow-wrap:anywhere}
.m4-result-metrics{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px;margin:19px 0 24px}
.m4-result-metric{padding:15px 17px;border:1px solid var(--border);border-radius:12px;background:#f8fafc}
.m4-result-metric span{display:block;color:var(--muted);font-size:12px}
.m4-result-metric strong{display:block;margin-top:5px;color:var(--navy);font-size:25px;line-height:1.1}
.m4-result-section{margin-top:22px}
.m4-result-section h3{margin:0 0 12px;color:var(--navy);font-size:16px}
.m4-score-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(165px,1fr));gap:12px}
.m4-score-card{padding:15px;border:1px solid var(--border);border-radius:12px;background:#fff}
.m4-score-card-top{display:flex;justify-content:space-between;align-items:center;gap:8px;color:var(--muted);font-size:12px}
.m4-score-card-top strong{color:var(--navy);font-size:14px}
.m4-score-value{display:block;margin:12px 0 5px;color:#1d5d90;font-size:32px;font-weight:800;line-height:1}
.m4-score-detail{color:var(--muted);font-size:11px;line-height:1.5}
.m4-admission-box{display:flex;justify-content:space-between;gap:16px;align-items:center;padding:16px 18px;border:1px solid #bfdbfe;border-radius:12px;background:#eff6ff}
.m4-admission-box strong{display:block;color:var(--navy);font-size:14px}
.m4-admission-box p{margin:4px 0 0;color:#475569;font-size:12px}
.m4-result-actions{display:flex;gap:10px;flex-wrap:wrap;margin-top:22px}
@media(max-width:760px){.m4-result-identity{grid-template-columns:repeat(2,minmax(0,1fr))}.m4-result-hero{padding:20px;flex-direction:column}.m4-result-body{padding:18px}}
@media(max-width:480px){.m4-result-identity,.m4-result-metrics{grid-template-columns:1fr}.m4-result-status{white-space:normal}.m4-result-actions .m4-btn{width:100%;justify-content:center}}
@media print{
    body *{visibility:hidden}
    #phieuBaoDiem,#phieuBaoDiem *{visibility:visible}
    #phieuBaoDiem{position:absolute;left:0;top:0;width:100%;border:0;box-shadow:none}
    .m4-no-print{display:none!important}
}
</style>

<div class="page-heading m4-no-print">
    <div>
        <h1><?= m4H($pageTitle) ?></h1>
        <p><a class="m4-back" href="<?= m4H(m4Url()) ?>"><span class="back-chevron" aria-hidden="true"></span>Quay lại Điểm &amp; Phúc khảo</a></p>
    </div>
</div>

<?php if ($dbError): ?>
    <div class="m4-alert m4-alert-err"><?= m4H($dbError) ?></div>
<?php endif; ?>
<?php if ($flashSuccess): ?>
    <div class="m4-alert m4-alert-ok"><?= m4H($flashSuccess) ?></div>
<?php endif; ?>
<?php if ($flashError): ?>
    <div class="m4-alert m4-alert-err"><?= m4H($flashError) ?></div>
<?php endif; ?>

<?php if (!$dbError && $uc === 'phan-quyen'): ?>
<!-- ========================================================================
     BOUNDARY: GD_PhanQuyen (Use Case: Phân quyền người dùng)
========================================================================= -->
<div class="m4-panel">
    <div class="m4-panel-head">
        <div>
            <h2>Danh sách người dùng &amp; quyền hiện tại</h2>
            <p>Chọn người dùng để cấp hoặc điều chỉnh vai trò trong bảng <code>NGUOI_DUNG_VAI_TRO</code>.</p>
        </div>
    </div>
    <div class="m4-scroll">
        <table class="m4-table">
            <thead>
                <tr>
                    <th>Mã ND</th>
                    <th>Họ tên</th>
                    <th>Tên đăng nhập</th>
                    <th>Trạng thái</th>
                    <th>Vai trò hiện tại</th>
                    <th>Quyền tương ứng</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
            <?php foreach ($dsUsers as $u): ?>
                <tr>
                    <td><code><?= m4H($u['maNguoiDung']) ?></code></td>
                    <td>
                        <strong><?= m4H($u['hoTen']) ?></strong>
                        <?php if (!empty($u['tenTruongTHPT'])): ?>
                            <br><small style="color:var(--muted)"><?= m4H($u['tenTruongTHPT']) ?></small>
                        <?php elseif (!empty($u['tenTruongTHCS'])): ?>
                            <br><small style="color:var(--muted)"><?= m4H($u['tenTruongTHCS']) ?></small>
                        <?php endif; ?>
                    </td>
                    <td><?= m4H($u['tenDangNhap']) ?></td>
                    <td>
                        <span class="m4-badge <?= $u['trangThaiTaiKhoan'] === 'Hoạt động' ? 'm4-badge-green' : 'm4-badge-red' ?>">
                            <?= m4H($u['trangThaiTaiKhoan']) ?>
                        </span>
                    </td>
                    <td><span class="m4-badge m4-badge-blue"><?= m4H($u['tenVaiTroChinh']) ?></span></td>
                    <td>
                        <?php if ($u['dsQuyen']): ?>
                            <?php foreach ($u['dsQuyen'] as $q): ?>
                                <span class="m4-badge m4-badge-gray" style="margin:2px 2px 2px 0"><?= m4H($q['tenQuyen']) ?></span>
                            <?php endforeach; ?>
                        <?php else: ?>
                            <span style="color:var(--muted)">Chưa có quyền</span>
                        <?php endif; ?>
                    </td>
                    <td>
                        <?php if ($u['maNguoiDung'] !== $currentUserId && $u['trangThaiTaiKhoan'] === 'Hoạt động'): ?>
                            <a class="m4-btn m4-btn-sm" href="<?= m4H(m4Url(['uc' => 'phan-quyen', 'mand' => $u['maNguoiDung']])) ?>#form-phan-quyen">
                                Phân quyền
                            </a>
                        <?php else: ?>
                            <span style="color:var(--muted)">—</span>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
</div>

<?php if ($targetUserInfo && $targetUserInfo['maNguoiDung'] !== $currentUserId): ?>
<?php
$rolePermMap = [];
foreach ($dsRoles as $r) {
    $rolePermMap[$r['maVaiTro']] = array_map(
        static fn($q) => ['maQuyen' => $q['maQuyen'], 'tenQuyen' => $q['tenQuyen'], 'moTa' => $q['moTa']],
        $r['dsQuyen']
    );
}
$postedRole = trim((string)($_POST['maVaiTro'] ?? ($targetUserInfo['maVaiTroChinh'] ?? '')));
?>
<div class="m4-panel" id="form-phan-quyen">
    <div class="m4-panel-head">
        <div>
            <h2>Phân quyền tài khoản: <?= m4H($targetUserInfo['hoTen']) ?> (<?= m4H($targetUserInfo['tenDangNhap']) ?>)</h2>
            <p>Vai trò hiện tại: <strong><?= m4H($targetUserInfo['tenVaiTroChinh']) ?></strong> — Chọn vai trò mới để xem trước quyền hạn trước khi lưu.</p>
        </div>
    </div>

    <form method="post" action="<?= m4H(m4Url(['uc' => 'phan-quyen', 'mand' => $targetUserInfo['maNguoiDung']])) ?>">
        <input type="hidden" name="csrf" value="<?= m4H($csrfToken) ?>">
        <input type="hidden" name="action" value="luu_phan_quyen">
        <input type="hidden" name="maNguoiDung" value="<?= m4H($targetUserInfo['maNguoiDung']) ?>">

        <div class="m4-form-row">
            <div class="m4-field" style="min-width:260px">
                <label for="m4RoleSelect">Vai trò cần cấp</label>
                <select name="maVaiTro" id="m4RoleSelect" onchange="m4UpdateRolePreview()">
                    <option value="">-- Chọn vai trò cần phân quyền --</option>
                    <?php foreach ($dsRoles as $r): ?>
                        <option value="<?= m4H($r['maVaiTro']) ?>" <?= $postedRole === $r['maVaiTro'] ? 'selected' : '' ?>>
                            <?= m4H($r['tenVaiTro']) ?> (<?= m4H($r['maVaiTro']) ?>)
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>

            <div class="m4-field" id="m4ThptField" style="min-width:260px" hidden>
                <label for="m4ThptSelect">Trường THPT phụ trách (nếu là Cán bộ THPT)</label>
                <select name="maTruongTHPT" id="m4ThptSelect">
                    <option value="">-- Chọn trường THPT --</option>
                    <?php foreach (groupSchoolsByWard($dsTruongTHPT) as $ward => $wardSchools): ?>
                        <optgroup label="<?= m4H($ward) ?>">
                            <?php foreach ($wardSchools as $thpt): ?>
                                <option value="<?= m4H($thpt['maTruongTHPT']) ?>" <?= ($targetUserInfo['maTruongTHPT'] ?? '') === $thpt['maTruongTHPT'] ? 'selected' : '' ?>><?= m4H($thpt['tenTruong']) ?></option>
                            <?php endforeach; ?>
                        </optgroup>
                    <?php endforeach; ?>
                </select>
            </div>

            <div class="m4-field" id="m4ThcsField" style="min-width:260px" hidden>
                <label for="m4ThcsSelect">Trường THCS phụ trách (nếu là Cán bộ THCS)</label>
                <select name="maTruongTHCS" id="m4ThcsSelect">
                    <option value="">-- Chọn trường THCS --</option>
                    <?php foreach ($dsTruongTHCS as $thcs): ?>
                        <option value="<?= m4H($thcs['maTruongTHCS']) ?>" <?= ($targetUserInfo['maTruongTHCS'] ?? '') === $thcs['maTruongTHCS'] ? 'selected' : '' ?>>
                            <?= m4H($thcs['tenTruong']) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </div>
        </div>

        <div class="m4-perm-box" id="m4RolePreviewBox">
            <strong>Thông tin phân quyền dự kiến:</strong>
            <div id="m4RolePreviewContent" style="margin-top:6px;color:var(--text)"></div>
        </div>

        <div style="display:flex;gap:10px;flex-wrap:wrap">
            <button type="submit" class="m4-btn m4-btn-success" onclick="return confirm('Xác nhận lưu thông tin phân quyền cho người dùng này?')">
                Lưu phân quyền
            </button>
            <a class="m4-btn m4-btn-secondary" href="<?= m4H(m4Url(['uc' => 'phan-quyen'])) ?>">Hủy</a>
        </div>
    </form>
</div>
<script>
const m4RolePerms = <?= json_encode($rolePermMap, JSON_UNESCAPED_UNICODE) ?>;
function m4UpdateRolePreview() {
    const role = document.getElementById('m4RoleSelect').value;
    const box = document.getElementById('m4RolePreviewContent');
    document.getElementById('m4ThptField').hidden = (role !== 'VT_THPT');
    document.getElementById('m4ThcsField').hidden = (role !== 'VT_THCS');
    if (!role) {
        box.innerHTML = '<span style="color:#9f1239">Chưa chọn vai trò. Vui lòng chọn vai trò cần phân quyền.</span>';
        return;
    }
    const perms = m4RolePerms[role] || [];
    if (!perms.length) {
        box.innerHTML = '<span style="color:#92400e">Vai trò này chưa có quyền nào được gán trong bảng VAI_TRO_QUYEN.</span>';
        return;
    }
    box.innerHTML = '<ul style="margin:6px 0 0 18px;padding:0">' + perms.map(
        p => '<li><strong>' + p.tenQuyen + '</strong> (<code>' + p.maQuyen + '</code>)' + (p.moTa ? ' — ' + p.moTa : '') + '</li>'
    ).join('') + '</ul>';
}
m4UpdateRolePreview();
</script>
<?php endif; ?>

<div class="m4-panel">
    <div class="m4-panel-head">
        <div>
            <h2>Cấu hình quyền theo vai trò (<code>VAI_TRO_QUYEN</code>)</h2>
            <p>Quản trị viên có thể kiểm tra và điều chỉnh chi tiết các quyền thuộc từng vai trò.</p>
        </div>
    </div>
    <form method="get" action="<?= m4H(m4Url()) ?>" class="m4-form-row" style="margin-bottom:12px">
        <input type="hidden" name="uc" value="phan-quyen">
        <div class="m4-field">
            <label for="roleConfigSelect">Chọn vai trò cần xem / chỉnh sửa quyền</label>
            <select name="roleConfig" id="roleConfigSelect" onchange="this.form.submit()">
                <option value="">-- Chọn vai trò --</option>
                <?php foreach ($dsRoles as $r): ?>
                    <option value="<?= m4H($r['maVaiTro']) ?>" <?= $roleConfigId === $r['maVaiTro'] ? 'selected' : '' ?>>
                        <?= m4H($r['tenVaiTro']) ?> (<?= m4H($r['maVaiTro']) ?>)
                    </option>
                <?php endforeach; ?>
            </select>
        </div>
    </form>

    <?php
    $roleConfigRow = null;
    foreach ($dsRoles as $r) {
        if ($r['maVaiTro'] === $roleConfigId) {
            $roleConfigRow = $r;
            break;
        }
    }
    if ($roleConfigRow):
        $assignedPerms = array_column($roleConfigRow['dsQuyen'], 'maQuyen');
    ?>
    <form method="post" action="<?= m4H(m4Url(['uc' => 'phan-quyen', 'roleConfig' => $roleConfigId])) ?>">
        <input type="hidden" name="csrf" value="<?= m4H($csrfToken) ?>">
        <input type="hidden" name="action" value="cap_nhat_quyen_vai_tro">
        <input type="hidden" name="maVaiTroConfig" value="<?= m4H($roleConfigId) ?>">

        <div class="m4-check-grid">
            <?php foreach ($dsQuyen as $q): ?>
                <label class="m4-check-item">
                    <input type="checkbox" name="quyen[]" value="<?= m4H($q['maQuyen']) ?>"
                        <?= in_array($q['maQuyen'], $assignedPerms, true) ? 'checked' : '' ?>>
                    <span>
                        <strong><?= m4H($q['tenQuyen']) ?></strong> (<code><?= m4H($q['maQuyen']) ?></code>)
                        <?php if (!empty($q['moTa'])): ?>
                            <br><small style="color:var(--muted)"><?= m4H($q['moTa']) ?></small>
                        <?php endif; ?>
                    </span>
                </label>
            <?php endforeach; ?>
        </div>
        <button type="submit" class="m4-btn" onclick="return confirm('Lưu cấu hình quyền cho vai trò này?')">
            Lưu quyền cho vai trò
        </button>
    </form>
    <?php endif; ?>
</div>

<?php elseif (!$dbError && $uc === 'tra-cuu'): ?>
<!-- ========================================================================
     BOUNDARY: GD_TraCuuDiemThi (Use Case: Tra cứu điểm thi & kết quả)
========================================================================= -->
<?php if (!empty($dsKyThiTS)): ?>
<div class="m4-panel m4-no-print">
    <form method="get" action="<?= m4H(m4Url()) ?>" class="m4-form-row">
        <input type="hidden" name="uc" value="tra-cuu">
        <div class="m4-field" style="min-width:320px">
            <label for="m4KyThiSelect">Chọn kỳ thi tra cứu</label>
            <select name="maKyThi" id="m4KyThiSelect" onchange="this.form.submit()">
                <?php foreach ($dsKyThiTS as $kt): ?>
                    <option value="<?= m4H($kt['maKyThi']) ?>" <?= $selectedKyThi === $kt['maKyThi'] ? 'selected' : '' ?>>
                        <?= m4H($examLabel($kt, true)) ?> · <?= m4H($kt['trangThaiKetQua'] ?: 'Chưa công bố') ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>
    </form>
</div>
<?php endif; ?>

<?php if ($traCuuStatus && !$traCuuStatus['congBo']): ?>
    <div class="m4-alert m4-alert-info">
        <strong>Thông báo tra cứu:</strong> <?= m4H($traCuuStatus['lyDo']) ?>
    </div>
<?php elseif ($traCuuData): ?>
<?php
$ts = $traCuuData['thiSinh'];
$diemThi = $traCuuData['diemThi'];
$xt = $traCuuData['xetTuyen'];
$tt = $traCuuData['trungTuyen'];
$nh = $traCuuData['nhapHoc'];
?>
<?php $isPass = (($tt['ketQua'] ?? '') === 'Trúng tuyển'); ?>
<div class="m4-panel m4-result-sheet" id="phieuBaoDiem">
    <header class="m4-result-hero">
        <div>
            <div class="m4-result-eyebrow">Sở Giáo dục và Đào tạo</div>
            <h2>Phiếu kết quả tuyển sinh lớp 10</h2>
            <p><?= m4H($examLabel(['tenKyThi' => $ts['tenKyThi'], 'ngayBatDau' => $ts['ngayBatDau'] ?? null, 'maKyThi' => $ts['maKyThi'] ?? ''], true)) ?></p>
        </div>
        <span class="m4-result-status <?= $isPass ? '' : 'is-fail' ?>"><span aria-hidden="true"><?= $isPass ? '✓' : '•' ?></span><?= m4H($tt['ketQua'] ?? 'Đã công bố') ?></span>
    </header>

    <div class="m4-result-body">
        <div class="m4-result-identity">
            <div><small>Thí sinh</small><strong><?= m4H($ts['hoTen']) ?></strong></div>
            <div><small>Số báo danh</small><strong><?= m4H($ts['soBaoDanh'] ?: '--') ?></strong></div>
            <div><small>Ngày sinh</small><strong><?= m4H(date('d/m/Y', strtotime($ts['ngaySinh']))) ?></strong></div>
            <div><small>Trường THCS</small><strong><?= m4H($ts['tenTruongTHCS']) ?></strong></div>
            <?php if (!empty($ts['tenDiaDiem'])): ?>
                <div><small>Địa điểm thi</small><strong><?= m4H($ts['tenDiaDiem']) ?></strong></div>
                <div><small>Phòng thi</small><strong><?= m4H($ts['tenPhong']) ?></strong></div>
            <?php endif; ?>
        </div>

        <div class="m4-result-metrics">
            <div class="m4-result-metric"><span>Tổng điểm xét tuyển</span><strong><?= number_format((float)($tt['tongDiemXetTuyen'] ?? 0), 2) ?></strong></div>
            <div class="m4-result-metric"><span>Điểm ưu tiên</span><strong><?= number_format((float)($xt['diemUuTien'] ?? 0), 2) ?></strong></div>
            <div class="m4-result-metric"><span>Nguyện vọng trúng tuyển</span><strong><?= $isPass ? 'NV' . (int)$tt['nguyenVongTrungTuyen'] : '—' ?></strong></div>
        </div>

        <section class="m4-result-section">
            <h3>Kết quả từng môn</h3>
            <?php if (!$diemThi): ?>
                <div class="m4-alert m4-alert-info">Chưa có dữ liệu điểm chi tiết từng môn.</div>
            <?php else: ?>
                <div class="m4-score-grid">
                    <?php foreach ($diemThi as $d): ?>
                        <?php $hasPK = (($d['trangThaiPhucKhao'] ?? '') === 'Đã cập nhật'); ?>
                        <article class="m4-score-card">
                            <div class="m4-score-card-top"><strong><?= m4H($d['tenMon']) ?></strong><span><?= $hasPK ? 'Đã phúc khảo' : 'Điểm chính thức' ?></span></div>
                            <strong class="m4-score-value"><?= number_format((float)$d['diemHieuLuc'], 2) ?></strong>
                            <div class="m4-score-detail">
                                Điểm ban đầu: <?= number_format((float)$d['diemBanDau'], 2) ?>
                                <?php if ($hasPK): ?>
                                    <br>Điểm phúc khảo: <?= number_format((float)$d['diemPhucKhao'], 2) ?>
                                    <?php if (!empty($d['bienBanGiaiTrinh'])): ?><br><?= m4H($d['bienBanGiaiTrinh']) ?><?php endif; ?>
                                <?php endif; ?>
                            </div>
                        </article>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>
        </section>

        <section class="m4-result-section">
            <h3>Thông tin trúng tuyển &amp; nhập học</h3>
            <div class="m4-admission-box">
                <div>
                    <?php if ($isPass): ?>
                        <strong><?= m4H($tt['tenTruongTrungTuyen'] ?? 'Đã trúng tuyển') ?></strong>
                        <p>Nguyện vọng <?= (int)$tt['nguyenVongTrungTuyen'] ?><?= !empty($tt['tenHeXetTuyen']) ? ' · ' . m4H($tt['tenHeXetTuyen']) : '' ?></p>
                    <?php else: ?>
                        <strong>Kết quả xét tuyển</strong>
                        <p><?= m4H($tt['ketQua'] ?? 'Đã công bố') ?></p>
                    <?php endif; ?>
                </div>
                <?php if ($isPass): ?>
                    <span class="m4-badge <?= $nh ? 'm4-badge-green' : 'm4-badge-amber' ?>"><?= $nh ? m4H($nh['trangThaiNhapHoc']) : 'Chưa có xác nhận nhập học' ?></span>
                <?php endif; ?>
            </div>
            <?php if (!empty($xt['doiTuongUuTien']) || !empty($xt['tenQuyTac'])): ?>
                <p class="m4-score-detail" style="margin:10px 2px 0">
                    Đối tượng ưu tiên: <?= m4H($xt['doiTuongUuTien'] ?? 'Không ưu tiên') ?>
                    <?php if (!empty($xt['tenQuyTac'])): ?> · Công thức theo <?= m4H($xt['tenQuyTac']) ?><?php endif; ?>
                </p>
            <?php endif; ?>
        </section>

    <div class="m4-result-actions m4-no-print">
        <a class="m4-btn" href="<?= m4H(m4Url(['uc' => 'tra-cuu', 'maKyThi' => $selectedKyThi, 'download' => 'pdf'])) ?>">
            Tải phiếu báo điểm (PDF)
        </a>
        <button type="button" class="m4-btn m4-btn-secondary" onclick="window.print()">
            In phiếu báo điểm
        </button>
    </div>
    </div>
</div>
<?php endif; ?>

<?php elseif (!$dbError): ?>
<!-- ========================================================================
     BOUNDARY: GD_CapNhatDiem (cap-nhat-diem) & GD_CapNhat (phuc-khao)
========================================================================= -->
<div class="m4-panel">
    <div class="m4-panel-head">
        <div>
            <h2><?= $isAppeal ? 'Chọn túi bài thi phúc khảo' : 'Chọn túi bài thi cần cập nhật điểm' ?></h2>
            <p><?= $isAppeal
                ? 'Chọn lần lượt Kỳ thi → Điểm thi → Môn thi → Phòng thi / Túi bài đã có điểm gốc để upload file phúc khảo.'
                : 'Chọn lần lượt Kỳ thi → Điểm thi → Môn thi → Mã túi bài (đã cập nhật phách & mã bì) để đối chiếu và nhập điểm.' ?></p>
        </div>
    </div>

    <form method="get" action="<?= m4H(m4Url()) ?>" class="m4-form-row">
        <input type="hidden" name="uc" value="<?= m4H($uc) ?>">

        <div class="m4-field" style="min-width:260px">
            <label for="m4KyThiFilter">0. Kỳ thi</label>
            <select name="maKyThi" id="m4KyThiFilter" onchange="this.form.diemthi.value='';this.form.mon.value='';this.form.tui.value='';this.form.submit()">
                <?php if (!$dsKyThi): ?>
                    <option value="">-- Chưa có dữ liệu kỳ thi --</option>
                <?php endif; ?>
                <?php foreach ($dsKyThi as $kt): ?>
                    <option value="<?= m4H($kt['maKyThi']) ?>" <?= $selectedKyThi === $kt['maKyThi'] ? 'selected' : '' ?>>
                        <?= m4H($examLabel($kt, true)) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="m4-field">
            <label for="m4SiteSelect">1. Điểm thi</label>
            <select name="diemthi" id="m4SiteSelect" onchange="this.form.mon.value='';this.form.tui.value='';this.form.submit()">
                <option value="">-- Chọn điểm thi --</option>
                <?php foreach ($dsSites as $s): ?>
                    <option value="<?= m4H($s['maDiaDiem']) ?>" <?= $selectedSite === $s['maDiaDiem'] ? 'selected' : '' ?>>
                        <?= m4H($s['tenDiaDiem']) ?> (<?= m4H($s['maDiaDiem']) ?>)
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="m4-field">
            <label for="m4MonSelect">2. Môn thi</label>
            <select name="mon" id="m4MonSelect" onchange="this.form.tui.value='';this.form.submit()">
                <option value="">-- Chọn môn thi --</option>
                <?php foreach ($dsMons as $m): ?>
                    <option value="<?= m4H($m['maMon']) ?>" <?= $selectedMon === $m['maMon'] ? 'selected' : '' ?>>
                        <?= m4H($m['tenMon']) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="m4-field" style="min-width:260px">
            <label for="m4BagSelect">3. Mã túi bài / Phòng thi</label>
            <select name="tui" id="m4BagSelect" onchange="this.form.submit()">
                <option value="">-- Chọn túi bài --</option>
                <?php foreach ($dsBags as $b): ?>
                    <?php
                    $label = $b['maTuiBaiThi'] . ' · ' . $b['tenPhong'] . ' (Mã bì: ' . ($b['maBi'] ?: 'chưa có') . ')';
                    if ($isAppeal) {
                        $label .= ' — ' . (int)$b['soDaPhucKhao'] . '/' . (int)$b['soBaiCoDiem'] . ' đã PK';
                    } else {
                        $label .= ' — ' . (int)$b['soDaNhap'] . '/' . (int)$b['soBai'] . ' có điểm';
                    }
                    ?>
                    <option value="<?= m4H($b['maTuiBaiThi']) ?>" <?= $selectedBag === $b['maTuiBaiThi'] ? 'selected' : '' ?>>
                        <?= m4H($label) ?>
                    </option>
                <?php endforeach; ?>
            </select>
        </div>

        <button type="submit" class="m4-btn">Hiển thị danh sách</button>
    </form>
</div>

<?php if ($papers): ?>
<?php
$firstPaper = reset($papers);
$allScored = true;
$allLocked = true;
foreach ($papers as $p) {
    if ($isAppeal) {
        break;
    }
    if ($p['diem'] === null) {
        $allScored = false;
    }
    if (($p['trangThaiDiem'] ?? '') !== 'Đã chốt') {
        $allLocked = false;
    }
}
?>
<div class="m4-panel">
    <div class="m4-panel-head">
        <div>
            <h2>
                <?= $isAppeal ? 'Danh sách bài thi phúc khảo' : 'Danh sách đối chiếu bài thi theo mã phách' ?>
                — <?= m4H($firstPaper['maTuiBaiThi']) ?>
            </h2>
            <p>
                <?php if (!empty($firstPaper['tenKyThi'])): ?>
                    Kỳ thi: <strong><?= m4H($firstPaper['tenKyThi']) ?></strong> ·
                <?php endif; ?>
                Điểm thi: <strong><?= m4H($firstPaper['tenDiaDiem']) ?></strong> ·
                Môn: <strong><?= m4H($firstPaper['tenMon']) ?></strong> ·
                Phòng: <strong><?= m4H($firstPaper['tenPhong']) ?></strong> ·
                Mã bì: <code><?= m4H($firstPaper['maBi'] ?: 'Chưa cập nhật') ?></code>
            </p>
        </div>
        <?php if (!$isAppeal && $allScored && !$allLocked): ?>
            <form method="post" action="<?= m4H(m4Url($bagArgs)) ?>">
                <input type="hidden" name="csrf" value="<?= m4H($csrfToken) ?>">
                <input type="hidden" name="action" value="chot_diem_tui">
                <button type="submit" class="m4-btn m4-btn-success" onclick="return confirm('Chốt điểm chính thức cho toàn bộ túi bài này? Sau khi chốt sẽ không thể sửa trực tiếp bằng chức năng cập nhật điểm.')">
                    Chốt điểm chính thức túi bài
                </button>
            </form>
        <?php elseif (!$isAppeal && $allLocked): ?>
            <span class="m4-badge m4-badge-green">Đã chốt điểm chính thức</span>
        <?php endif; ?>
    </div>

    <div class="m4-scroll" style="margin-bottom:16px">
        <table class="m4-table">
            <thead>
                <?php if ($isAppeal): ?>
                    <tr>
                        <th>Môn thi</th>
                        <th>Điểm thi</th>
                        <th>Phòng / Túi bài</th>
                        <th>Mã bài thi</th>
                        <th>Mã phách</th>
                        <th>Điểm ban đầu</th>
                        <th>Điểm phúc khảo</th>
                        <th>Biên bản giải trình</th>
                        <th>Trạng thái</th>
                    </tr>
                <?php else: ?>
                    <tr>
                        <th>Môn thi</th>
                        <th>Điểm thi</th>
                        <th>Mã túi bài</th>
                        <th>Mã bì</th>
                        <th>Mã phách</th>
                        <th>Điểm</th>
                        <th>Trạng thái</th>
                    </tr>
                <?php endif; ?>
            </thead>
            <tbody>
            <?php foreach ($papers as $p): ?>
                <?php if ($isAppeal): ?>
                    <tr>
                        <td><?= m4H($p['tenMon']) ?></td>
                        <td><?= m4H($p['tenDiaDiem']) ?></td>
                        <td><?= m4H($p['tenPhong']) ?> / <code><?= m4H($p['maTuiBaiThi']) ?></code></td>
                        <td><code><?= m4H($p['maBaiThi']) ?></code></td>
                        <td><code><?= m4H($p['maPhach'] ?: '--') ?></code></td>
                        <td><?= number_format((float)$p['diemBanDau'], 2) ?></td>
                        <td><?= $p['diemPhucKhao'] !== null ? '<strong>' . number_format((float)$p['diemPhucKhao'], 2) . '</strong>' : '--' ?></td>
                        <td><?= m4H($p['bienBanGiaiTrinh'] ?: '--') ?></td>
                        <td>
                            <span class="m4-badge <?= $p['trangThaiPhucKhao'] === 'Đã cập nhật' ? 'm4-badge-green' : 'm4-badge-amber' ?>">
                                <?= m4H($p['trangThaiPhucKhao']) ?>
                            </span>
                        </td>
                    </tr>
                <?php else: ?>
                    <tr>
                        <td><?= m4H($p['tenMon']) ?></td>
                        <td><?= m4H($p['tenDiaDiem']) ?></td>
                        <td><code><?= m4H($p['maTuiBaiThi']) ?></code></td>
                        <td><code><?= m4H($p['maBi'] ?: '--') ?></code></td>
                        <td><code><?= m4H($p['maPhach'] ?: 'Chưa làm phách') ?></code></td>
                        <td><?= $p['diem'] !== null ? '<strong>' . number_format((float)$p['diem'], 2) . '</strong>' : '--' ?></td>
                        <td>
                            <?php
                            $st = $p['trangThaiDiem'] ?: $p['trangThaiBaiThi'];
                            $badge = $st === 'Đã chốt' ? 'm4-badge-green' : ($st === 'Đã cập nhật điểm' ? 'm4-badge-blue' : 'm4-badge-amber');
                            ?>
                            <span class="m4-badge <?= $badge ?>"><?= m4H($st) ?></span>
                        </td>
                    </tr>
                <?php endif; ?>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>

    <div class="m4-perm-box">
        <h3 style="margin:0 0 8px;color:var(--navy)">
            <?= $isAppeal ? 'Upload file điểm phúc khảo (.csv / .xlsx)' : 'Upload file điểm thi (.csv / .xlsx)' ?>
        </h3>
        <p style="margin:0 0 12px;color:var(--muted);font-size:13px">
            <?= $isAppeal
                ? 'Cột bắt buộc: <code>maBaiThi, maPhach, diemPhucKhao, bienBanGiaiTrinh</code>. Nếu điểm thay đổi so với điểm ban đầu, bắt buộc ghi biên bản giải trình.'
                : 'Cột bắt buộc: <code>maPhach, diem</code> (thang điểm 0–10, tối đa 2 chữ số thập phân).' ?>
        </p>

        <form method="post" enctype="multipart/form-data" action="<?= m4H(m4Url($bagArgs)) ?>" class="m4-form-row">
            <input type="hidden" name="csrf" value="<?= m4H($csrfToken) ?>">
            <input type="hidden" name="action" value="<?= $isAppeal ? 'upload_phuc_khao' : 'upload_diem' ?>">

            <div class="m4-field" style="min-width:280px">
                <label for="m4FileInput"><?= $isAppeal ? 'Chọn file điểm phúc khảo' : 'Chọn file điểm thi' ?></label>
                <input type="file" id="m4FileInput" name="<?= $isAppeal ? 'filePhucKhao' : 'fileDiem' ?>" accept=".csv,.xlsx,.xls" required>
            </div>

            <button type="submit" class="m4-btn">
                <?= $isAppeal ? 'Upload file điểm phúc khảo' : 'Upload file điểm' ?>
            </button>

            <a class="m4-btn m4-btn-secondary" href="<?= m4H(m4Url($bagArgs + ['download' => 'mau-csv'])) ?>">
                Tải file mẫu CSV
            </a>
            <a class="m4-btn m4-btn-secondary" href="<?= m4H(m4Url($bagArgs + ['download' => 'mau-xlsx'])) ?>">
                Tải file mẫu Excel (.xlsx)
            </a>
            <?php if ($testCsvPath !== ''): ?>
                <a class="m4-btn m4-btn-secondary" href="<?= m4H(m4Url($bagArgs + ['download' => 'csv-kiem-thu'])) ?>">
                    Tải CSV kiểm thử
                </a>
            <?php endif; ?>
        </form>
    </div>
</div>

<?php if ($previewRows): ?>
<div class="m4-panel">
    <div class="m4-panel-head">
        <div>
            <h2>Kết quả kiểm tra dữ liệu vừa tải lên</h2>
            <p><?= $hasPreviewErrors
                ? 'Phát hiện dòng dữ liệu chưa hợp lệ. Vui lòng sửa file và tải lại.'
                : 'Tất cả dòng dữ liệu đều hợp lệ. Nhấn "Xác nhận cập nhật" để lưu vào cơ sở dữ liệu.' ?></p>
        </div>
    </div>

    <div class="m4-scroll" style="margin-bottom:14px">
        <table class="m4-table">
            <thead>
                <?php if ($isAppeal): ?>
                    <tr>
                        <th>Mã bài thi</th>
                        <th>Mã phách</th>
                        <th>Điểm ban đầu</th>
                        <th>Điểm phúc khảo</th>
                        <th>Biên bản giải trình</th>
                        <th>Kết quả kiểm tra</th>
                    </tr>
                <?php else: ?>
                    <tr>
                        <th>Mã phách</th>
                        <th>Điểm</th>
                        <th>Kết quả kiểm tra</th>
                    </tr>
                <?php endif; ?>
            </thead>
            <tbody>
            <?php foreach ($previewRows as $r): ?>
                <tr class="<?= ($r['error'] ?? '') !== '' ? 'is-error' : '' ?>">
                    <?php if ($isAppeal): ?>
                        <td><code><?= m4H($r['id']) ?></code></td>
                        <td><code><?= m4H($r['mp']) ?></code></td>
                        <td><?= m4H($r['diemBanDau']) ?></td>
                        <td><strong><?= m4H($r['score']) ?></strong></td>
                        <td><?= m4H($r['note'] ?: '--') ?></td>
                    <?php else: ?>
                        <td><code><?= m4H($r['mp']) ?></code></td>
                        <td><strong><?= m4H($r['score']) ?></strong></td>
                    <?php endif; ?>
                    <td>
                        <?php if (($r['error'] ?? '') !== ''): ?>
                            <span class="m4-badge m4-badge-red"><?= m4H($r['error']) ?></span>
                        <?php else: ?>
                            <span class="m4-badge m4-badge-green">Hợp lệ</span>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>

    <form method="post" action="<?= m4H(m4Url($bagArgs)) ?>" style="display:flex;gap:10px;flex-wrap:wrap">
        <input type="hidden" name="csrf" value="<?= m4H($csrfToken) ?>">
        <button type="submit" name="action" value="<?= $isAppeal ? 'xac_nhan_phuc_khao' : 'xac_nhan_diem' ?>"
                class="m4-btn m4-btn-success" <?= $hasPreviewErrors ? 'disabled' : '' ?>
                onclick="return confirm('Xác nhận lưu kết quả điểm vào cơ sở dữ liệu?')">
            Xác nhận cập nhật
        </button>
        <button type="submit" name="action" value="<?= $isAppeal ? 'huy_phuc_khao' : 'huy_cap_nhat' ?>"
                class="m4-btn m4-btn-secondary">
            <?= $isAppeal ? 'Hủy upload' : 'Hủy cập nhật' ?>
        </button>
    </form>
</div>
<?php endif; ?>
<?php endif; ?>
<?php endif; ?>

<?php if (!$dbError && $uc !== 'tra-cuu'): ?>
<div class="m4-panel m4-no-print">
    <div class="m4-panel-head">
        <div>
            <h2>Nhật ký hệ thống</h2>
            <p>Lịch sử thao tác gần nhất được ghi vào bảng <code>NHAT_KY_HE_THONG</code>.</p>
        </div>
    </div>
    <div class="m4-scroll">
        <table class="m4-table">
            <thead>
                <tr>
                    <th>Thời gian</th>
                    <th>Người thực hiện</th>
                    <th>Thao tác</th>
                    <th>Nội dung</th>
                </tr>
            </thead>
            <tbody>
            <?php if (!$logs): ?>
                <tr><td colspan="4">Chưa có nhật ký thao tác nào.</td></tr>
            <?php endif; ?>
            <?php foreach ($logs as $lg): ?>
                <tr>
                    <td style="white-space:nowrap"><?= m4H($lg['thoiGian']) ?></td>
                    <td><?= m4H($lg['hoTen'] ?: $lg['maNguoiDung']) ?></td>
                    <td><code><?= m4H($lg['thaoTac']) ?></code></td>
                    <td><?= m4H($lg['noiDung']) ?></td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
</div>
<?php endif; ?>

<?php require __DIR__ . '/../../includes/footer.php'; ?>
