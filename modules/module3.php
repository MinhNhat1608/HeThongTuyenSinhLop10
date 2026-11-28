<?php
$rootDir = dirname(dirname(__FILE__));
if (file_exists($rootDir . '/db.php')) {
    require_once $rootDir . '/db.php';
} elseif (file_exists(dirname(__FILE__) . '/db.php')) {
    require_once dirname(__FILE__) . '/db.php';
}

$currentPage = 'module3';
$pageTitle   = 'Công tác chấm thi';

$features = array(
    array(
        'title' => 'Cập nhật dữ liệu phách & mã bì',
        'desc'  => 'Quản lý mã phách, mã bì phục vụ chấm thi.',
        'icon'  => '🔐',
        'href'  => 'module3.php?tab=phach',
    ),
    array(
        'title' => 'Quản lý nhân sự chấm thi',
        'desc'  => 'Quản lý danh sách cán bộ chấm thi.',
        'icon'  => '👨‍💼',
        'href'  => 'module3.php?tab=nhansu',
    ),
    array(
        'title' => 'Phân công Hội đồng chấm thi',
        'desc'  => 'Phân công nhân sự theo môn thi.',
        'icon'  => '📝',
        'href'  => 'module3.php?tab=phancong',
    ),
);

$view = 'overview';
if (isset($_GET['tab'])) {
    $view = $_GET['tab'];
} elseif (isset($_POST['tab'])) {
    $view = $_POST['tab'];
}

$allowedViews = array('overview', 'phach', 'nhansu', 'phancong');
if (!in_array($view, $allowedViews, true)) {
    $view = 'overview';
}

$errors = array();
$successMsg = '';

// =========================================================================
// CHỨC NĂNG 1: CẬP NHẬT DỮ LIỆU PHÁCH & MÃ BÌ
// =========================================================================
$maDiemThi = isset($_GET['diem_thi']) ? $_GET['diem_thi'] : (isset($_POST['diem_thi']) ? $_POST['diem_thi'] : '');
$maMonPhach = isset($_GET['mon_thi']) ? $_GET['mon_thi'] : (isset($_POST['mon_thi']) ? $_POST['mon_thi'] : '');
$maPhong = isset($_GET['phong_thi']) ? $_GET['phong_thi'] : (isset($_POST['phong_thi']) ? $_POST['phong_thi'] : '');
$previewRows = array();

$diemThiList = array();
$monThiPhachList = array();
$phongThiList = array();
$baiThiList = array();

