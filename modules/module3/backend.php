<?php
// Xử lý nghiệp vụ Module 3. Chỉ được nạp từ index.php.
if (!isset($view)) { http_response_code(403); exit; }

/** Đọc tham số dạng chuỗi (bỏ qua nếu bị gửi dạng mảng). */
function m3Str(array $src, string $key): string
{
    return isset($src[$key]) && is_scalar($src[$key]) ? trim((string)$src[$key]) : '';
}

function m3Query(PDO $db, string $sql, array $params = []): array
{
    $stmt = $db->prepare($sql);
    $stmt->execute($params);
    return $stmt->fetchAll(PDO::FETCH_ASSOC);
}

/** Đọc file CSV tải lên, bỏ BOM của Excel, dòng trống và dòng tiêu đề. */
function m3ReadCsv(string $field, string $headerFirstCell): array
{
    $file = $_FILES[$field] ?? null;
    if (!$file || $file['error'] !== UPLOAD_ERR_OK
        || !in_array(strtolower(pathinfo($file['name'], PATHINFO_EXTENSION)), ['csv', 'txt'], true)) {
        throw new RuntimeException('File tải lên không hợp lệ. Chỉ hỗ trợ CSV/TXT (mã hóa UTF-8).');
    }
    $handle = fopen($file['tmp_name'], 'r');
    $rows = [];
    $line = 0;
    while (($cols = fgetcsv($handle, 0, ',', '"', '\\')) !== false) {
        $line++;
        $cols = array_map(static fn($c) => trim((string)$c), $cols);
        if ($line === 1) $cols[0] = preg_replace('/^\xEF\xBB\xBF/', '', $cols[0]);
        if (implode('', $cols) === '') continue;
        if ($line === 1 && strcasecmp($cols[0], $headerFirstCell) === 0) continue;
        if (!preg_match('//u', implode('', $cols))) {
            fclose($handle);
            throw new RuntimeException('File không phải UTF-8. Trong Excel chọn "CSV UTF-8" khi lưu.');
        }
        $rows[$line] = $cols;
    }
    fclose($handle);
    return $rows;
}

// ---------------- Phách & mã bì ----------------

