<?php
// Giao diện Module 3, dùng header/footer chung của nhóm. Chỉ được nạp từ index.php.
if (!isset($view)) { http_response_code(403); exit; }

$h = static fn($v): string => htmlspecialchars((string)$v, ENT_QUOTES, 'UTF-8');
$hidden = static function (array $fields) use ($h): string {
    $html = '';
    foreach (['csrf' => $_SESSION['csrf']] + $fields as $k => $v) {
        $html .= '<input type="hidden" name="' . $h($k) . '" value="' . $h($v) . '">';
    }
    return $html;
};
$select = static function (string $name, array $rows, string $key, string $label, string $current, string $placeholder, string $extra = '') use ($h): string {
    $html = '<select name="' . $h($name) . '" ' . $extra . '><option value="">' . $h($placeholder) . '</option>';
    foreach ($rows as $r) {
        $html .= '<option value="' . $h($r[$key]) . '"' . ($current === (string)$r[$key] ? ' selected' : '') . '>' . $h($r[$label]) . '</option>';
    }
    return $html . '</select>';
};
$table = static function (array $heads, array $rows) use ($h): void {
    echo '<div class="m3-scroll"><table><thead><tr>';
    foreach ($heads as $head) echo '<th>' . $h($head) . '</th>';
    echo '</tr></thead><tbody>';
    if (!$rows) echo '<tr><td colspan="' . count($heads) . '">Chưa có dữ liệu.</td></tr>';
    foreach ($rows as $row) {
        echo '<tr>';
        foreach ($row as $cell) echo '<td>' . $h($cell) . '</td>';
        echo '</tr>';
    }
    echo '</tbody></table></div>';
};
$titles = array_column($features, 'title', 'href');