if ($view === 'phach' && isset($pdo)) {
    $diemThiList = $pdo->query("SELECT * FROM diem_thi ORDER BY ten_diem_thi")->fetchAll();

    if ($maDiemThi !== '') {
        $stmt = $pdo->prepare("
            SELECT DISTINCT m.* FROM mon_thi m
            JOIN bai_thi b ON m.ma_mon = b.ma_mon
            WHERE b.ma_diem_thi = ?
        ");
        $stmt->execute(array($maDiemThi));
        $monThiPhachList = $stmt->fetchAll();
    }

    if ($maDiemThi !== '' && $maMonPhach !== '') {
        $stmt = $pdo->prepare("
            SELECT DISTINCT p.* FROM phong_thi p
            JOIN bai_thi b ON p.ma_phong = b.ma_phong
            WHERE b.ma_diem_thi = ? AND b.ma_mon = ?
        ");
        $stmt->execute(array($maDiemThi, $maMonPhach));
        $phongThiList = $stmt->fetchAll();
    }

    if ($maDiemThi !== '' && $maMonPhach !== '' && $maPhong !== '') {
        $stmt = $pdo->prepare("
            SELECT b.*, ts.ho_ten, m.ten_mon, dt.ten_diem_thi, p.ten_phong
            FROM bai_thi b
            JOIN thi_sinh ts ON b.so_bao_danh = ts.so_bao_danh
            JOIN mon_thi m ON b.ma_mon = m.ma_mon
            JOIN diem_thi dt ON b.ma_diem_thi = dt.ma_diem_thi
            JOIN phong_thi p ON b.ma_phong = p.ma_phong
            WHERE b.ma_diem_thi = ? AND b.ma_mon = ? AND b.ma_phong = ?
            ORDER BY b.so_bao_danh
        ");
        $stmt->execute(array($maDiemThi, $maMonPhach, $maPhong));
        $baiThiList = $stmt->fetchAll();
    }
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $view === 'phach' && isset($pdo)) {
    $action = isset($_POST['action']) ? $_POST['action'] : '';

    $existingStmt = $pdo->prepare("
        SELECT ma_bai_thi, so_bao_danh, ma_phach, ma_bi
        FROM bai_thi
        WHERE NOT (ma_diem_thi = ? AND ma_mon = ? AND ma_phong = ?)
    ");
    $existingStmt->execute(array($maDiemThi, $maMonPhach, $maPhong));
    $usedPhachOther = array();
    $usedBiOther = array();
    foreach ($existingStmt->fetchAll() as $r) {
        if (!empty($r['ma_phach'])) $usedPhachOther[$r['ma_phach']] = $r['so_bao_danh'];
        if (!empty($r['ma_bi']))    $usedBiOther[$r['ma_bi']]       = $r['so_bao_danh'];
    }

    if ($action === 'check_manual' || $action === 'check_file') {
        $inputMap = array();

        if ($action === 'check_manual') {
            $phachs = isset($_POST['ma_phach']) ? $_POST['ma_phach'] : array();
            $bis    = isset($_POST['ma_bi']) ? $_POST['ma_bi'] : array();
            foreach ($baiThiList as $bt) {
                $sbd = $bt['so_bao_danh'];
                $inputMap[$sbd] = array(
                    'phach' => isset($phachs[$sbd]) ? trim($phachs[$sbd]) : '',
                    'bi'    => isset($bis[$sbd]) ? trim($bis[$sbd]) : '',
                );
            }
        } elseif ($action === 'check_file') {
            if (!isset($_FILES['file_phach']) || $_FILES['file_phach']['error'] !== UPLOAD_ERR_OK) {
                $errors[] = "File tải lên không hợp lệ hoặc không đúng biểu mẫu quy định. Vui lòng tải file mẫu và thử lại.";
            } else {
                $ext = strtolower(pathinfo($_FILES['file_phach']['name'], PATHINFO_EXTENSION));
                if (!in_array($ext, array('csv', 'txt'), true)) {
                    $errors[] = "Chỉ hỗ trợ file CSV/TXT chuẩn (SBD,MaPhach,MaBi). Vui lòng kiểm tra lại định dạng file.";
                } else {
                    $handle = fopen($_FILES['file_phach']['tmp_name'], 'r');
                    $lineNo = 0;
                    while (($row = fgetcsv($handle, 1000, ',')) !== false) {
                        $lineNo++;
                        if ($lineNo === 1 && isset($row[0]) && strtoupper(trim($row[0])) === 'SBD') {
                            continue;
                        }
                        if (count($row) < 3) {
                            $errors[] = "Dòng $lineNo thiếu cột dữ liệu (cần đủ: SBD, MaPhach, MaBi).";
                            continue;
                        }
                        $inputMap[trim($row[0])] = array(
                            'phach' => trim($row[1]),
                            'bi'    => trim($row[2]),
                        );
                    }
                    fclose($handle);
                }
            }
        }

        $seenPhach = array();
        $seenBi = array();
        foreach ($inputMap as $val) {
            if ($val['phach'] !== '') {
                $seenPhach[$val['phach']] = isset($seenPhach[$val['phach']]) ? $seenPhach[$val['phach']] + 1 : 1;
            }
            if ($val['bi'] !== '') {
                $seenBi[$val['bi']] = isset($seenBi[$val['bi']]) ? $seenBi[$val['bi']] + 1 : 1;
            }
        }

        $invalidCount = 0;
        foreach ($baiThiList as $bt) {
            $sbd   = $bt['so_bao_danh'];
            $phach = isset($inputMap[$sbd]['phach']) ? $inputMap[$sbd]['phach'] : '';
            $bi    = isset($inputMap[$sbd]['bi']) ? $inputMap[$sbd]['bi'] : '';
            $rowErrors = array();

            if ($phach === '' || $bi === '') {
                $rowErrors[] = "Thiếu Mã phách hoặc Mã bì";
            } else {
                if (!preg_match('/^[A-Za-z0-9_-]{3,30}$/', $phach)) $rowErrors[] = "Mã phách sai quy cách";
                if (!preg_match('/^[A-Za-z0-9_-]{3,30}$/', $bi))    $rowErrors[] = "Mã bì sai quy cách";
                $cPhach = isset($seenPhach[$phach]) ? $seenPhach[$phach] : 0;
                $cBi    = isset($seenBi[$bi]) ? $seenBi[$bi] : 0;
                if ($cPhach > 1 || isset($usedPhachOther[$phach])) $rowErrors[] = "Mã phách bị trùng lặp";
                if ($cBi > 1    || isset($usedBiOther[$bi]))       $rowErrors[] = "Mã bì bị trùng lặp";
            }

            $isValid = (count($rowErrors) === 0);
            if (!$isValid) $invalidCount++;

            $previewRows[] = array(
                'so_bao_danh'  => $sbd,
                'ho_ten'       => $bt['ho_ten'],
                'ten_mon'      => $bt['ten_mon'],
                'ten_diem_thi' => $bt['ten_diem_thi'],
                'ten_phong'    => $bt['ten_phong'],
                'ma_phach'     => $phach,
                'ma_bi'        => $bi,
                'trang_thai'   => $bt['trang_thai'],
                'valid'        => $isValid,
                'reason'       => $isValid ? 'Hợp lệ' : implode('; ', $rowErrors),
            );
        }

        if ($invalidCount > 0) {
            $errors[] = "Dữ liệu bị trùng lặp hoặc sai quy cách. Vui lòng kiểm tra danh sách báo lỗi ($invalidCount dòng lỗi).";
        }
    }

    if ($action === 'confirm_save') {
        $rawJson = isset($_POST['preview_data']) ? $_POST['preview_data'] : '[]';
        $decoded = json_decode($rawJson, true);
        if (!is_array($decoded) || count($decoded) === 0) {
            $errors[] = "Không có dữ liệu hợp lệ để lưu.";
        } else {
            $hasInvalid = false;
            foreach ($decoded as $d) {
                if (empty($d['valid'])) { $hasInvalid = true; break; }
            }
            if ($hasInvalid) {
                $errors[] = "Không thể lưu khi còn bản ghi lỗi. Vui lòng kiểm tra và nhập lại.";
            } else {
                try {
                    $pdo->beginTransaction();
                    $upd = $pdo->prepare("
                        UPDATE bai_thi
                        SET ma_phach = ?, ma_bi = ?, trang_thai = 'Da_cap_nhat_phach',
                            nguoi_cap_nhat_phach = ?, thoi_gian_cap_nhat_phach = NOW()
                        WHERE so_bao_danh = ? AND ma_diem_thi = ? AND ma_mon = ? AND ma_phong = ?
                    ");
                    $actor = isset($_SESSION['user']['username']) ? $_SESSION['user']['username'] : 'system';
                    foreach ($decoded as $d) {
                        $upd->execute(array(
                            $d['ma_phach'], $d['ma_bi'], $actor,
                            $d['so_bao_danh'], $maDiemThi, $maMonPhach, $maPhong
                        ));
                    }
                    $pdo->commit();
                    $successMsg = "Cập nhật dữ liệu phách & mã bì thành công (" . count($decoded) . " bài thi).";

                    $stmt = $pdo->prepare("
                        SELECT b.*, ts.ho_ten, m.ten_mon, dt.ten_diem_thi, p.ten_phong
                        FROM bai_thi b
                        JOIN thi_sinh ts ON b.so_bao_danh = ts.so_bao_danh
                        JOIN mon_thi m ON b.ma_mon = m.ma_mon
                        JOIN diem_thi dt ON b.ma_diem_thi = dt.ma_diem_thi
                        JOIN phong_thi p ON b.ma_phong = p.ma_phong
                        WHERE b.ma_diem_thi = ? AND b.ma_mon = ? AND b.ma_phong = ?
                        ORDER BY b.so_bao_danh
                    ");
                    $stmt->execute(array($maDiemThi, $maMonPhach, $maPhong));
                    $baiThiList = $stmt->fetchAll();
                } catch (Exception $e) {
                    $pdo->rollBack();
                    $errors[] = "Lỗi khi lưu dữ liệu: " . $e->getMessage();
                }
            }
        }
    }
}

// =========================================================================
// CHỨC NĂNG 2: QUẢN LÝ NHÂN SỰ CHẤM THI
// =========================================================================
$monList = array();
if (($view === 'nhansu' || $view === 'phancong') && isset($pdo)) {
    $monList = $pdo->query("SELECT * FROM mon_thi ORDER BY ten_mon")->fetchAll();
}

$filterMon   = isset($_GET['mon']) ? $_GET['mon'] : '';
$detailId    = isset($_GET['detail']) ? $_GET['detail'] : '';
$editId      = isset($_GET['edit']) ? $_GET['edit'] : '';
$stagedStaff = array();
$staffList   = array();

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $view === 'nhansu' && isset($pdo)) {
    $sub = isset($_POST['sub_action']) ? $_POST['sub_action'] : '';

    if ($sub === 'upload_staff') {
        if (!isset($_FILES['file_cbct']) || $_FILES['file_cbct']['error'] !== UPLOAD_ERR_OK) {
            $errors[] = "Thông tin cán bộ chấm thi không hợp lệ hoặc file lỗi. Vui lòng tải lại file.";
        } else {
            $handle = fopen($_FILES['file_cbct']['tmp_name'], 'r');
            $rowIndex = 0;
            while (($cols = fgetcsv($handle, 1000, ',')) !== false) {
                $rowIndex++;
                if ($rowIndex === 1 && isset($cols[0]) && strtoupper(trim($cols[0])) === 'MACBCT') continue;
                if (count($cols) < 6) {
                    $errors[] = "Dòng $rowIndex thiếu cột (cần: MaCBCT, HoTen, DonVi, MaMon, VaiTro, TrinhDo).";
                    continue;
                }
                $item = array(
                    'ma_cbct'  => trim($cols[0]),
                    'ho_ten'   => trim($cols[1]),
                    'don_vi'   => trim($cols[2]),
                    'ma_mon'   => strtoupper(trim($cols[3])),
                    'vai_tro'  => trim($cols[4]),
                    'trinh_do' => trim($cols[5]),
                );
                if ($item['ma_cbct'] === '' || $item['ho_ten'] === '' || $item['don_vi'] === '' || $item['ma_mon'] === '') {
                    $errors[] = "Dòng $rowIndex có trường bắt buộc bị trống.";
                } else {
                    $stagedStaff[] = $item;
                }
            }
            fclose($handle);
        }
    }

    if ($sub === 'save_staff') {
        $rows = json_decode(isset($_POST['staff_json']) ? $_POST['staff_json'] : '[]', true);
        if (is_array($rows) && count($rows) > 0) {
            try {
                $pdo->beginTransaction();
                $ins = $pdo->prepare("
                    INSERT INTO can_bo_cham_thi (ma_cbct, ho_ten, don_vi, ma_mon, vai_tro, trinh_do, trang_thai)
                    VALUES (?, ?, ?, ?, ?, ?, 'Kha_dung')
                ");
                foreach ($rows as $r) {
                    $ins->execute(array($r['ma_cbct'], $r['ho_ten'], $r['don_vi'], $r['ma_mon'], $r['vai_tro'], $r['trinh_do']));
                }
                $pdo->commit();
                $successMsg = "Thêm cán bộ chấm thi thành công (" . count($rows) . " cán bộ).";
            } catch (Exception $e) {
                $pdo->rollBack();
                $errors[] = "Không thể lưu cán bộ: " . $e->getMessage();
            }
        }
    }

    if ($sub === 'update_staff') {
        $maCbct  = isset($_POST['ma_cbct']) ? trim($_POST['ma_cbct']) : '';
        $hoTen   = isset($_POST['ho_ten']) ? trim($_POST['ho_ten']) : '';
        $donVi   = isset($_POST['don_vi']) ? trim($_POST['don_vi']) : '';
        $maMon   = isset($_POST['ma_mon']) ? trim($_POST['ma_mon']) : '';
        $vaiTro  = isset($_POST['vai_tro']) ? trim($_POST['vai_tro']) : '';
        $trinhDo = isset($_POST['trinh_do']) ? trim($_POST['trinh_do']) : '';

        if ($hoTen === '' || $donVi === '' || $maMon === '') {
            $errors[] = "Dữ liệu không hợp lệ: Họ tên, Đơn vị và Môn chấm không được để trống.";
        } else {
            $upd = $pdo->prepare("
                UPDATE can_bo_cham_thi
                SET ho_ten = ?, don_vi = ?, ma_mon = ?, vai_tro = ?, trinh_do = ?
                WHERE ma_cbct = ?
            ");
            $upd->execute(array($hoTen, $donVi, $maMon, $vaiTro, $trinhDo, $maCbct));
            $successMsg = "Cập nhật thành công cán bộ $maCbct.";
            $editId = '';
        }
    }

    if ($sub === 'delete_staff') {
        $maCbct = isset($_POST['ma_cbct']) ? trim($_POST['ma_cbct']) : '';
        $chk = $pdo->prepare("SELECT COUNT(*) FROM phan_cong_cham_thi WHERE ma_cbct1 = ? OR ma_cbct2 = ?");
        $chk->execute(array($maCbct, $maCbct));
        if ((int)$chk->fetchColumn() > 0) {
            $errors[] = "Không được phép xóa cán bộ đã có dữ liệu chấm thi hoặc đã được phân công ($maCbct).";
        } else {
            $del = $pdo->prepare("DELETE FROM can_bo_cham_thi WHERE ma_cbct = ?");
            $del->execute(array($maCbct));
            $successMsg = "Xóa cán bộ chấm thi $maCbct thành công.";
        }
    }
}

$detailStaff = null;
$editStaff = null;
if ($view === 'nhansu' && isset($pdo)) {
    $sqlStaff = "SELECT cb.*, m.ten_mon FROM can_bo_cham_thi cb JOIN mon_thi m ON cb.ma_mon = m.ma_mon";
    $paramsStaff = array();
    if ($filterMon !== '') {
        $sqlStaff .= " WHERE cb.ma_mon = ?";
        $paramsStaff[] = $filterMon;
    }
    $sqlStaff .= " ORDER BY cb.ma_mon, cb.ma_cbct";
    $stmtStaff = $pdo->prepare($sqlStaff);
    $stmtStaff->execute($paramsStaff);
    $staffList = $stmtStaff->fetchAll();

    foreach ($staffList as $s) {
        if ($detailId !== '' && $s['ma_cbct'] === $detailId) $detailStaff = $s;
        if ($editId !== ''   && $s['ma_cbct'] === $editId)   $editStaff = $s;
    }
}

// =========================================================================
// CHỨC NĂNG 3: PHÂN CÔNG HỘI ĐỒNG CHẤM THI
// =========================================================================
$selectedMonPc = isset($_POST['ma_mon_pc']) ? $_POST['ma_mon_pc'] : (isset($_GET['mon_pc']) ? $_GET['mon_pc'] : '');
$draftAssignments = array();
$assignedList = array();
$tuiPhongList = array();
$cbKhaDungList = array();

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $view === 'phancong' && isset($pdo)) {
    $actionPc = isset($_POST['action']) ? $_POST['action'] : '';

    if ($actionPc === 'auto_assign' && $selectedMonPc !== '') {
        $stmtTui = $pdo->prepare("SELECT DISTINCT ma_tui_bai FROM bai_thi WHERE ma_mon = ? ORDER BY ma_tui_bai");
        $stmtTui->execute(array($selectedMonPc));
        $tuiList = $stmtTui->fetchAll(PDO::FETCH_COLUMN);

        $stmtCb = $pdo->prepare("
            SELECT * FROM can_bo_cham_thi
            WHERE ma_mon = ? AND trang_thai = 'Kha_dung'
            ORDER BY ma_cbct
        ");
        $stmtCb->execute(array($selectedMonPc));
        $cbList = $stmtCb->fetchAll();

        $neededStaff = count($tuiList) * 2;
        if (count($tuiList) === 0) {
            $errors[] = "Môn thi này chưa có túi bài thi để phân công.";
        } elseif (count($cbList) < $neededStaff || count($cbList) < 2) {
            $errors[] = "Không đủ Cán bộ chấm thi hợp lệ để phân công cho môn này. Vui lòng bổ sung nhân sự! (Cần $neededStaff CBCT khả dụng, hiện có " . count($cbList) . ")";
        } else {
            for ($i = 0; $i < count($tuiList); $i++) {
                $cb1 = $cbList[$i * 2];
                $cb2 = $cbList[$i * 2 + 1];
                if ($cb1['ma_cbct'] === $cb2['ma_cbct']) {
                    $errors[] = "Lỗi ghép cặp: CBCT 1 và CBCT 2 trùng nhau.";
                    $draftAssignments = array();
                    break;
                }
                $draftAssignments[] = array(
                    'ma_mon'     => $selectedMonPc,
                    'ma_tui_bai' => $tuiList[$i],
                    'ma_cbct1'   => $cb1['ma_cbct'],
                    'ten_cbct1'  => $cb1['ho_ten'],
                    'ma_cbct2'   => $cb2['ma_cbct'],
                    'ten_cbct2'  => $cb2['ho_ten'],
                );
            }
        }
    }

    if ($actionPc === 'confirm_assign') {
        $rows = json_decode(isset($_POST['assignments_json']) ? $_POST['assignments_json'] : '[]', true);
        if (!is_array($rows) || count($rows) === 0) {
            $errors[] = "Không có dữ liệu phân công để lưu.";
        } else {
            try {
                $pdo->beginTransaction();
                $insPc = $pdo->prepare("
                    INSERT INTO phan_cong_cham_thi (ma_mon, ma_tui_bai, ma_cbct1, ma_cbct2, trang_thai_phan_cong, quyen_nhap_diem, nguoi_thuc_hien)
                    VALUES (?, ?, ?, ?, 'Da_phan_cong', 1, ?)
                ");
                $updCb = $pdo->prepare("UPDATE can_bo_cham_thi SET trang_thai = 'Da_phan_cong' WHERE ma_cbct = ?");
                $actor = isset($_SESSION['user']['username']) ? $_SESSION['user']['username'] : 'system';

                foreach ($rows as $r) {
                    $insPc->execute(array($r['ma_mon'], $r['ma_tui_bai'], $r['ma_cbct1'], $r['ma_cbct2'], $actor));
                    $updCb->execute(array($r['ma_cbct1']));
                    $updCb->execute(array($r['ma_cbct2']));
                }
                $pdo->commit();
                $successMsg = "Phân công Hội đồng chấm thi thành công (" . count($rows) . " túi bài).";
            } catch (Exception $e) {
                $pdo->rollBack();
                $errors[] = "Lỗi kết nối cơ sở dữ liệu, thao tác không thành công: " . $e->getMessage();
            }
        }
    }
}

if ($view === 'phancong' && isset($pdo)) {
    $assignedList = $pdo->query("
        SELECT pc.*, m.ten_mon, c1.ho_ten AS ten_cb1, c2.ho_ten AS ten_cb2
        FROM phan_cong_cham_thi pc
        JOIN mon_thi m ON pc.ma_mon = m.ma_mon
        JOIN can_bo_cham_thi c1 ON pc.ma_cbct1 = c1.ma_cbct
        JOIN can_bo_cham_thi c2 ON pc.ma_cbct2 = c2.ma_cbct
        ORDER BY pc.ma_phan_cong DESC
    ")->fetchAll();

    if ($selectedMonPc !== '') {
        $stTuiPhong = $pdo->prepare("
            SELECT b.ma_mon, m.ten_mon, b.ma_tui_bai, b.ma_phong, p.ten_phong, COUNT(*) AS so_bai
            FROM bai_thi b
            JOIN mon_thi m ON b.ma_mon = m.ma_mon
            LEFT JOIN phong_thi p ON b.ma_phong = p.ma_phong
            WHERE b.ma_mon = ?
            GROUP BY b.ma_mon, m.ten_mon, b.ma_tui_bai, b.ma_phong, p.ten_phong
            ORDER BY b.ma_tui_bai, b.ma_phong
        ");
        $stTuiPhong->execute(array($selectedMonPc));
        $tuiPhongList = $stTuiPhong->fetchAll();

        $stCbKhaDung = $pdo->prepare("
            SELECT cb.*, m.ten_mon
            FROM can_bo_cham_thi cb
            JOIN mon_thi m ON cb.ma_mon = m.ma_mon
            WHERE cb.ma_mon = ? AND cb.trang_thai = 'Kha_dung'
            ORDER BY cb.ma_cbct
        ");
        $stCbKhaDung->execute(array($selectedMonPc));
        $cbKhaDungList = $stCbKhaDung->fetchAll();
    } else {
        $tuiPhongList = $pdo->query("
            SELECT b.ma_mon, m.ten_mon, b.ma_tui_bai, b.ma_phong, p.ten_phong, COUNT(*) AS so_bai
            FROM bai_thi b
            JOIN mon_thi m ON b.ma_mon = m.ma_mon
            LEFT JOIN phong_thi p ON b.ma_phong = p.ma_phong
            GROUP BY b.ma_mon, m.ten_mon, b.ma_tui_bai, b.ma_phong, p.ten_phong
            ORDER BY b.ma_mon, b.ma_tui_bai, b.ma_phong
        ")->fetchAll();

        $cbKhaDungList = $pdo->query("
            SELECT cb.*, m.ten_mon
            FROM can_bo_cham_thi cb
            JOIN mon_thi m ON cb.ma_mon = m.ma_mon
            WHERE cb.trang_thai = 'Kha_dung'
            ORDER BY cb.ma_mon, cb.ma_cbct
        ")->fetchAll();
    }
}

$tplPath = dirname(__FILE__) . '/module_template.php';
if ($view === 'overview' && file_exists($tplPath)) {
    require $tplPath;
    exit;
}

header('Content-Type: text/html; charset=utf-8');
echo "<!DOCTYPE html>\n<html lang=\"vi\">\n<head>\n<meta charset=\"UTF-8\">\n";
echo "<title>" . htmlspecialchars($pageTitle) . "</title>\n<style>\n";
echo "body { font-family: Arial, sans-serif; margin: 24px; background: #f5f7fa; color: #222; }\n";
echo ".top-bar { display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; margin-bottom: 16px; }\n";
echo ".cards { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 16px; margin-bottom: 20px; }\n";
echo ".card { background: #fff; padding: 18px; border-radius: 8px; text-decoration: none; color: #222; box-shadow: 0 1px 4px rgba(0,0,0,0.08); border: 2px solid transparent; }\n";
echo ".card:hover, .card.active { border-color: #1a73e8; }\n";
echo ".card .icon { font-size: 26px; margin-bottom: 8px; }\n";
echo ".card .title { font-weight: bold; font-size: 16px; margin-bottom: 6px; }\n";
echo ".card .desc { font-size: 13px; color: #555; }\n";
echo ".box { background: #fff; padding: 20px; border-radius: 8px; margin-bottom: 18px; box-shadow: 0 1px 4px rgba(0,0,0,0.08); }\n";
echo "table { width: 100%; border-collapse: collapse; margin-top: 12px; }\n";
echo "th, td { border: 1px solid #ddd; padding: 8px 10px; text-align: left; font-size: 14px; }\n";
echo "th { background: #eef2f7; }\n";
echo ".err { background: #ffe6e6; border-left: 4px solid #d93025; padding: 10px 14px; margin-bottom: 12px; color: #900; }\n";
echo ".ok  { background: #e6f4ea; border-left: 4px solid #1e8e3e; padding: 10px 14px; margin-bottom: 12px; color: #0d652d; }\n";
echo ".bad-row { background: #fff0f0; }\n";
echo "select, input[type=\"text\"] { padding: 6px 8px; border: 1px solid #bbb; border-radius: 4px; }\n";
echo "button, .btn { padding: 7px 13px; border: none; border-radius: 4px; cursor: pointer; background: #1a73e8; color: #fff; text-decoration: none; display: inline-block; font-size: 13px; }\n";
echo "button.secondary, .btn.secondary { background: #6c757d; }\n";
echo "button.success { background: #1e8e3e; }\n";
echo "button.danger { background: #d93025; }\n";
echo ".filter-grid { display: flex; gap: 16px; flex-wrap: wrap; align-items: end; }\n";
echo "</style>\n</head>\n<body>\n";

echo "<div class=\"top-bar\"><h2>" . htmlspecialchars($pageTitle) . "</h2>";
if ($view !== 'overview') {
    echo "<a href=\"module3.php\" class=\"btn secondary\">&larr; Tổng quan Module 3</a>";
}
echo "</div>\n";

echo "<div class=\"cards\">\n";
foreach ($features as $f) {
    $isActive = ($f['href'] === 'module3.php?tab=' . $view) ? ' active' : '';
    echo "<a href=\"" . htmlspecialchars($f['href']) . "\" class=\"card" . $isActive . "\">";
    echo "<div class=\"icon\">" . $f['icon'] . "</div>";
    echo "<div class=\"title\">" . htmlspecialchars($f['title']) . "</div>";
    echo "<div class=\"desc\">" . htmlspecialchars($f['desc']) . "</div>";
    echo "</a>\n";
}
echo "</div>\n";

if ($successMsg !== '') {
    echo "<div class=\"ok\">" . htmlspecialchars($successMsg) . "</div>\n";
}
foreach ($errors as $e) {
    echo "<div class=\"err\">" . htmlspecialchars($e) . "</div>\n";
}

if ($view === 'phach') {
    echo "<div class=\"box\"><form method=\"GET\" class=\"filter-grid\">";
    echo "<input type=\"hidden\" name=\"tab\" value=\"phach\">";

    echo "<div><label><b>Điểm thi:</b></label><br><select name=\"diem_thi\" onchange=\"this.form.submit()\">";
    echo "<option value=\"\">-- Chọn điểm thi --</option>";
    foreach ($diemThiList as $dt) {
        $sel = ($maDiemThi === $dt['ma_diem_thi']) ? ' selected' : '';
        echo "<option value=\"" . htmlspecialchars($dt['ma_diem_thi']) . "\"" . $sel . ">" . htmlspecialchars($dt['ma_diem_thi'] . ' - ' . $dt['ten_diem_thi']) . "</option>";
    }
    echo "</select></div>";

    $disMon = ($maDiemThi === '') ? ' disabled' : '';
    echo "<div><label><b>Môn thi:</b></label><br><select name=\"mon_thi\" onchange=\"this.form.submit()\"" . $disMon . ">";
    echo "<option value=\"\">-- Chọn môn thi --</option>";
    foreach ($monThiPhachList as $m) {
        $sel = ($maMonPhach === $m['ma_mon']) ? ' selected' : '';
        echo "<option value=\"" . htmlspecialchars($m['ma_mon']) . "\"" . $sel . ">" . htmlspecialchars($m['ten_mon']) . "</option>";
    }
    echo "</select></div>";

    $disPhong = ($maDiemThi === '' || $maMonPhach === '') ? ' disabled' : '';
    echo "<div><label><b>Phòng thi:</b></label><br><select name=\"phong_thi\" onchange=\"this.form.submit()\"" . $disPhong . ">";
    echo "<option value=\"\">-- Chọn phòng thi --</option>";
    foreach ($phongThiList as $p) {
        $sel = ($maPhong === $p['ma_phong']) ? ' selected' : '';
        echo "<option value=\"" . htmlspecialchars($p['ma_phong']) . "\"" . $sel . ">" . htmlspecialchars($p['ten_phong']) . "</option>";
    }
    echo "</select></div>";

    echo "</form></div>\n";

    if (count($baiThiList) > 0) {
        echo "<div class=\"box\"><h3>Tải file CSV (<code>SBD,MaPhach,MaBi</code>)</h3>";
        echo "<form method=\"POST\" enctype=\"multipart/form-data\">";
        echo "<input type=\"hidden\" name=\"tab\" value=\"phach\">";
        echo "<input type=\"hidden\" name=\"action\" value=\"check_file\">";
        echo "<input type=\"hidden\" name=\"diem_thi\" value=\"" . htmlspecialchars($maDiemThi) . "\">";
        echo "<input type=\"hidden\" name=\"mon_thi\" value=\"" . htmlspecialchars($maMonPhach) . "\">";
        echo "<input type=\"hidden\" name=\"phong_thi\" value=\"" . htmlspecialchars($maPhong) . "\">";
        echo "<input type=\"file\" name=\"file_phach\" accept=\".csv,.txt\" required> ";
        echo "<button type=\"submit\">Kiểm tra file</button></form></div>\n";

        echo "<div class=\"box\"><h3>Danh sách thí sinh &amp; Nhập thủ công</h3>";
        echo "<form method=\"POST\">";
        echo "<input type=\"hidden\" name=\"tab\" value=\"phach\">";
        echo "<input type=\"hidden\" name=\"action\" value=\"check_manual\">";
        echo "<input type=\"hidden\" name=\"diem_thi\" value=\"" . htmlspecialchars($maDiemThi) . "\">";
        echo "<input type=\"hidden\" name=\"mon_thi\" value=\"" . htmlspecialchars($maMonPhach) . "\">";
        echo "<input type=\"hidden\" name=\"phong_thi\" value=\"" . htmlspecialchars($maPhong) . "\">";
        echo "<table><thead><tr><th>SBD</th><th>Họ tên</th><th>Môn thi</th><th>Phòng thi</th><th>Trạng thái</th><th>Mã phách</th><th>Mã bì</th></tr></thead><tbody>";
        foreach ($baiThiList as $bt) {
            $sbd = $bt['so_bao_danh'];
            $vp = isset($_POST['ma_phach'][$sbd]) ? $_POST['ma_phach'][$sbd] : (isset($bt['ma_phach']) ? $bt['ma_phach'] : '');
            $vb = isset($_POST['ma_bi'][$sbd]) ? $_POST['ma_bi'][$sbd] : (isset($bt['ma_bi']) ? $bt['ma_bi'] : '');
            echo "<tr>";
            echo "<td>" . htmlspecialchars($sbd) . "</td>";
            echo "<td>" . htmlspecialchars($bt['ho_ten']) . "</td>";
            echo "<td>" . htmlspecialchars($bt['ten_mon']) . "</td>";
            echo "<td>" . htmlspecialchars($bt['ten_phong']) . "</td>";
            echo "<td>" . htmlspecialchars($bt['trang_thai']) . "</td>";
            echo "<td><input type=\"text\" name=\"ma_phach[" . htmlspecialchars($sbd) . "]\" value=\"" . htmlspecialchars($vp) . "\"></td>";
            echo "<td><input type=\"text\" name=\"ma_bi[" . htmlspecialchars($sbd) . "]\" value=\"" . htmlspecialchars($vb) . "\"></td>";
            echo "</tr>";
        }
        echo "</tbody></table><br><button type=\"submit\">Kiểm tra dữ liệu</button></form></div>\n";
    }

    if (count($previewRows) > 0) {
        $validCount = 0;
        foreach ($previewRows as $x) {
            if (!empty($x['valid'])) $validCount++;
        }
        $invalidCount = count($previewRows) - $validCount;
        echo "<div class=\"box\"><h3>Kết quả đối chiếu (Hợp lệ: " . $validCount . " | Lỗi: " . $invalidCount . ")</h3>";
        echo "<table><thead><tr><th>SBD</th><th>Họ tên</th><th>Mã phách</th><th>Mã bì</th><th>Kết quả kiểm tra</th></tr></thead><tbody>";
        foreach ($previewRows as $pr) {
            $rowCls = $pr['valid'] ? '' : ' class="bad-row"';
            echo "<tr" . $rowCls . ">";
            echo "<td>" . htmlspecialchars($pr['so_bao_danh']) . "</td>";
            echo "<td>" . htmlspecialchars($pr['ho_ten']) . "</td>";
            echo "<td>" . htmlspecialchars($pr['ma_phach']) . "</td>";
            echo "<td>" . htmlspecialchars($pr['ma_bi']) . "</td>";
            echo "<td>" . htmlspecialchars($pr['reason']) . "</td>";
            echo "</tr>";
        }
        echo "</tbody></table><br>";
        if ($invalidCount === 0) {
            echo "<form method=\"POST\" style=\"display:inline;\">";
            echo "<input type=\"hidden\" name=\"tab\" value=\"phach\">";
            echo "<input type=\"hidden\" name=\"action\" value=\"confirm_save\">";
            echo "<input type=\"hidden\" name=\"diem_thi\" value=\"" . htmlspecialchars($maDiemThi) . "\">";
            echo "<input type=\"hidden\" name=\"mon_thi\" value=\"" . htmlspecialchars($maMonPhach) . "\">";
            echo "<input type=\"hidden\" name=\"phong_thi\" value=\"" . htmlspecialchars($maPhong) . "\">";
            echo "<input type=\"hidden\" name=\"preview_data\" value=\"" . htmlspecialchars(json_encode($previewRows)) . "\">";
            echo "<button type=\"submit\" class=\"success\">Xác nhận cập nhật</button></form> ";
        }
        $cancelUrl = "?tab=phach&diem_thi=" . urlencode($maDiemThi) . "&mon_thi=" . urlencode($maMonPhach) . "&phong_thi=" . urlencode($maPhong);
        echo "<a href=\"" . htmlspecialchars($cancelUrl) . "\" class=\"btn secondary\">Hủy</a></div>\n";
    }
} elseif ($view === 'nhansu') {
    echo "<div class=\"box\"><h3>Thêm cán bộ chấm thi (CSV: <code>MaCBCT,HoTen,DonVi,MaMon,VaiTro,TrinhDo</code>)</h3>";
    echo "<form method=\"POST\" enctype=\"multipart/form-data\">";
    echo "<input type=\"hidden\" name=\"tab\" value=\"nhansu\">";
    echo "<input type=\"hidden\" name=\"sub_action\" value=\"upload_staff\">";
    echo "<input type=\"file\" name=\"file_cbct\" accept=\".csv,.txt\" required> ";
    echo "<button type=\"submit\">Tải &amp; kiểm tra</button></form>";

    if (count($stagedStaff) > 0) {
        echo "<h4>Xác nhận danh sách cán bộ mới (" . count($stagedStaff) . " người)</h4>";
        echo "<table><thead><tr><th>Mã CBCT</th><th>Họ tên</th><th>Đơn vị</th><th>Môn</th><th>Vai trò</th><th>Trình độ</th></tr></thead><tbody>";
        foreach ($stagedStaff as $st) {
            echo "<tr><td>" . htmlspecialchars($st['ma_cbct']) . "</td><td>" . htmlspecialchars($st['ho_ten']) . "</td><td>" . htmlspecialchars($st['don_vi']) . "</td><td>" . htmlspecialchars($st['ma_mon']) . "</td><td>" . htmlspecialchars($st['vai_tro']) . "</td><td>" . htmlspecialchars($st['trinh_do']) . "</td></tr>";
        }
        echo "</tbody></table><br>";
        echo "<form method=\"POST\" style=\"display:inline;\">";
        echo "<input type=\"hidden\" name=\"tab\" value=\"nhansu\">";
        echo "<input type=\"hidden\" name=\"sub_action\" value=\"save_staff\">";
        echo "<input type=\"hidden\" name=\"staff_json\" value=\"" . htmlspecialchars(json_encode($stagedStaff)) . "\">";
        echo "<button type=\"submit\" class=\"success\">Lưu</button></form> ";
        echo "<a href=\"?tab=nhansu\" class=\"btn secondary\">Hủy</a>";
    }
    echo "</div>\n";

    if ($editStaff) {
        echo "<div class=\"box\"><h3>Cập nhật cán bộ: " . htmlspecialchars($editStaff['ma_cbct']) . "</h3>";
        echo "<form method=\"POST\">";
        echo "<input type=\"hidden\" name=\"tab\" value=\"nhansu\">";
        echo "<input type=\"hidden\" name=\"sub_action\" value=\"update_staff\">";
        echo "<input type=\"hidden\" name=\"ma_cbct\" value=\"" . htmlspecialchars($editStaff['ma_cbct']) . "\">";
        echo "Họ tên: <input type=\"text\" name=\"ho_ten\" value=\"" . htmlspecialchars($editStaff['ho_ten']) . "\" required> ";
        echo "Đơn vị: <input type=\"text\" name=\"don_vi\" value=\"" . htmlspecialchars($editStaff['don_vi']) . "\" required> ";
        echo "Môn: <select name=\"ma_mon\">";
        foreach ($monList as $m) {
            $sel = ($editStaff['ma_mon'] === $m['ma_mon']) ? ' selected' : '';
            echo "<option value=\"" . htmlspecialchars($m['ma_mon']) . "\"" . $sel . ">" . htmlspecialchars($m['ten_mon']) . "</option>";
        }
        echo "</select> ";
        echo "Vai trò: <input type=\"text\" name=\"vai_tro\" value=\"" . htmlspecialchars($editStaff['vai_tro']) . "\"> ";
        echo "Trình độ: <input type=\"text\" name=\"trinh_do\" value=\"" . htmlspecialchars($editStaff['trinh_do']) . "\"> ";
        echo "<button type=\"submit\" class=\"success\">Xác nhận cập nhật</button> ";
        echo "<a href=\"?tab=nhansu\" class=\"btn secondary\">Hủy</a></form></div>\n";
    }

    if ($detailStaff) {
        echo "<div class=\"box\"><h3>Chi tiết cán bộ chấm thi</h3>";
        echo "<p><b>Mã CBCT:</b> " . htmlspecialchars($detailStaff['ma_cbct']) . " | <b>Họ tên:</b> " . htmlspecialchars($detailStaff['ho_ten']) . " | <b>Đơn vị:</b> " . htmlspecialchars($detailStaff['don_vi']) . "</p>";
        echo "<p><b>Môn chấm:</b> " . htmlspecialchars($detailStaff['ten_mon']) . " | <b>Vai trò:</b> " . htmlspecialchars($detailStaff['vai_tro']) . " | <b>Trình độ:</b> " . htmlspecialchars($detailStaff['trinh_do']) . " | <b>Trạng thái:</b> " . htmlspecialchars($detailStaff['trang_thai']) . "</p></div>\n";
    }

    echo "<div class=\"box\"><form method=\"GET\"><input type=\"hidden\" name=\"tab\" value=\"nhansu\"><label><b>Lọc theo môn thi:</b></label> ";
    echo "<select name=\"mon\" onchange=\"this.form.submit()\"><option value=\"\">-- Tất cả môn --</option>";
    foreach ($monList as $m) {
        $sel = ($filterMon === $m['ma_mon']) ? ' selected' : '';
        echo "<option value=\"" . htmlspecialchars($m['ma_mon']) . "\"" . $sel . ">" . htmlspecialchars($m['ten_mon']) . "</option>";
    }
    echo "</select></form>";
    echo "<table><thead><tr><th>Mã CBCT</th><th>Họ tên</th><th>Đơn vị</th><th>Môn chấm</th><th>Vai trò</th><th>Trạng thái</th><th>Thao tác</th></tr></thead><tbody>";
    foreach ($staffList as $s) {
        $viewUrl = "?tab=nhansu&mon=" . urlencode($filterMon) . "&detail=" . urlencode($s['ma_cbct']);
        $editUrl = "?tab=nhansu&mon=" . urlencode($filterMon) . "&edit=" . urlencode($s['ma_cbct']);
        echo "<tr>";
        echo "<td>" . htmlspecialchars($s['ma_cbct']) . "</td>";
        echo "<td>" . htmlspecialchars($s['ho_ten']) . "</td>";
        echo "<td>" . htmlspecialchars($s['don_vi']) . "</td>";
        echo "<td>" . htmlspecialchars($s['ten_mon']) . "</td>";
        echo "<td>" . htmlspecialchars($s['vai_tro']) . "</td>";
        echo "<td>" . htmlspecialchars($s['trang_thai']) . "</td>";
        echo "<td><a href=\"" . htmlspecialchars($viewUrl) . "\" class=\"btn secondary\">Xem</a> ";
        echo "<a href=\"" . htmlspecialchars($editUrl) . "\" class=\"btn\">Sửa</a> ";
        echo "<form method=\"POST\" style=\"display:inline;\" onsubmit=\"return confirm('Xóa cán bộ?');\">";
        echo "<input type=\"hidden\" name=\"tab\" value=\"nhansu\">";
        echo "<input type=\"hidden\" name=\"sub_action\" value=\"delete_staff\">";
        echo "<input type=\"hidden\" name=\"ma_cbct\" value=\"" . htmlspecialchars($s['ma_cbct']) . "\">";
        echo "<button type=\"submit\" class=\"danger\">Xóa</button></form></td>";
        echo "</tr>";
    }
    echo "</tbody></table></div>\n";
} elseif ($view === 'phancong') {
    $phamViText = ($selectedMonPc !== '') ? ('Môn ' . htmlspecialchars($selectedMonPc)) : 'Tất cả các môn';
    $canCount = count($tuiPhongList) * 2;

    echo "<div class=\"box\">";
    echo "<h3>Danh sách túi bài thi / phòng thi — " . $phamViText . " (" . count($tuiPhongList) . " dòng | Cần tối đa " . $canCount . " CBCT)</h3>";
    echo "<table><thead><tr><th>Môn thi</th><th>Mã túi bài</th><th>Phòng thi</th><th>Số bài</th></tr></thead><tbody>";
    if (count($tuiPhongList) === 0) {
        echo "<tr><td colspan=\"4\">Chưa có dữ liệu túi bài thi / phòng thi.</td></tr>";
    } else {
        foreach ($tuiPhongList as $tpRow) {
            $phongLabel = !empty($tpRow['ten_phong']) ? ($tpRow['ma_phong'] . ' - ' . $tpRow['ten_phong']) : $tpRow['ma_phong'];
            echo "<tr>";
            echo "<td>" . htmlspecialchars($tpRow['ten_mon']) . "</td>";
            echo "<td>" . htmlspecialchars($tpRow['ma_tui_bai']) . "</td>";
            echo "<td>" . htmlspecialchars($phongLabel) . "</td>";
            echo "<td>" . (int)$tpRow['so_bai'] . "</td>";
            echo "</tr>";
        }
    }
    echo "</tbody></table></div>\n";

    echo "<div class=\"box\">";
    echo "<h3>Danh sách cán bộ chấm thi khả dụng — " . $phamViText . " (" . count($cbKhaDungList) . " CBCT khả dụng)</h3>";
    echo "<table><thead><tr><th>Mã CBCT</th><th>Họ tên</th><th>Đơn vị</th><th>Môn thi</th><th>Vai trò</th><th>Trình độ</th><th>Trạng thái</th></tr></thead><tbody>";
    if (count($cbKhaDungList) === 0) {
        echo "<tr><td colspan=\"7\">Không có cán bộ chấm thi khả dụng.</td></tr>";
    } else {
        foreach ($cbKhaDungList as $cbRow) {
            echo "<tr>";
            echo "<td>" . htmlspecialchars($cbRow['ma_cbct']) . "</td>";
            echo "<td>" . htmlspecialchars($cbRow['ho_ten']) . "</td>";
            echo "<td>" . htmlspecialchars($cbRow['don_vi']) . "</td>";
            echo "<td>" . htmlspecialchars($cbRow['ten_mon']) . "</td>";
            echo "<td>" . htmlspecialchars($cbRow['vai_tro']) . "</td>";
            echo "<td>" . htmlspecialchars($cbRow['trinh_do']) . "</td>";
            echo "<td>" . htmlspecialchars($cbRow['trang_thai']) . "</td>";
            echo "</tr>";
        }
    }
    echo "</tbody></table></div>\n";

    echo "<div class=\"box\"><form method=\"POST\">";
    echo "<input type=\"hidden\" name=\"tab\" value=\"phancong\">";
    echo "<input type=\"hidden\" name=\"action\" value=\"auto_assign\">";
    echo "<label><b>Chọn Môn thi:</b></label> <select name=\"ma_mon_pc\" required><option value=\"\">-- Chọn môn thi --</option>";
    foreach ($monList as $m) {
        $sel = ($selectedMonPc === $m['ma_mon']) ? ' selected' : '';
        echo "<option value=\"" . htmlspecialchars($m['ma_mon']) . "\"" . $sel . ">" . htmlspecialchars($m['ten_mon']) . "</option>";
    }
    echo "</select> <button type=\"submit\">Tự động phân công CBCT</button></form></div>\n";

    if (count($draftAssignments) > 0) {
        echo "<div class=\"box\"><h3>Bảng kết quả phân công tạm thời</h3>";
        echo "<table><thead><tr><th>Môn thi</th><th>Mã túi bài</th><th>CBCT 1</th><th>CBCT 2</th></tr></thead><tbody>";
        foreach ($draftAssignments as $da) {
            echo "<tr><td>" . htmlspecialchars($da['ma_mon']) . "</td><td>" . htmlspecialchars($da['ma_tui_bai']) . "</td><td>" . htmlspecialchars($da['ma_cbct1'] . ' - ' . $da['ten_cbct1']) . "</td><td>" . htmlspecialchars($da['ma_cbct2'] . ' - ' . $da['ten_cbct2']) . "</td></tr>";
        }
        echo "</tbody></table><br>";
        echo "<form method=\"POST\" style=\"display:inline;\">";
        echo "<input type=\"hidden\" name=\"tab\" value=\"phancong\">";
        echo "<input type=\"hidden\" name=\"action\" value=\"confirm_assign\">";
        echo "<input type=\"hidden\" name=\"ma_mon_pc\" value=\"" . htmlspecialchars($selectedMonPc) . "\">";
        echo "<input type=\"hidden\" name=\"assignments_json\" value=\"" . htmlspecialchars(json_encode($draftAssignments)) . "\">";
        echo "<button type=\"submit\" class=\"success\">Xác nhận phân công</button></form> ";
        $resetUrl = "?tab=phancong&mon_pc=" . urlencode($selectedMonPc);
        echo "<a href=\"" . htmlspecialchars($resetUrl) . "\" class=\"btn secondary\">Hủy / Phân công lại</a></div>\n";
    }

    echo "<div class=\"box\"><h3>Danh sách phân công đã ghi nhận</h3>";
    echo "<table><thead><tr><th>Mã PC</th><th>Môn thi</th><th>Túi bài</th><th>CBCT 1</th><th>CBCT 2</th><th>Trạng thái</th><th>Quyền nhập điểm</th><th>Thời gian</th></tr></thead><tbody>";
    foreach ($assignedList as $al) {
        $quyen = !empty($al['quyen_nhap_diem']) ? 'Đã cấp' : 'Chưa cấp';
        echo "<tr>";
        echo "<td>" . (int)$al['ma_phan_cong'] . "</td>";
        echo "<td>" . htmlspecialchars($al['ten_mon']) . "</td>";
        echo "<td>" . htmlspecialchars($al['ma_tui_bai']) . "</td>";
        echo "<td>" . htmlspecialchars($al['ma_cbct1'] . ' - ' . $al['ten_cb1']) . "</td>";
        echo "<td>" . htmlspecialchars($al['ma_cbct2'] . ' - ' . $al['ten_cb2']) . "</td>";
        echo "<td>" . htmlspecialchars($al['trang_thai_phan_cong']) . "</td>";
        echo "<td>" . $quyen . "</td>";
        echo "<td>" . htmlspecialchars($al['thoi_gian_phan_cong']) . "</td>";
        echo "</tr>";
    }
    echo "</tbody></table></div>\n";
}

echo "</body>\n</html>";