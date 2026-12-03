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

function m3BaiThi(PDO $db, string $diaDiem, string $mon, string $phong): array
{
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
        WHERE pt.maDiaDiem = ? AND bt.maMon = ? AND pb.maPhong = ?
        ORDER BY pb.soBaoDanh", [$diaDiem, $mon, $phong]);
}

/** $input: [soBaoDanh => ['phach' => ..., 'bi' => ...]]. Mã bì thuộc về TÚI bài thi. */
function m3CheckPhach(PDO $db, array $baiThi, array $input): array
{
    $baiIds = array_column($baiThi, 'maBaiThi');
    $tuiIds = array_column($baiThi, 'maTuiBaiThi');
    $usedPhach = [];
    foreach (m3Query($db, "SELECT maBaiThi, maPhach FROM BAI_THI WHERE maPhach IS NOT NULL") as $r) {
        if (!in_array($r['maBaiThi'], $baiIds, true)) $usedPhach[strtoupper($r['maPhach'])] = true;
    }
    $usedBi = [];
    foreach (m3Query($db, "SELECT maTuiBaiThi, maBi FROM TUI_BAI_THI") as $r) {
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
function m3CheckStaff(PDO $db, array $items): array
{
    $mon = array_column(m3Query($db, "SELECT maMon FROM MON_THI"), 'maMon');
    $seen = [];
    foreach (m3Query($db, "SELECT maCBCT FROM CAN_BO_CHAM_THI") as $r) $seen[strtoupper($r['maCBCT'])] = true;
    $errors = [];
    foreach ($items as $i => $it) {
        $label = 'Cán bộ thứ ' . ($i + 1) . ' (' . $it['maCBCT'] . ')';
        if (!preg_match('/^[A-Za-z0-9_-]{1,10}$/', $it['maCBCT'])) $errors[] = "$label: mã CBCT phải gồm 1-10 chữ/số.";
        elseif (isset($seen[strtoupper($it['maCBCT'])])) $errors[] = "$label: mã CBCT đã tồn tại.";
        if ($it['hoTen'] === '' || $it['donVi'] === '') $errors[] = "$label: thiếu họ tên hoặc đơn vị.";
        if (!in_array($it['maMon'], $mon, true)) $errors[] = "$label: mã môn \"{$it['maMon']}\" không có trong MON_THI.";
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

function m3SaveStaff(PDO $db, array $items): void
{
    $db->beginTransaction();
    try {
        $ins = $db->prepare("INSERT INTO CAN_BO_CHAM_THI (maCBCT, hoTen, donVi, maMon, vaiTro, trinhDo, trangThai)
                             VALUES (?, ?, ?, ?, ?, ?, 'Khả dụng')");
        foreach ($items as $it) $ins->execute(array_values($it));
        $db->commit();
    } catch (Throwable $e) {
        $db->rollBack();
        throw $e;
    }
}

function m3IsAssigned(PDO $db, string $maCBCT): bool
{
    return (bool)m3Query($db, "SELECT 1 FROM PHAN_CONG_CHAM_THI WHERE maCBCT1 = ? OR maCBCT2 = ?", [$maCBCT, $maCBCT]);
}

// ---------------- Phân công chấm thi ----------------

/** Mỗi túi của kỳ thi đã chọn, chưa phân công, nhận 2 CBCT đúng môn và chưa được phân công trong kỳ thi đó. */
function m3Draft(PDO $db, string $kyThi, string $mon): array
{
    if ($kyThi === '' || !m3Query($db, "SELECT 1 FROM KY_THI WHERE maKyThi = ?", [$kyThi])) {
        throw new RuntimeException('Vui lòng chọn kỳ thi.');
    }
    if ($mon === '') throw new RuntimeException('Vui lòng chọn môn thi.');
    $tui = m3Query($db, "SELECT t.maTuiBaiThi FROM TUI_BAI_THI t
        LEFT JOIN PHAN_CONG_CHAM_THI pc ON pc.maTuiBaiThi = t.maTuiBaiThi
        WHERE t.maMon = ? AND pc.maTuiBaiThi IS NULL AND EXISTS (SELECT 1 FROM BAI_THI bt2
                JOIN PHAN_BO_THI_SINH pb2 ON pb2.maPhanBo = bt2.maPhanBo
                JOIN HO_SO_DU_THI hs2 ON hs2.maHoSo = pb2.maHoSo
                WHERE bt2.maTuiBaiThi = t.maTuiBaiThi AND hs2.maKyThi = ?) ORDER BY t.maTuiBaiThi", [$mon, $kyThi]);
    if (!$tui) throw new RuntimeException('Kỳ thi và môn này không còn túi bài thi nào cần phân công.');
    $cb = m3CanBoKhaDung($db, $kyThi, $mon);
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

/** CBCT đúng môn (hoặc mọi môn nếu $mon rỗng) chưa chấm túi nào thuộc kỳ thi này. */
function m3CanBoKhaDung(PDO $db, string $kyThi, string $mon): array
{
    return m3Query($db, "SELECT cb.*, m.tenMon FROM CAN_BO_CHAM_THI cb
        JOIN MON_THI m ON m.maMon = cb.maMon
        WHERE (? = '' OR cb.maMon = ?) AND NOT EXISTS (
            SELECT 1 FROM PHAN_CONG_CHAM_THI pc
            JOIN TUI_BAI_THI t ON t.maTuiBaiThi = pc.maTuiBaiThi
            WHERE (pc.maCBCT1 = cb.maCBCT OR pc.maCBCT2 = cb.maCBCT) AND EXISTS (SELECT 1 FROM BAI_THI bt2
                JOIN PHAN_BO_THI_SINH pb2 ON pb2.maPhanBo = bt2.maPhanBo
                JOIN HO_SO_DU_THI hs2 ON hs2.maHoSo = pb2.maHoSo
                WHERE bt2.maTuiBaiThi = t.maTuiBaiThi AND hs2.maKyThi = ?))
        ORDER BY cb.maMon, cb.maCBCT", [$mon, $mon, $kyThi]);
}

function m3SaveAssign(PDO $db, array $draft, string $actor): void
{
    $db->beginTransaction();
    try {
        $ins = $db->prepare("INSERT INTO PHAN_CONG_CHAM_THI (maTuiBaiThi, maCBCT1, maCBCT2, nguoiThucHien) VALUES (?, ?, ?, ?)");
        $upd = $db->prepare("UPDATE CAN_BO_CHAM_THI SET trangThai = 'Đã phân công' WHERE maCBCT IN (?, ?)");
        foreach ($draft as $d) {
            $ins->execute([$d['maTuiBaiThi'], $d['cb1']['maCBCT'], $d['cb2']['maCBCT'], $actor]);
            $upd->execute([$d['cb1']['maCBCT'], $d['cb2']['maCBCT']]);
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
$diemThiList = $monList = $phongList = $baiThi = $staffList = $tuiList = $cbList = $assigned = [];

$diaDiem = m3Str($_REQUEST, 'diem_thi');
$monPhach = m3Str($_REQUEST, 'mon_thi');
$phong = m3Str($_REQUEST, 'phong_thi');
$filterMon = m3Str($_GET, 'mon');
$detailId = m3Str($_GET, 'detail');
$editId = m3Str($_GET, 'edit');
$monPc = m3Str($_REQUEST, 'mon_pc');
$kyPc = m3Str($_REQUEST, 'ky_pc');
$kyList = [];
$db = null;

try {
    $db = getDatabaseConnection();
    $action = $_SERVER['REQUEST_METHOD'] === 'POST' ? m3Str($_POST, 'action') : '';
    if ($_SERVER['REQUEST_METHOD'] === 'POST' && !hash_equals($_SESSION['csrf'] ?? '', m3Str($_POST, 'csrf'))) {
        $action = '';
        throw new RuntimeException('Phiên thao tác không hợp lệ. Vui lòng tải lại trang và thử lại.');
    }

    if ($view === 'phach' && $action !== '') {
        $rows = m3BaiThi($db, $diaDiem, $monPhach, $phong);
        if (!$rows) throw new RuntimeException('Chưa chọn đủ điểm thi, môn thi, phòng thi.');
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
        $preview = m3CheckPhach($db, $rows, $input);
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
            $errors = m3CheckStaff($db, $items);
            if (!$errors) $staged = $items;
        } elseif ($action === 'save_staff') {
            $decoded = json_decode(m3Str($_POST, 'staff_json'), true);
            $items = array_map(static fn($c) => m3StaffItem((array)$c), array_values(is_array($decoded) ? $decoded : []));
            if (!$items) throw new RuntimeException('Không có dữ liệu để lưu.');
            $errors = m3CheckStaff($db, $items);
            if (!$errors) {
                m3SaveStaff($db, $items);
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
            if (m3IsAssigned($db, $id)) throw new RuntimeException("Không được xóa cán bộ đã được phân công ($id).");
            $db->prepare("DELETE FROM CAN_BO_CHAM_THI WHERE maCBCT = ?")->execute([$id]);
            $success = "Đã xóa cán bộ $id.";
        }
    }

    if ($view === 'phancong' && $action !== '') {
        if ($action === 'auto_assign') {
            $draft = m3Draft($db, $kyPc, $monPc);
        } elseif ($action === 'confirm_assign') {
            // Tính lại trên server thay vì tin dữ liệu gửi từ trình duyệt.
            $fresh = m3Draft($db, $kyPc, $monPc);
            if (!hash_equals(sha1(json_encode($fresh)), m3Str($_POST, 'draft_hash'))) {
                throw new RuntimeException('Dữ liệu đã thay đổi. Vui lòng bấm phân công lại.');
            }
            m3SaveAssign($db, $fresh, $_SESSION['maNguoiDung']);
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
            $diemThiList = m3Query($db, "SELECT maDiaDiem, tenDiaDiem FROM DIA_DIEM_THI ORDER BY tenDiaDiem");
            $monList = m3Query($db, "SELECT DISTINCT m.maMon, m.tenMon FROM BAI_THI bt
                JOIN MON_THI m ON m.maMon = bt.maMon
                JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
                JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong
                WHERE pt.maDiaDiem = ? ORDER BY m.tenMon", [$diaDiem]);
            $phongList = m3Query($db, "SELECT DISTINCT pt.maPhong, pt.tenPhong FROM BAI_THI bt
                JOIN PHAN_BO_THI_SINH pb ON pb.maPhanBo = bt.maPhanBo
                JOIN PHONG_THI pt ON pt.maPhong = pb.maPhong
                WHERE pt.maDiaDiem = ? AND bt.maMon = ? ORDER BY pt.tenPhong", [$diaDiem, $monPhach]);
            $baiThi = m3BaiThi($db, $diaDiem, $monPhach, $phong);
        } elseif ($view === 'nhansu') {
            $staffList = m3Query($db, "SELECT cb.*, m.tenMon FROM CAN_BO_CHAM_THI cb
                JOIN MON_THI m ON m.maMon = cb.maMon
                WHERE (? = '' OR cb.maMon = ?) ORDER BY cb.maMon, cb.maCBCT", [$filterMon, $filterMon]);
        } else {
            $kyList = m3Query($db, "SELECT maKyThi, tenKyThi FROM KY_THI ORDER BY ngayBatDau DESC, maKyThi");
            $tuiList = m3Query($db, "SELECT m.tenMon, t.maTuiBaiThi, pt.tenPhong, COUNT(bt.maBaiThi) AS soBai
                FROM TUI_BAI_THI t
                JOIN MON_THI m ON m.maMon = t.maMon
                LEFT JOIN PHONG_THI pt ON pt.maPhong = t.maPhong
                LEFT JOIN BAI_THI bt ON bt.maTuiBaiThi = t.maTuiBaiThi
                WHERE (? = '' OR t.maMon = ?) AND (? = '' OR EXISTS (SELECT 1 FROM BAI_THI bt2
                JOIN PHAN_BO_THI_SINH pb2 ON pb2.maPhanBo = bt2.maPhanBo
                JOIN HO_SO_DU_THI hs2 ON hs2.maHoSo = pb2.maHoSo
                WHERE bt2.maTuiBaiThi = t.maTuiBaiThi AND hs2.maKyThi = ?))
                GROUP BY m.tenMon, t.maTuiBaiThi, pt.tenPhong ORDER BY m.tenMon, t.maTuiBaiThi", [$monPc, $monPc, $kyPc, $kyPc]);
            $cbList = m3CanBoKhaDung($db, $kyPc, $monPc);
            $assigned = m3Query($db, "SELECT pc.*, m.tenMon, c1.hoTen AS ten1, c2.hoTen AS ten2
                FROM PHAN_CONG_CHAM_THI pc
                JOIN TUI_BAI_THI t ON t.maTuiBaiThi = pc.maTuiBaiThi
                JOIN MON_THI m ON m.maMon = t.maMon
                JOIN CAN_BO_CHAM_THI c1 ON c1.maCBCT = pc.maCBCT1
                JOIN CAN_BO_CHAM_THI c2 ON c2.maCBCT = pc.maCBCT2
                WHERE (? = '' OR EXISTS (SELECT 1 FROM BAI_THI bt2
                JOIN PHAN_BO_THI_SINH pb2 ON pb2.maPhanBo = bt2.maPhanBo
                JOIN HO_SO_DU_THI hs2 ON hs2.maHoSo = pb2.maHoSo
                WHERE bt2.maTuiBaiThi = t.maTuiBaiThi AND hs2.maKyThi = ?))
                ORDER BY pc.maPhanCong DESC", [$kyPc, $kyPc]);
        }
    } catch (PDOException $e) {
        error_log($e->getMessage());
        $hint = databaseConnectionHint($e);
        if (stripos($e->getMessage(), 'CHAM_THI') !== false) {
            $hint = 'Chưa có bảng của Module 3. Chạy database/module3_schema_seed.sql trong phpMyAdmin.';
        }
        $errors[] = $hint;
    }
} elseif (!$errors) {
    $errors[] = 'Không kết nối được cơ sở dữ liệu.';
}