function m3BaiThi(PDO $db, string $maKyThi, string $diaDiem, string $mon, string $phong): array
{
    if ($maKyThi === '' || $diaDiem === '' || $mon === '' || $phong === '') {
        return [];
    }
    return m3Query($db, "
        SELECT bt.maBaiThi, bt.maTuiBaiThi, bt.maPhach, bt.trangThai, pb.soBaoDanh, ts.hoTen,
               m.tenMon, pt.tenPhong, tui.maBi
        FROM BAI_THI bt
        JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
        JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
        JOIN THI_SINH ts ON ts.maThiSinh = hs.maThiSinh
        JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong
        JOIN MON_THI m ON m.maMon = bt.maMon
        JOIN TUI_BAI_THI tui ON tui.maTuiBaiThi = bt.maTuiBaiThi
        WHERE hs.maKyThi = ? AND pt.maDiaDiem = ? AND bt.maMon = ? AND pb.maPhong = ?
        ORDER BY pb.soBaoDanh", [$maKyThi, $diaDiem, $mon, $phong]);
}

/** $input: [soBaoDanh => ['phach' => ..., 'bi' => ...]]. Mã bì thuộc về TÚI bài thi trong cùng kỳ thi. */
function m3CheckPhach(PDO $db, string $maKyThi, array $baiThi, array $input): array
{
    $baiIds = array_column($baiThi, 'maBaiThi');
    $tuiIds = array_column($baiThi, 'maTuiBaiThi');
    $usedPhach = [];
    foreach (m3Query($db, "
        SELECT bt.maBaiThi, bt.maPhach
        FROM BAI_THI bt
        JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
        JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
        WHERE bt.maPhach IS NOT NULL AND hs.maKyThi = ?", [$maKyThi]) as $r) {
        if (!in_array($r['maBaiThi'], $baiIds, true)) $usedPhach[strtoupper($r['maPhach'])] = true;
    }
    $usedBi = [];
    foreach (m3Query($db, "
        SELECT DISTINCT t.maTuiBaiThi, t.maBi
        FROM TUI_BAI_THI t
        LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
        LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
        LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
        WHERE t.maBi <> '' AND t.maKyThi = ?", [$maKyThi]) as $r) {
        if (!in_array($r['maTuiBaiThi'], $tuiIds, true)) $usedBi[strtoupper($r['maBi'])] = true;
    }

    $countPhach = [];
    $biOfTui = [];
    $tuiOfBi = [];
    foreach ($baiThi as $bt) {
        $v = $input[$bt['soBaoDanh']] ?? ['phach' => '', 'bi' => ''];
        if ($v['phach'] !== '') {
            $k = strtoupper($v['phach']);
            $countPhach[$k] = ($countPhach[$k] ?? 0) + 1;
        }
        if ($v['bi'] !== '') {
            $biOfTui[$bt['maTuiBaiThi']][strtoupper($v['bi'])] = true;
            $tuiOfBi[strtoupper($v['bi'])][$bt['maTuiBaiThi']] = true;
        }
    }

    $result = [];
    foreach ($baiThi as $bt) {
        $v = $input[$bt['soBaoDanh']] ?? ['phach' => '', 'bi' => ''];
        $loi = [];
        if ($v['phach'] === '' || $v['bi'] === '') {
            $loi[] = 'Thiếu mã phách hoặc mã bì';
        } else {
            $p = strtoupper($v['phach']);
            $b = strtoupper($v['bi']);
            if (!preg_match('/^[A-Za-z0-9_-]{3,30}$/', $v['phach'])) $loi[] = 'Mã phách sai quy cách';
            if (!preg_match('/^[A-Za-z0-9_-]{3,30}$/', $v['bi'])) $loi[] = 'Mã bì sai quy cách';
            if ($countPhach[$p] > 1 || isset($usedPhach[$p])) $loi[] = 'Mã phách bị trùng';
            if (count($biOfTui[$bt['maTuiBaiThi']]) > 1) $loi[] = 'Các bài cùng một túi phải cùng mã bì';
            if (count($tuiOfBi[$b]) > 1 || isset($usedBi[$b])) $loi[] = 'Mã bì đã dùng cho túi khác';
        }
        $result[] = $bt + ['phachMoi' => $v['phach'], 'biMoi' => $v['bi'], 'loi' => implode('; ', $loi)];
    }
    return $result;
}

function m3SavePhach(PDO $db, array $checked): void
{
    $db->beginTransaction();
    try {
        // Bài đã chấm giữ nguyên trạng thái để không làm hỏng dữ liệu điểm của module khác.
        $updBai = $db->prepare("UPDATE BAI_THI SET maPhach = ?,
            trangThai = CASE WHEN trangThai = 'Đã chấm' THEN trangThai ELSE 'Đã làm phách' END
            WHERE maBaiThi = ?");
        $updTui = $db->prepare("UPDATE TUI_BAI_THI SET maBi = ? WHERE maTuiBaiThi = ?");
        foreach ($checked as $r) {
            $updBai->execute([$r['phachMoi'], $r['maBaiThi']]);
            $updTui->execute([$r['biMoi'], $r['maTuiBaiThi']]);
        }
        $db->commit();
    } catch (Throwable $e) {
        $db->rollBack();
        throw $e;
    }
}

// ---------------- Nhân sự chấm thi ----------------

/** Trả về danh sách lỗi của một danh sách cán bộ mới. */
function m3CheckStaff(PDO $db, array $items, string $maKyThi): array
{
    if ($maKyThi === '') return ['Vui lòng chọn kỳ thi trước khi thêm cán bộ chấm thi.'];
    $mon = array_column(m3Query($db, "SELECT maMon FROM MON_THI"), 'maMon');
    $existing = [];
    foreach (m3Query($db, "SELECT maCBCT, hoTen, donVi, maMon, vaiTro, trinhDo FROM CAN_BO_CHAM_THI") as $r) {
        $existing[strtoupper($r['maCBCT'])] = $r;
    }
    $scoped = [];
    foreach (m3Query($db, "SELECT maCBCT FROM CAN_BO_CHAM_THI_KY_THI WHERE maKyThi = ?", [$maKyThi]) as $r) {
        $scoped[strtoupper($r['maCBCT'])] = true;
    }
    $seen = [];
    $errors = [];
    foreach ($items as $i => $it) {
        $label = 'Cán bộ thứ ' . ($i + 1) . ' (' . $it['maCBCT'] . ')';
        if (!preg_match('/^[A-Za-z0-9_-]{1,10}$/', $it['maCBCT'])) $errors[] = "$label: mã CBCT phải gồm 1-10 chữ/số.";
        elseif (isset($seen[strtoupper($it['maCBCT'])])) $errors[] = "$label: mã CBCT bị lặp trong file.";
        elseif (isset($scoped[strtoupper($it['maCBCT'])])) $errors[] = "$label: cán bộ đã thuộc kỳ thi đang chọn.";
        if ($it['hoTen'] === '' || $it['donVi'] === '') $errors[] = "$label: thiếu họ tên hoặc đơn vị.";
        if (!in_array($it['maMon'], $mon, true)) $errors[] = "$label: mã môn \"{$it['maMon']}\" không có trong MON_THI.";
        $key = strtoupper($it['maCBCT']);
        if (isset($existing[$key])) {
            $old = $existing[$key];
            foreach (['hoTen', 'donVi', 'maMon', 'vaiTro', 'trinhDo'] as $field) {
                if (trim((string)$old[$field]) !== trim((string)$it[$field])) {
                    $errors[] = "$label: mã này đã có hồ sơ cán bộ khác thông tin.";
                    break;
                }
            }
        }
        $seen[strtoupper($it['maCBCT'])] = true;
    }
    return $errors;
}

function m3StaffItem(array $c): array
{
    $keys = ['maCBCT', 'hoTen', 'donVi', 'maMon', 'vaiTro', 'trinhDo'];
    $item = [];
    foreach ($keys as $i => $k) {
        $value = $c[$k] ?? $c[$i] ?? '';
        $item[$k] = is_scalar($value) ? trim((string)$value) : '';
    }
    $item['maMon'] = strtoupper($item['maMon']);
    return $item;
}

function m3SaveStaff(PDO $db, array $items, string $maKyThi): void
{
    if ($maKyThi === '') throw new RuntimeException('Vui lòng chọn kỳ thi trước khi lưu cán bộ chấm thi.');
    $db->beginTransaction();
    try {
        $ins = $db->prepare("INSERT INTO CAN_BO_CHAM_THI (maCBCT, hoTen, donVi, maMon, vaiTro, trinhDo, trangThai)
                             VALUES (?, ?, ?, ?, ?, ?, 'Khả dụng')");
        $find = $db->prepare("SELECT maCBCT, hoTen, donVi, maMon, vaiTro, trinhDo FROM CAN_BO_CHAM_THI WHERE maCBCT = ? LIMIT 1");
        $scope = $db->prepare("INSERT INTO CAN_BO_CHAM_THI_KY_THI (maCBCT, maKyThi, trangThai) VALUES (?, ?, 'Khả dụng')");
        foreach ($items as $it) {
            $find->execute([$it['maCBCT']]);
            $existing = $find->fetch(PDO::FETCH_ASSOC);
            if (!$existing) {
                $ins->execute(array_values($it));
            } else {
                foreach (['hoTen', 'donVi', 'maMon', 'vaiTro', 'trinhDo'] as $field) {
                    if (trim((string)$existing[$field]) !== trim((string)$it[$field])) {
                        throw new RuntimeException('Thông tin cán bộ đã thay đổi. Vui lòng tải file lại trước khi lưu.');
                    }
                }
            }
            $scope->execute([$it['maCBCT'], $maKyThi]);
        }
        $db->commit();
    } catch (Throwable $e) {
        $db->rollBack();
        throw $e;
    }
}

function m3IsAssigned(PDO $db, string $maCBCT, string $maKyThi = ''): bool
{
    if ($maKyThi === '') {
        return (bool)m3Query($db, "SELECT 1 FROM PHAN_CONG_CHAM_THI WHERE maCBCT1 = ? OR maCBCT2 = ?", [$maCBCT, $maCBCT]);
    }
    return (bool)m3Query($db, "
        SELECT 1
        FROM PHAN_CONG_CHAM_THI pc
        JOIN TUI_BAI_THI t ON t.maTuiBaiThi=pc.maTuiBaiThi
        LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi=t.maTuiBaiThi
        LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo=bt.maPhanBo
        LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo=pb.maHoSo
        WHERE (pc.maCBCT1=? OR pc.maCBCT2=?)
          AND t.maKyThi = ?
        LIMIT 1", [$maCBCT, $maCBCT, $maKyThi]);
}

// ---------------- Phân công chấm thi ----------------

/** Mỗi túi chưa phân công thuộc kỳ thi nhận 2 CBCT khả dụng đúng môn. */
function m3Draft(PDO $db, string $mon, string $maKyThi): array
{
    if ($maKyThi === '') {
        throw new RuntimeException('Vui lòng chọn kỳ thi.');
    }
    if ($mon === '') {
        throw new RuntimeException('Vui lòng chọn môn thi.');
    }
    $tui = m3Query($db, "
        SELECT DISTINCT t.maTuiBaiThi
        FROM TUI_BAI_THI t
        LEFT JOIN PHAN_CONG_CHAM_THI pc ON pc.maTuiBaiThi = t.maTuiBaiThi
        LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
        LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
        LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
        WHERE t.maKyThi = ?
          AND t.maMon = ?
          AND pc.maTuiBaiThi IS NULL
        ORDER BY t.maTuiBaiThi", [$maKyThi, $mon]);
    if (!$tui) throw new RuntimeException('Môn này trong kỳ thi đang chọn không còn túi bài thi nào cần phân công.');
    $cb = m3Query($db, "SELECT cb.maCBCT, cb.hoTen
        FROM CAN_BO_CHAM_THI cb
        JOIN CAN_BO_CHAM_THI_KY_THI scope ON scope.maCBCT=cb.maCBCT
        WHERE cb.maMon = ? AND scope.maKyThi = ? AND scope.trangThai = 'Khả dụng'
        ORDER BY cb.maCBCT", [$mon, $maKyThi]);
    $need = count($tui) * 2;
    if (count($cb) < $need) {
        throw new RuntimeException("Không đủ cán bộ chấm thi: cần $need người khả dụng, hiện có " . count($cb) . '.');
    }
    $draft = [];
    foreach ($tui as $i => $t) {
        $draft[] = ['maTuiBaiThi' => $t['maTuiBaiThi'], 'cb1' => $cb[$i * 2], 'cb2' => $cb[$i * 2 + 1]];
    }
    return $draft;
}

function m3SaveAssign(PDO $db, array $draft, string $actor, string $maKyThi): void
{
    $db->beginTransaction();
    try {
        $ins = $db->prepare("INSERT INTO PHAN_CONG_CHAM_THI (maTuiBaiThi, maCBCT1, maCBCT2, nguoiThucHien) VALUES (?, ?, ?, ?)");
        $upd = $db->prepare("UPDATE CAN_BO_CHAM_THI_KY_THI SET trangThai = 'Đã phân công' WHERE maKyThi = ? AND maCBCT IN (?, ?)");
        foreach ($draft as $d) {
            $ins->execute([$d['maTuiBaiThi'], $d['cb1']['maCBCT'], $d['cb2']['maCBCT'], $actor]);
            $upd->execute([$maKyThi, $d['cb1']['maCBCT'], $d['cb2']['maCBCT']]);
        }
        $db->commit();
    } catch (Throwable $e) {
        $db->rollBack();
        throw $e;
    }
}

// ============================================================================
// XỬ LÝ REQUEST
// ============================================================================
$errors = [];
$success = '';
$preview = [];
$staged = [];
$draft = [];
$kyThiList = $diemThiList = $monList = $phongList = $baiThi = $staffList = $tuiList = $cbList = $assigned = [];

$maKyThi = m3Str($_REQUEST, 'maKyThi');
$diaDiem = m3Str($_REQUEST, 'diem_thi');
$monPhach = m3Str($_REQUEST, 'mon_thi');
$phong = m3Str($_REQUEST, 'phong_thi');
$filterMon = m3Str($_GET, 'mon');
$detailId = m3Str($_GET, 'detail');
$editId = m3Str($_GET, 'edit');
$monPc = m3Str($_REQUEST, 'mon_pc');
$db = null;

try {
    $db = getDatabaseConnection();
    $kyThiList = m3Query($db, "
        SELECT maKyThi, tenKyThi, trangThai, CONCAT(tenKyThi, ' (', maKyThi, ')') AS tenHienThi
        FROM KY_THI
        ORDER BY CASE WHEN trangThai IN ('Đang mở', 'Đang chuẩn bị', 'Đang diễn ra', 'Đang xét tuyển') THEN 0 ELSE 1 END,
                 ngayBatDau DESC, maKyThi DESC
    ");
    if ($kyThiList && ($maKyThi === '' || !in_array($maKyThi, array_column($kyThiList, 'maKyThi'), true))) {
        $maKyThi = $kyThiList[0]['maKyThi'];
    }

    $action = $_SERVER['REQUEST_METHOD'] === 'POST' ? m3Str($_POST, 'action') : '';
    if ($_SERVER['REQUEST_METHOD'] === 'POST' && !hash_equals($_SESSION['csrf'] ?? '', m3Str($_POST, 'csrf'))) {
        $action = '';
        throw new RuntimeException('Phiên thao tác không hợp lệ. Vui lòng tải lại trang và thử lại.');
    }

    if ($view === 'phach' && $action !== '') {
        $rows = m3BaiThi($db, $maKyThi, $diaDiem, $monPhach, $phong);
        if (!$rows) throw new RuntimeException('Chưa chọn đủ kỳ thi, điểm thi, môn thi, phòng thi.');
        $input = [];
        if ($action === 'check_manual') {
            foreach ($rows as $r) {
                $sbd = $r['soBaoDanh'];
                $input[$sbd] = [
                    'phach' => m3Str((array)($_POST['ma_phach'] ?? []), $sbd),
                    'bi' => m3Str((array)($_POST['ma_bi'] ?? []), $sbd),
                ];
            }
        } elseif ($action === 'check_file') {
            foreach (m3ReadCsv('file_phach', 'SBD') as $line => $c) {
                if (count($c) < 3) throw new RuntimeException("Dòng $line thiếu cột (cần: SBD, MaPhach, MaBi).");
                $input[$c[0]] = ['phach' => $c[1], 'bi' => $c[2]];
            }
            $unknown = array_diff(array_map('strval', array_keys($input)), array_column($rows, 'soBaoDanh'));
            if ($unknown) throw new RuntimeException('SBD không thuộc phòng thi đang chọn: ' . implode(', ', $unknown));
        } elseif ($action === 'confirm_save') {
            $decoded = json_decode(m3Str($_POST, 'preview_data'), true);
            foreach ((is_array($decoded) ? $decoded : []) as $sbd => $v) {
                $input[$sbd] = ['phach' => m3Str((array)$v, 'phach'), 'bi' => m3Str((array)$v, 'bi')];
            }
        }
        // Luôn kiểm tra lại trên server, kể cả lúc xác nhận lưu.
        $preview = m3CheckPhach($db, $maKyThi, $rows, $input);
        $bad = count(array_filter($preview, static fn($r) => $r['loi'] !== ''));
        if ($bad) {
            $errors[] = "Dữ liệu bị trùng hoặc sai quy cách ($bad dòng lỗi).";
        } elseif ($action === 'confirm_save') {
            m3SavePhach($db, $preview);
            $success = 'Cập nhật phách & mã bì thành công (' . count($preview) . ' bài thi).';
            $preview = [];
            unset($_POST['ma_phach'], $_POST['ma_bi']);
        }
    }

    if ($view === 'nhansu' && $action !== '') {
        if ($action === 'upload_staff') {
            $items = [];
            foreach (m3ReadCsv('file_cbct', 'MaCBCT') as $line => $c) {
                if (count($c) < 6) throw new RuntimeException("Dòng $line thiếu cột (cần: MaCBCT, HoTen, DonVi, MaMon, VaiTro, TrinhDo).");
                $items[] = m3StaffItem($c);
            }
            if (!$items) throw new RuntimeException('File không có dữ liệu.');
            $errors = m3CheckStaff($db, $items, $maKyThi);
            if (!$errors) $staged = $items;
        } elseif ($action === 'save_staff') {
            $decoded = json_decode(m3Str($_POST, 'staff_json'), true);
            $items = array_map(static fn($c) => m3StaffItem((array)$c), array_values(is_array($decoded) ? $decoded : []));
            if (!$items) throw new RuntimeException('Không có dữ liệu để lưu.');
            $errors = m3CheckStaff($db, $items, $maKyThi);
            if (!$errors) {
                m3SaveStaff($db, $items, $maKyThi);
                $success = 'Thêm cán bộ chấm thi thành công (' . count($items) . ' người).';
            }
        } elseif ($action === 'update_staff') {
            $it = m3StaffItem($_POST);
            $old = m3Query($db, "SELECT maMon FROM CAN_BO_CHAM_THI WHERE maCBCT = ?", [$it['maCBCT']]);
            if (!$old) throw new RuntimeException('Không tìm thấy cán bộ.');
            if ($it['hoTen'] === '' || $it['donVi'] === ''
                || !m3Query($db, "SELECT 1 FROM MON_THI WHERE maMon = ?", [$it['maMon']])) {
                throw new RuntimeException('Họ tên, đơn vị và môn chấm không được để trống.');
            }
            if ($old[0]['maMon'] !== $it['maMon'] && m3IsAssigned($db, $it['maCBCT'])) {
                throw new RuntimeException('Không được đổi môn của cán bộ đã được phân công.');
            }
            $db->prepare("UPDATE CAN_BO_CHAM_THI SET hoTen = ?, donVi = ?, maMon = ?, vaiTro = ?, trinhDo = ? WHERE maCBCT = ?")
               ->execute([$it['hoTen'], $it['donVi'], $it['maMon'], $it['vaiTro'], $it['trinhDo'], $it['maCBCT']]);
            $success = 'Cập nhật cán bộ ' . $it['maCBCT'] . ' thành công.';
            $editId = '';
        } elseif ($action === 'delete_staff') {
            $id = m3Str($_POST, 'maCBCT');
            if (m3IsAssigned($db, $id, $maKyThi)) throw new RuntimeException("Không thể gỡ cán bộ đã được phân công trong kỳ thi này ($id).");
            $db->prepare("DELETE FROM CAN_BO_CHAM_THI_KY_THI WHERE maCBCT = ? AND maKyThi = ?")->execute([$id, $maKyThi]);
            $success = "Đã gỡ cán bộ $id khỏi kỳ thi đang chọn.";
        }
    }

    if ($view === 'phancong' && $action !== '') {
        if ($action === 'auto_assign') {
            $draft = m3Draft($db, $monPc, $maKyThi);
        } elseif ($action === 'confirm_assign') {
            // Tính lại trên server thay vì tin dữ liệu gửi từ trình duyệt.
            $fresh = m3Draft($db, $monPc, $maKyThi);
            if (!hash_equals(sha1(json_encode($fresh)), m3Str($_POST, 'draft_hash'))) {
                throw new RuntimeException('Dữ liệu đã thay đổi. Vui lòng bấm phân công lại.');
            }
            m3SaveAssign($db, $fresh, $_SESSION['maNguoiDung'], $maKyThi);
            $success = 'Phân công thành công (' . count($fresh) . ' túi bài).';
        }
    }
} catch (RuntimeException $e) {
    if ($e instanceof PDOException) { error_log($e->getMessage()); $errors[] = databaseConnectionHint($e); }
    else $errors[] = $e->getMessage();
}

// ---------------- Nạp dữ liệu hiển thị ----------------
if ($db) {
    try {
        $monList = m3Query($db, "SELECT maMon, tenMon FROM MON_THI ORDER BY tenMon");
        if ($view === 'phach') {
            $diemThiList = m3Query($db, "
                SELECT DISTINCT dd.maDiaDiem, dd.tenDiaDiem
                FROM DIA_DIEM_THI dd
                JOIN PHONG_THI pt ON pt.maDiaDiem = dd.maDiaDiem
                JOIN PHAN_BO_THI_SINH pb ON pb.maPhong = pt.maPhong
                JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                JOIN BAI_THI bt ON bt.maPhanBo = pb.maPhanBo
                WHERE hs.maKyThi = ?
                ORDER BY dd.maDiaDiem, dd.tenDiaDiem", [$maKyThi]);
            if ($diaDiem !== '' && !in_array($diaDiem, array_column($diemThiList, 'maDiaDiem'), true)) {
                $diaDiem = '';
            }
            $monList = m3Query($db, "
                SELECT DISTINCT m.maMon, m.tenMon
                FROM BAI_THI bt
                JOIN MON_THI m ON m.maMon = bt.maMon
                JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
                JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong
                WHERE hs.maKyThi = ? AND pt.maDiaDiem = ?
                ORDER BY FIELD(m.maMon, 'MON_TOAN', 'MON_VAN', 'MON_ANH', 'MON_CHUYEN'), m.tenMon", [$maKyThi, $diaDiem]);
            if ($monPhach !== '' && !in_array($monPhach, array_column($monList, 'maMon'), true)) {
                $monPhach = '';
            }
            $phongList = m3Query($db, "
                SELECT DISTINCT pt.maPhong, pt.tenPhong
                FROM BAI_THI bt
                JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
                JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong
                WHERE hs.maKyThi = ? AND pt.maDiaDiem = ? AND bt.maMon = ?
                ORDER BY pt.tenPhong", [$maKyThi, $diaDiem, $monPhach]);
            if ($phong !== '' && !in_array($phong, array_column($phongList, 'maPhong'), true)) {
                $phong = '';
            }
            $baiThi = m3BaiThi($db, $maKyThi, $diaDiem, $monPhach, $phong);
        } elseif ($view === 'nhansu') {
            $staffList = m3Query($db, "SELECT cb.*, scope.trangThai AS trangThaiKyThi, m.tenMon FROM CAN_BO_CHAM_THI cb
                JOIN MON_THI m ON m.maMon = cb.maMon
                JOIN CAN_BO_CHAM_THI_KY_THI scope ON scope.maCBCT=cb.maCBCT
                WHERE scope.maKyThi = ? AND (? = '' OR cb.maMon = ?)
                ORDER BY cb.maMon, cb.maCBCT", [$maKyThi, $filterMon, $filterMon]);
        } else {
            $tuiList = m3Query($db, "
                SELECT m.tenMon, t.maTuiBaiThi, CONCAT(COALESCE(dd.tenDiaDiem, ''), ' - ', COALESCE(pt.tenPhong, '')) AS tenPhong,
                       COUNT(DISTINCT bt.maBaiThi) AS soBai,
                       CASE WHEN pc.maTuiBaiThi IS NOT NULL THEN 'Đã phân công' ELSE 'Chưa phân công' END AS trangThaiPC
                FROM TUI_BAI_THI t
                JOIN MON_THI m ON m.maMon = t.maMon
                LEFT JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
                LEFT JOIN DIA_DIEM_THI dd ON dd.maDiaDiem = pt.maDiaDiem
                LEFT JOIN PHAN_CONG_CHAM_THI pc ON pc.maTuiBaiThi = t.maTuiBaiThi
                LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
                LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
                LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                WHERE t.maKyThi = ?
                  AND (? = '' OR t.maMon = ?)
                GROUP BY m.tenMon, t.maTuiBaiThi, dd.tenDiaDiem, pt.tenPhong, pc.maTuiBaiThi
                ORDER BY m.tenMon, t.maTuiBaiThi", [$maKyThi, $monPc, $monPc]);
            $cbList = m3Query($db, "SELECT cb.*, m.tenMon FROM CAN_BO_CHAM_THI cb
                JOIN MON_THI m ON m.maMon = cb.maMon
                JOIN CAN_BO_CHAM_THI_KY_THI scope ON scope.maCBCT=cb.maCBCT
                WHERE scope.maKyThi = ? AND scope.trangThai = 'Khả dụng'
                  AND (? = '' OR cb.maMon = ?)
                ORDER BY cb.maMon, cb.maCBCT", [$maKyThi, $monPc, $monPc]);
            $assigned = m3Query($db, "
                SELECT DISTINCT pc.*, m.tenMon, c1.hoTen AS ten1, c2.hoTen AS ten2
                FROM PHAN_CONG_CHAM_THI pc
                JOIN TUI_BAI_THI t ON t.maTuiBaiThi = pc.maTuiBaiThi
                JOIN MON_THI m ON m.maMon = t.maMon
                JOIN CAN_BO_CHAM_THI c1 ON c1.maCBCT = pc.maCBCT1
                JOIN CAN_BO_CHAM_THI c2 ON c2.maCBCT = pc.maCBCT2
                LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
                LEFT JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
                LEFT JOIN HO_SO_DU_THI hs ON hs.maHoSo = pb.maHoSo
                WHERE t.maKyThi = ?
                  AND (? = '' OR t.maMon = ?)
                ORDER BY pc.maPhanCong DESC", [$maKyThi, $monPc, $monPc]);
        }
    } catch (PDOException $e) {
        error_log($e->getMessage());
        $hint = databaseConnectionHint($e);
        if (stripos($e->getMessage(), 'CHAM_THI') !== false) {
            $hint = 'Chưa có bảng của Module 3. Import database/tuyen_sinh_10.sql trong phpMyAdmin.';
        }
        $errors[] = $hint;
    }
} elseif (!$errors) {
    $errors[] = 'Không kết nối được cơ sở dữ liệu.';
}