require __DIR__ . '/../../includes/header.php';
?>
<style>
.m3-box{background:#fff;border:1px solid var(--border);border-radius:14px;padding:20px;margin-bottom:18px;box-shadow:var(--shadow)}
.m3-box h3{margin-top:0}
.m3-scroll{overflow-x:auto}
.m3-box table{width:100%;border-collapse:collapse;font-size:14px}
.m3-box th,.m3-box td{border-bottom:1px solid var(--border);padding:9px 10px;text-align:left}
.m3-box th{background:#f4f7fb}
.m3-box select,.m3-box input[type=text]{padding:8px;border:1px solid var(--border);border-radius:8px;font:inherit}
.m3-btn{display:inline-block;padding:8px 14px;border:0;border-radius:8px;background:var(--blue);color:#fff;font-weight:600;cursor:pointer;text-decoration:none;margin-top:8px}
.m3-btn.gray{background:#64748b}.m3-btn.red{background:#dc2626}
.m3-row{display:flex;gap:14px;flex-wrap:wrap}
.m3-msg{padding:12px 14px;border-radius:8px;margin-bottom:12px}
.m3-err{background:#fff1f2;color:#9f1239}.m3-ok{background:#ecfdf3;color:#166534}
.m3-nav{display:flex;gap:8px;flex-wrap:wrap;margin-bottom:16px}
.m3-nav a{padding:8px 14px;border-radius:9px;text-decoration:none;font-size:13.5px;font-weight:600;background:#fff;border:1px solid var(--border);color:#334155}
.m3-nav a.active{background:var(--blue);border-color:var(--blue);color:#fff}
</style>
<div class="page-heading"><div>
<h1><?= $h($titles['?tab=' . $view]) ?></h1>
<p><a href="?">← Công tác chấm thi</a></p>
</div></div>
<nav class="m3-nav" aria-label="Chức năng Module 3">
    <a href="?<?= $h(http_build_query(['tab' => 'phach', 'maKyThi' => $maKyThi])) ?>" class="<?= $view === 'phach' ? 'active' : '' ?>">🔐 Phách &amp; Mã bì</a>
    <a href="?<?= $h(http_build_query(['tab' => 'nhansu', 'maKyThi' => $maKyThi])) ?>" class="<?= $view === 'nhansu' ? 'active' : '' ?>">👨‍💼 Nhân sự chấm thi</a>
    <a href="?<?= $h(http_build_query(['tab' => 'phancong', 'maKyThi' => $maKyThi])) ?>" class="<?= $view === 'phancong' ? 'active' : '' ?>">📝 Phân công chấm thi</a>
</nav>
<?php
if ($success !== '') echo '<div class="m3-msg m3-ok">' . $h($success) . '</div>';
foreach ($errors as $err) echo '<div class="m3-msg m3-err">' . $h($err) . '</div>';

if ($view === 'phach') {
    $filters = ['tab' => 'phach', 'maKyThi' => $maKyThi, 'diem_thi' => $diaDiem, 'mon_thi' => $monPhach, 'phong_thi' => $phong];
    echo '<div class="m3-box"><form method="get" class="m3-row"><input type="hidden" name="tab" value="phach">';
    echo $select('maKyThi', $kyThiList, 'maKyThi', 'tenHienThi', $maKyThi, '-- Chọn kỳ thi --', 'onchange="this.form.diem_thi.value=\'\';this.form.mon_thi.value=\'\';this.form.phong_thi.value=\'\';this.form.submit()"');
    echo $select('diem_thi', $diemThiList, 'maDiaDiem', 'tenDiaDiem', $diaDiem, '-- Chọn điểm thi --', 'onchange="this.form.mon_thi.value=\'\';this.form.phong_thi.value=\'\';this.form.submit()"');
    echo $select('mon_thi', $monList, 'maMon', 'tenMon', $monPhach, '-- Chọn môn thi --', 'onchange="this.form.phong_thi.value=\'\';this.form.submit()"');
    echo $select('phong_thi', $phongList, 'maPhong', 'tenPhong', $phong, '-- Chọn phòng thi --', 'onchange="this.form.submit()"');
    echo '</form></div>';

    if ($baiThi) {
        echo '<div class="m3-box"><h3>Tải file CSV (SBD,MaPhach,MaBi)</h3><form method="post" enctype="multipart/form-data">';
        echo $hidden($filters + ['action' => 'check_file']);
        echo '<input type="file" name="file_phach" accept=".csv,.txt" required> <button class="m3-btn">Kiểm tra file</button></form></div>';

        echo '<div class="m3-box"><h3>Danh sách thí sinh &amp; nhập thủ công</h3><form method="post">';
        echo $hidden($filters + ['action' => 'check_manual']);
        echo '<div class="m3-scroll"><table><thead><tr><th>SBD</th><th>Họ tên</th><th>Túi bài</th><th>Trạng thái</th><th>Mã phách</th><th>Mã bì</th></tr></thead><tbody>';
        foreach ($baiThi as $r) {
            $sbd = $r['soBaoDanh'];
            $p = m3Str((array)($_POST['ma_phach'] ?? []), $sbd) ?: (string)$r['maPhach'];
            $b = m3Str((array)($_POST['ma_bi'] ?? []), $sbd) ?: (string)$r['maBi'];
            echo '<tr><td>' . $h($sbd) . '</td><td>' . $h($r['hoTen']) . '</td><td>' . $h($r['maTuiBaiThi']) . '</td><td>' . $h($r['trangThai']) . '</td>';
            echo '<td><input type="text" name="ma_phach[' . $h($sbd) . ']" value="' . $h($p) . '"></td>';
            echo '<td><input type="text" name="ma_bi[' . $h($sbd) . ']" value="' . $h($b) . '"></td></tr>';
        }
        echo '</tbody></table></div><button class="m3-btn">Kiểm tra dữ liệu</button></form></div>';
    }

    if ($preview) {
        echo '<div class="m3-box"><h3>Kết quả đối chiếu</h3>';
        $rows = [];
        $payload = [];
        $ok = true;
        foreach ($preview as $r) {
            $rows[] = [$r['soBaoDanh'], $r['hoTen'], $r['phachMoi'], $r['biMoi'], $r['loi'] ?: 'Hợp lệ'];
            $payload[$r['soBaoDanh']] = ['phach' => $r['phachMoi'], 'bi' => $r['biMoi']];
            if ($r['loi'] !== '') $ok = false;
        }
        $table(['SBD', 'Họ tên', 'Mã phách', 'Mã bì', 'Kết quả'], $rows);
        if ($ok) {
            echo '<form method="post" style="display:inline">';
            echo $hidden($filters + ['action' => 'confirm_save', 'preview_data' => json_encode($payload)]);
            echo '<button class="m3-btn">Xác nhận cập nhật</button></form> ';
        }
        echo '<a class="m3-btn gray" href="?' . $h(http_build_query($filters)) . '">Hủy</a></div>';
    }
} elseif ($view === 'nhansu') {
    echo '<div class="m3-box"><form method="get" class="m3-row"><input type="hidden" name="tab" value="nhansu">';
    echo '<label>Kỳ thi<br>' . $select('maKyThi', $kyThiList, 'maKyThi', 'tenHienThi', $maKyThi, '-- Chọn kỳ thi --', 'onchange="this.form.submit()"') . '</label>';
    echo '</form></div>';
    echo '<div class="m3-box"><h3>Thêm cán bộ (CSV: MaCBCT,HoTen,DonVi,MaMon,VaiTro,TrinhDo)</h3>';
    echo '<form method="post" enctype="multipart/form-data">' . $hidden(['tab' => 'nhansu', 'maKyThi' => $maKyThi, 'action' => 'upload_staff']);
    echo '<input type="file" name="file_cbct" accept=".csv,.txt" required> <button class="m3-btn">Tải &amp; kiểm tra</button></form>';
    if ($staged) {
        echo '<h4>Xác nhận danh sách mới (' . count($staged) . ' người)</h4>';
        $table(['Mã CBCT', 'Họ tên', 'Đơn vị', 'Môn', 'Vai trò', 'Trình độ'], array_map('array_values', $staged));
        echo '<form method="post" style="display:inline">' . $hidden(['tab' => 'nhansu', 'maKyThi' => $maKyThi, 'action' => 'save_staff', 'staff_json' => json_encode($staged)]);
        echo '<button class="m3-btn">Lưu</button></form> <a class="m3-btn gray" href="?' . $h(http_build_query(['tab' => 'nhansu', 'maKyThi' => $maKyThi])) . '">Hủy</a>';
    }
    echo '</div>';

    foreach ($staffList as $s) {
        if ($s['maCBCT'] === $editId) {
            echo '<div class="m3-box"><h3>Cập nhật cán bộ ' . $h($s['maCBCT']) . '</h3><form method="post" class="m3-row">';
            echo $hidden(['tab' => 'nhansu', 'maKyThi' => $maKyThi, 'action' => 'update_staff', 'maCBCT' => $s['maCBCT']]);
            foreach (['hoTen' => 'Họ tên', 'donVi' => 'Đơn vị', 'vaiTro' => 'Vai trò', 'trinhDo' => 'Trình độ'] as $k => $label) {
                echo '<label>' . $h($label) . '<br><input type="text" name="' . $k . '" value="' . $h($s[$k]) . '"></label>';
            }
            echo '<label>Môn chấm<br>' . $select('maMon', $monList, 'maMon', 'tenMon', $s['maMon'], '-- Chọn môn --', 'required') . '</label>';
            echo '<div><button class="m3-btn">Xác nhận</button> <a class="m3-btn gray" href="?' . $h(http_build_query(['tab' => 'nhansu', 'maKyThi' => $maKyThi])) . '">Hủy</a></div></form></div>';
        }
        if ($s['maCBCT'] === $detailId) {
            echo '<div class="m3-box"><h3>Chi tiết cán bộ</h3>';
            $table(['Mã CBCT', 'Họ tên', 'Đơn vị', 'Môn', 'Vai trò', 'Trình độ', 'Trạng thái kỳ thi'],
                [[$s['maCBCT'], $s['hoTen'], $s['donVi'], $s['tenMon'], $s['vaiTro'], $s['trinhDo'], $s['trangThaiKyThi']]]);
            echo '</div>';
        }
    }

    echo '<div class="m3-box"><h3>Danh sách nhân sự theo kỳ thi</h3><form method="get" class="m3-row"><input type="hidden" name="tab" value="nhansu"><input type="hidden" name="maKyThi" value="' . $h($maKyThi) . '">';
    echo $select('mon', $monList, 'maMon', 'tenMon', $filterMon, '-- Tất cả môn --', 'onchange="this.form.submit()"') . '</form>';
    echo '<div class="m3-scroll"><table><thead><tr><th>Mã CBCT</th><th>Họ tên</th><th>Đơn vị</th><th>Môn chấm</th><th>Trạng thái</th><th>Thao tác</th></tr></thead><tbody>';
    if (!$staffList) echo '<tr><td colspan="6">Kỳ thi đang chọn chưa có cán bộ chấm thi. Nhân sự của kỳ khác được ẩn khỏi danh sách.</td></tr>';
    foreach ($staffList as $s) {
        $q = ['tab' => 'nhansu', 'maKyThi' => $maKyThi, 'mon' => $filterMon];
        echo '<tr><td>' . $h($s['maCBCT']) . '</td><td>' . $h($s['hoTen']) . '</td><td>' . $h($s['donVi']) . '</td><td>' . $h($s['tenMon']) . '</td><td>' . $h($s['trangThaiKyThi']) . '</td><td>';
        echo '<a class="m3-btn gray" href="?' . $h(http_build_query($q + ['detail' => $s['maCBCT']])) . '">Xem</a> ';
        echo '<a class="m3-btn" href="?' . $h(http_build_query($q + ['edit' => $s['maCBCT']])) . '">Sửa</a> ';
        echo '<form method="post" style="display:inline" onsubmit="return confirm(\'Gỡ cán bộ khỏi kỳ thi đang chọn?\')">';
        echo $hidden(['tab' => 'nhansu', 'maKyThi' => $maKyThi, 'action' => 'delete_staff', 'maCBCT' => $s['maCBCT']]);
        echo '<button class="m3-btn red">Xóa</button></form></td></tr>';
    }
    echo '</tbody></table></div></div>';
} else {
    echo '<div class="m3-box">';
    echo '<form method="get" class="m3-row" style="margin-bottom:12px"><input type="hidden" name="tab" value="phancong">';
    echo $select('maKyThi', $kyThiList, 'maKyThi', 'tenHienThi', $maKyThi, '-- Chọn kỳ thi --', 'onchange="this.form.submit()"');
    echo $select('mon_pc', $monList, 'maMon', 'tenMon', $monPc, '-- Tất cả môn thi --', 'onchange="this.form.submit()"');
    echo '</form>';
    echo '<form method="post" class="m3-row">' . $hidden(['tab' => 'phancong', 'maKyThi' => $maKyThi, 'action' => 'auto_assign']);
    echo $select('mon_pc', $monList, 'maMon', 'tenMon', $monPc, '-- Chọn môn thi để phân công --', 'required');
    echo '<button class="m3-btn" style="margin-top:0">Tự động phân công CBCT</button></form></div>';

    if ($draft) {
        echo '<div class="m3-box"><h3>Kết quả phân công tạm thời</h3>';
        $table(['Túi bài', 'CBCT 1', 'CBCT 2'], array_map(static fn($d) => [
            $d['maTuiBaiThi'],
            $d['cb1']['maCBCT'] . ' - ' . $d['cb1']['hoTen'],
            $d['cb2']['maCBCT'] . ' - ' . $d['cb2']['hoTen'],
        ], $draft));
        echo '<form method="post" style="display:inline">' . $hidden(['tab' => 'phancong', 'maKyThi' => $maKyThi, 'action' => 'confirm_assign', 'mon_pc' => $monPc, 'draft_hash' => sha1(json_encode($draft))]);
        echo '<button class="m3-btn">Xác nhận phân công</button></form> <a class="m3-btn gray" href="?' . $h(http_build_query(['tab' => 'phancong', 'maKyThi' => $maKyThi, 'mon_pc' => $monPc])) . '">Hủy</a></div>';
    }

    echo '<div class="m3-box"><h3>Túi bài thi</h3>';
    $table(['Môn thi', 'Túi bài', 'Điểm / Phòng thi', 'Số bài', 'Trạng thái phân công'], array_map(static fn($t) => [$t['tenMon'], $t['maTuiBaiThi'], $t['tenPhong'], $t['soBai'], $t['trangThaiPC']], $tuiList));
    echo '</div><div class="m3-box"><h3>Cán bộ chấm thi khả dụng (' . count($cbList) . ')</h3>';
    $table(['Mã CBCT', 'Họ tên', 'Đơn vị', 'Môn thi', 'Trình độ'], array_map(static fn($c) => [$c['maCBCT'], $c['hoTen'], $c['donVi'], $c['tenMon'], $c['trinhDo']], $cbList));
    echo '</div><div class="m3-box"><h3>Phân công đã ghi nhận</h3>';
    $table(['Mã PC', 'Môn thi', 'Túi bài', 'CBCT 1', 'CBCT 2', 'Trạng thái', 'Quyền nhập điểm', 'Thời gian'], array_map(static fn($a) => [
        $a['maPhanCong'], $a['tenMon'], $a['maTuiBaiThi'], $a['maCBCT1'] . ' - ' . $a['ten1'], $a['maCBCT2'] . ' - ' . $a['ten2'],
        $a['trangThai'], $a['quyenNhapDiem'] ? 'Đã cấp' : 'Chưa cấp', $a['thoiGianPhanCong'],
    ], $assigned));
    echo '</div>';
}
require __DIR__ . '/../../includes/footer.php';
