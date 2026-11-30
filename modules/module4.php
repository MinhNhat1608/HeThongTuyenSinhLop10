
<?php
$currentPage = 'module4';
$pageTitle = 'Điểm & Phúc khảo';

require_once __DIR__ . '/../includes/config.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// ==================================================
// 1. DANH SÁCH CHỨC NĂNG MODULE 4
// ==================================================

$features = [
    [
        'title' => 'Phân quyền người dùng',
        'desc' => 'Quản lý vai trò và quyền truy cập.',
        'icon' => '🛡️',
        'href' => 'module4.php?uc=phanquyen'
    ],
    [
        'title' => 'Tra cứu điểm thi & kết quả',
        'desc' => 'Xem điểm thi và kết quả tuyển sinh.',
        'icon' => '🔎',
        'href' => 'module4.php?uc=tracuu'
    ],
    [
        'title' => 'Cập nhật điểm thi',
        'desc' => 'Nhập và cập nhật điểm thi.',
        'icon' => '✍️',
        'href' => 'module4.php?uc=diemthi'
    ],
    [
        'title' => 'Cập nhật điểm phúc khảo',
        'desc' => 'Ghi nhận điểm sau phúc khảo.',
        'icon' => '📑',
        'href' => 'module4.php?uc=phuckhao'
    ]
];

$uc = $_GET['uc'] ?? '';

$titles = [
    'phanquyen' => $features[0]['title'],
    'tracuu' => $features[1]['title'],
    'diemthi' => $features[2]['title'],
    'phuckhao' => $features[3]['title']
];

$roles = [
    'admin' => 'Quản trị viên',
    'thisinh' => 'Thí sinh',
    'hdt' => 'Hội đồng thi',
    'hdpk' => 'Hội đồng phúc khảo'
];

$requiredRole = [
    'phanquyen' => 'admin',
    'tracuu' => 'thisinh',
    'diemthi' => 'hdt',
    'phuckhao' => 'hdpk'
];

$permissions = array_combine(
    array_values($requiredRole),
    array_values($titles)
);

function e4($value) {
    return htmlspecialchars(
        (string)$value,
        ENT_QUOTES,
        'UTF-8'
    );
}

function param4($arr, $key) {
    return is_string($arr[$key] ?? null)
        ? trim($arr[$key]) : '';
}

function url4($params) {
    return 'module4.php?' . http_build_query($params);
}

if (
    $uc !== ''
    && (!is_string($uc) || !isset($titles[$uc]))
) {
    header('Location: module4.php');
    exit;
}

// ==================================================
// 2. KHỞI TẠO DỮ LIỆU MẪU
// ==================================================

$sites = [
    'DT01' => 'THPT Nguyễn Trãi',
    'DT02' => 'THPT Nguyễn Du'
];

$subjects = [
    'TOAN' => 'Toán',
    'VAN' => 'Ngữ văn',
    'ANH' => 'Tiếng Anh'
];

if (!isset($_SESSION['m4_full_v3'])) {

    $d = [

        'users' => [
            'ND01' => [
                'name' => 'Nguyễn Văn An',
                'login' => 'admin',
                'role' => 'admin'
            ],
            'ND02' => [
                'name' => 'Trần Minh Anh',
                'login' => 'thisinh01',
                'role' => 'thisinh'
            ],
            'ND03' => [
                'name' => 'Nguyễn Văn Bình',
                'login' => 'hoidongthi',
                'role' => 'hdt'
            ],
            'ND04' => [
                'name' => 'Lê Thị Hoa',
                'login' => 'phuckhao',
                'role' => 'hdpk'
            ],
            'ND05' => [
                'name' => 'Phạm Văn Nam',
                'login' => 'nam01',
                'role' => 'thisinh'
            ]
        ],

        'students' => [],
        'papers' => [],
        'reviews' => [],
        'preview' => [],
        'logs' => []
    ];

    $names = [
        'Trần Minh Anh',
        'Phạm Văn Nam',
        'Lê Thanh Mai',
        'Võ Minh Khang',
        'Nguyễn Gia Hân',
        'Trần Quốc Bảo',
        'Đỗ Ngọc Linh',
        'Phan Hoàng Long'
    ];

    $n = 0;
    $p = 0;

    foreach ($sites as $site => $school) {

        for ($i = 0; $i < 4; $i++) {

            $sbd = sprintf('TS%03d', ++$n);

            $published = $i < 2;

            $scores = [
                'TOAN' => 8.5 - $i * 0.5,
                'VAN' => 7.5 + $i * 0.25,
                'ANH' => 8 - $i * 0.25
            ];

            $owner = $n === 1
                ? 'ND02'
                : ($n === 2
                    ? 'ND05'
                    : sprintf('TSND%03d', $n));

            $d['students'][$sbd] = [
                'name' => $names[$n - 1],
                'owner' => $owner,
                'dob' => sprintf(
                    '%02d/03/2012',
                    $n + 10
                ),
                'published' => $published,
                'scores' => $scores,
                'priority' => $i === 0 ? 0.5 : 0,
                'school' => $school,
                'nv' => $i === 0 ? 'NV1' : 'NV2',
                'result' => 'Trúng tuyển',
                'enrolled' => $i === 0
                    ? 'Đã xác nhận nhập học' : ''
            ];

            // Tạo bài thi của cả 3 môn

            foreach ($subjects as $mon => $label) {

                $mp = sprintf('MP%03d', ++$p);

                $bag = $site . '-' . $mon
                    . ($published ? '-02' : '-01');

                $d['papers'][$mp] = [
                    'id' => sprintf('BT%03d', $p),
                    'site' => $site,
                    'subject' => $mon,
                    'bag' => $bag,
                    'seal' => 'MB-' . $bag,
                    'sbd' => $sbd,
                    'score' => $published
                        ? $scores[$mon] : null,
                    'locked' => $published,
                    'status' => $published
                        ? 'Đã chốt'
                        : 'Chưa cập nhật'
                ];

                // Dữ liệu bài thi phúc khảo

                if ($published) {

                    $d['reviews'][$mp] = [
                        'old' => $scores[$mon],
                        'new' => null,
                        'note' => '',
                        'status' => 'Chờ cập nhật'
                    ];
                }
            }
        }
    }

    $_SESSION['m4_full_v3'] = $d;
}

$d = &$_SESSION['m4_full_v3'];

// ==================================================
// 3. HÀM HỖ TRỢ
// ==================================================

if (!isset($_SESSION['m4_full_token'])) {

    $_SESSION['m4_full_token'] =
        bin2hex(random_bytes(32));
}

$token = $_SESSION['m4_full_token'];

function token4() {

    global $token;

    echo '<input type="hidden" name="token" value="'
        . e4($token) . '">';
}

function log4($action, $detail) {

    global $d, $actor;

    $d['logs'][] = [
        'uc' => $_GET['uc'],
        'actor' => $actor,
        'action' => $action,
        'detail' => $detail,
        'time' => date('d/m/Y H:i:s')
    ];
}

function done4($message, $params) {

    $_SESSION['m4_full_flash'] = $message;

    header('Location: ' . url4($params));

    exit;
}

$msg = $_SESSION['m4_full_flash'] ?? '';

unset($_SESSION['m4_full_flash']);

$error = '';

// ==================================================
// 4. KIỂM TRA QUYỀN NGƯỜI DÙNG
// ==================================================

// Chế độ thử nghiệm trên localhost.
// Khi tích hợp đăng nhập thật, chuyển thành false.

$testMode = true;

$local = $testMode && in_array(
    $_SERVER['REMOTE_ADDR'] ?? '',
    ['127.0.0.1', '::1'],
    true
);

$userId = param4(
    $_SESSION['user'] ?? [],
    'maNguoiDung'
);

$userRole = param4(
    $_SESSION['user'] ?? [],
    'vaiTro'
);

$allowed = $local || (
    $userId !== ''
    && isset($requiredRole[$uc])
    && $userRole === $requiredRole[$uc]
);

$actor = $local
    ? ([
        'phanquyen' => 'ND01',
        'tracuu' => 'ND02',
        'diemthi' => 'ND03',
        'phuckhao' => 'ND04'
    ][$uc] ?? 'ND01')
    : $userId;

if (!$local && !isset($d['users'][$userId])) {

    $allowed = false;
}

if (
    !$local
    && $allowed
    && $d['users'][$userId]['role'] !== $userRole
) {

    $allowed = false;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    if (
        !$allowed
        || !hash_equals(
            $token,
            param4($_POST, 'token')
        )
    ) {

        http_response_code(403);

        exit(
            'Không có quyền hoặc phiên thao tác không hợp lệ.'
        );
    }
}

// Trang chủ Module 4

if ($uc === '') {

    require __DIR__ . '/module_template.php';

    exit;
}

$pageTitle = $titles[$uc];

// ==================================================
// USE CASE 1: PHÂN QUYỀN NGƯỜI DÙNG
// ==================================================

$target = param4($_GET, 'mand');

$role = param4($_GET, 'vaitro');

if (
    $allowed
    && $uc === 'phanquyen'
    && isset($_POST['saveRole'])
) {

    $target = param4($_POST, 'mand');

    $role = param4($_POST, 'vaitro');

    if (
        !isset(
            $d['users'][$target],
            $roles[$role]
        )
    ) {

        $error = 'Vui lòng chọn người dùng và vai trò hợp lệ.';

    } elseif ($target === $actor) {

        $error = 'Không thể tự thay đổi quyền quản trị của mình.';

    } else {

        $old = $d['users'][$target]['role'];

        $d['users'][$target]['role'] = $role;

        log4(
            'Phân quyền',
            $target . ': '
            . $roles[$old] . ' → '
            . $roles[$role]
        );

        done4(
            'Phân quyền người dùng thành công.',
            ['uc' => $uc]
        );
    }
}

// ==================================================
// USE CASE 2: TRA CỨU ĐIỂM THI VÀ KẾT QUẢ
// ==================================================

$sbd = '';

$result = null;

$hasPdf = false;

if ($allowed && $uc === 'tracuu') {

    // Lấy thông tin số báo danh của thí sinh.
    // Chỉ cho phép tìm SBD khác trong chế độ thử nghiệm.

    if ($local) {

        $sbd = strtoupper(
            param4($_GET, 'sbd')
        );

        if ($sbd === '') {

            foreach ($d['students'] as $id => $st) {

                if ($st['owner'] === $actor) {

                    $sbd = $id;

                    break;
                }
            }
        }

    } else {

        // Khi đăng nhập thật, chỉ lấy kết quả
        // của thí sinh đang đăng nhập.

        foreach ($d['students'] as $id => $st) {

            if ($st['owner'] === $userId) {

                $sbd = $id;

                break;
            }
        }
    }

    // Lấy thông tin thí sinh

    $st = $d['students'][$sbd] ?? null;

    // Kiểm tra trạng thái công bố

    if (!$st) {

        $error = 'Không tìm thấy thông tin thí sinh.';

    } elseif (!$st['published']) {

        $error = 'Điểm thi và kết quả tuyển sinh chưa được công bố.';

    } else {

        // Lấy bảng điểm và kết quả tuyển sinh

        $result = $st;

        // Tính tổng điểm xét tuyển

        $result['total'] =
            array_sum($st['scores'])
            + $st['priority'];
    }

    // ==================================================
    // TẢI PHIẾU BÁO ĐIỂM PDF
    // ==================================================

    $autoload = __DIR__ . '/../vendor/autoload.php';

    if (is_file($autoload)) {

        require_once $autoload;

        $hasPdf = class_exists('Dompdf\\Dompdf');
    }

    if (
        isset($_GET['pdf'])
        && $result
        && $hasPdf
    ) {

        try {

            $html = '
            <meta charset="UTF-8">
            <style>
                body {
                    font-family: DejaVu Sans;
                    font-size: 12px;
                }

                h2 {
                    text-align: center;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                }

                td, th {
                    border: 1px solid #aaa;
                    padding: 8px;
                    text-align: left;
                }
            </style>';

            $html .= '
            <h2>
                PHIẾU BÁO ĐIỂM THI TUYỂN SINH LỚP 10
            </h2>

            <p>Năm học 2027 - 2028</p>

            <table>';

            $rows = [
                'Số báo danh' => $sbd,
                'Họ tên' => $result['name'],
                'Ngày sinh' => $result['dob']
            ];

            foreach ($subjects as $id => $label) {

                $rows[$label] =
                    $result['scores'][$id];
            }

            $rows += [
                'Điểm ưu tiên' => $result['priority'],
                'Tổng điểm xét tuyển' => $result['total'],
                'Kết quả' => $result['result'],
                'Trường trúng tuyển' => $result['school'],
                'Nguyện vọng trúng tuyển' => $result['nv']
            ];

            // Chỉ hiển thị trạng thái nhập học
            // nếu trường THPT đã cập nhật.

            if ($result['enrolled'] !== '') {

                $rows['Trạng thái nhập học'] =
                    $result['enrolled'];
            }

            foreach ($rows as $label => $value) {

                $html .= '<tr><th>'
                    . e4($label)
                    . '</th><td>'
                    . e4($value)
                    . '</td></tr>';
            }

            $html .= '</table>';

            $pdf = new \Dompdf\Dompdf();

            $pdf->loadHtml($html, 'UTF-8');

            $pdf->setPaper('A4', 'portrait');

            $pdf->render();

            $pdf->stream(
                'PhieuBaoDiem-' . $sbd . '.pdf',
                ['Attachment' => true]
            );

            exit;

        } catch (\Throwable $ex) {

            $error = 'Không thể tải phiếu báo điểm. Vui lòng thử lại.';
        }

    } elseif (
        isset($_GET['pdf'])
        && $result
        && !$hasPdf
    ) {

        $error = 'Chưa cài Dompdf. Vui lòng sử dụng chức năng in/lưu PDF.';
    }
}

// ==================================================
// USE CASE 3 VÀ 4:
// CẬP NHẬT ĐIỂM THI - CẬP NHẬT ĐIỂM PHÚC KHẢO
// ==================================================

$pk = $uc === 'phuckhao';

$site = param4($_GET, 'diemthi');

$mon = param4($_GET, 'mon');

$bag = param4($_GET, 'tui');

$siteList = [];

$monList = [];

$bagList = [];

$list = [];

$preview = [];

$params = [
    'uc' => $uc,
    'diemthi' => $site,
    'mon' => $mon,
    'tui' => $bag
];

$key = implode('|', [
    $actor,
    $uc,
    $site,
    $mon,
    $bag
]);

$columns = $pk
    ? [
        'maBaiThi',
        'maPhach',
        'diemPhucKhao',
        'bienBanGiaiTrinh'
    ]
    : [
        'maPhach',
        'diem'
    ];

// ==================================================
// KIỂM TRA ĐIỂM HỢP LỆ
// ==================================================

function validScore4($score) {

    return preg_match(
        '/^\d{1,2}(\.\d{1,2})?$/D',
        $score
    ) && (float)$score <= 10;
}

// ==================================================
// KIỂM TRA DỮ LIỆU FILE ĐIỂM
// ==================================================

function validate4($raw, $list, $pk) {

    global $d;

    $counts = array_count_values(
        array_column($raw, 'mp')
    );

    $ids = array_count_values(
        array_column($raw, 'id')
    );

    foreach ($raw as &$r) {

        $b = $list[$r['mp']] ?? null;

        $err = [];

        // Kiểm tra mã phách tồn tại

        if (!$b) {

            $err[] =
                'Mã phách không tồn tại trong túi bài';
        }

        // Kiểm tra mã phách bị trùng

        if ($counts[$r['mp']] > 1) {

            $err[] = 'Mã phách bị trùng';
        }

        // Kiểm tra điểm từ 0 đến 10

        if (!validScore4($r['score'])) {

            $err[] = 'Điểm không hợp lệ (0-10)';
        }

        // Kiểm tra điểm phúc khảo

        if ($pk) {

            if (
                $b
                && $b['id'] !== $r['id']
            ) {

                $err[] = 'Mã bài thi không khớp';
            }

            if ($ids[$r['id']] > 1) {

                $err[] = 'Mã bài thi bị trùng';
            }

            if (
                $b
                && $d['reviews'][$r['mp']]['status']
                === 'Đã cập nhật'
            ) {

                $err[] = 'Đã cập nhật phúc khảo';
            }

            if (
                $b
                && validScore4($r['score'])
                && (float)$r['score']
                !== (float)$d['reviews'][$r['mp']]['old']
                && $r['note'] === ''
            ) {

                $err[] = 'Thiếu biên bản giải trình';
            }

        } elseif ($b && $b['locked']) {

            $err[] = 'Điểm thi đã chốt';
        }

        $r['error'] = implode('; ', $err);
    }

    unset($r);

    // Kiểm tra file có thiếu bài thi hay không

    foreach ($list as $mp => $b) {

        if (!isset($counts[$mp])) {

            $raw[] = [
                'id' => $b['id'],
                'mp' => $mp,
                'score' => '',
                'note' => '',
                'error' => 'Thiếu điểm của mã phách này'
            ];
        }
    }

    return $raw;
}

// ==================================================
// LẤY DANH SÁCH ĐIỂM THI, MÔN THI VÀ TÚI BÀI
// ==================================================

if (
    $allowed
    && ($uc === 'diemthi' || $pk)
) {

    foreach ($d['papers'] as $mp => $b) {

        // Chỉ lấy bài thi có phúc khảo

        if (
            $pk
            && !isset($d['reviews'][$mp])
        ) {

            continue;
        }

        // Danh sách điểm thi

        $siteList[$b['site']] =
            $sites[$b['site']];

        if ($b['site'] !== $site) {

            continue;
        }

        // Danh sách môn thi

        $monList[$b['subject']] =
            $subjects[$b['subject']];

        if ($b['subject'] !== $mon) {

            continue;
        }

        // Danh sách túi bài

        $bagList[$b['bag']] = $b['bag'];

        // Danh sách bài thi trong túi

        if ($b['bag'] === $bag) {

            $list[$mp] = $b;
        }
    }

    $preview = $d['preview'][$key] ?? [];

    // ==================================================
    // TẢI FILE ĐIỂM MẪU
    // ==================================================

    if (isset($_GET['taimau']) && $list) {

        header(
            'Content-Type: text/csv; charset=UTF-8'
        );

        header(
            'Content-Disposition: attachment; filename="'
            . ($pk ? 'phuckhao' : 'diemthi')
            . '.csv"'
        );

        $f = fopen('php://output', 'w');

        fwrite($f, "\xEF\xBB\xBF");

        fputcsv(
            $f, $columns, ',', '"', ''
        );

        foreach ($list as $mp => $b) {

            $r = $d['reviews'][$mp] ?? null;

            if ($pk) {

                fputcsv(
                    $f,
                    [
                        $b['id'],
                        $mp,
                        $r['old'],
                        ''
                    ],
                    ',', '"', ''
                );

            } else {

                fputcsv(
                    $f,
                    [
                        $mp,
                        $b['score'] ?? 8
                    ],
                    ',', '"', ''
                );
            }
        }

        fclose($f);

        exit;
    }

    // ==================================================
    // UPLOAD FILE ĐIỂM
    // ==================================================

    if (isset($_POST['upload'])) {

        unset($d['preview'][$key]);

        $preview = [];

        $f = $_FILES['fileDiem'] ?? [];

        if (!$list) {

            $error = 'Vui lòng chọn đầy đủ điểm thi, môn thi và túi bài.';

        } elseif (
            ($f['error'] ?? 1) !== UPLOAD_ERR_OK
            || $f['size'] > 2000000
            || strtolower(
                pathinfo(
                    $f['name'],
                    PATHINFO_EXTENSION
                )
            ) !== 'csv'
        ) {

            $error = $pk
                ? 'Không thể đọc file điểm phúc khảo, vui lòng kiểm tra lại.'
                : 'Không thể đọc file điểm. Chọn CSV đúng mẫu, tối đa 2 MB.';

        } elseif (
            !($h = fopen($f['tmp_name'], 'r'))
        ) {

            $error = 'Không thể đọc file điểm.';

        } else {

            $head = fgetcsv(
                $h, 0, ',', '"', ''
            );

            if ($head) {

                $head[0] = preg_replace(
                    '/^\xEF\xBB\xBF/',
                    '',
                    $head[0]
                );
            }

            $raw = [];

            if ($head !== $columns) {

                $error = 'File không đúng định dạng mẫu.';

            } else {

                while (
                    ($r = fgetcsv(
                        $h, 0, ',', '"', ''
                    )) !== false
                ) {

                    if ($r === [null]) {

                        continue;
                    }

                    if (
                        count($r) !== count($columns)
                    ) {

                        $error = 'File có dòng sai số lượng cột.';

                        break;
                    }

                    $r = array_map('trim', $r);

                    if ($pk) {

                        $raw[] = [
                            'id' => $r[0],
                            'mp' => $r[1],
                            'score' => $r[2],
                            'note' => $r[3]
                        ];

                    } else {

                        $raw[] = [
                            'id' => '',
                            'mp' => $r[0],
                            'score' => $r[1],
                            'note' => ''
                        ];
                    }

                    if (count($raw) > 10000) {

                        $error = 'File có quá nhiều dòng.';

                        break;
                    }
                }
            }

            fclose($h);

            if (!$error && !$raw) {

                $error = 'File không có dữ liệu.';
            }

            if (!$error) {

                // Kiểm tra dữ liệu và hiển thị xem trước

                $preview = validate4(
                    $raw,
                    $list,
                    $pk
                );

                $d['preview'][$key] = $preview;
            }
        }
    }

    // ==================================================
    // HỦY CẬP NHẬT
    // ==================================================

    if (isset($_POST['cancel'])) {

        unset($d['preview'][$key]);

        done4(
            'Đã hủy cập nhật.',
            $params
        );
    }

    // ==================================================
    // XÁC NHẬN CẬP NHẬT
    // ==================================================

    if (isset($_POST['save'])) {

        if (!$preview) {

            $error = 'Vui lòng upload file điểm trước.';

        } else {

            $preview = validate4(
                $preview,
                $list,
                $pk
            );

            foreach ($preview as $r) {

                if ($r['error'] !== '') {

                    $error = 'Dữ liệu còn lỗi. Không cập nhật bất kỳ điểm nào.';

                    break;
                }
            }

            if (!$error) {

                foreach ($preview as $r) {

                    $mp = $r['mp'];

                    $score = (float)$r['score'];

                    if ($pk) {

                        // Cập nhật điểm phúc khảo

                        $d['reviews'][$mp]['new']
                            = $score;

                        $d['reviews'][$mp]['note']
                            = $r['note'];

                        $d['reviews'][$mp]['status']
                            = 'Đã cập nhật';

                        $d['reviews'][$mp]['by']
                            = $actor;

                        $d['reviews'][$mp]['time']
                            = date('d/m/Y H:i:s');

                    } else {

                        // Cập nhật điểm thi

                        $d['papers'][$mp]['score']
                            = $score;

                        $d['papers'][$mp]['status']
                            = 'Đã cập nhật điểm';

                        $d['papers'][$mp]['by']
                            = $actor;

                        $d['papers'][$mp]['time']
                            = date('d/m/Y H:i:s');
                    }

                    // Ghi nhận nhật ký cập nhật

                    log4(
                        $pk
                            ? 'Cập nhật phúc khảo'
                            : 'Cập nhật điểm thi',

                        $mp . ' - Điểm: ' . $score
                    );
                }

                unset($d['preview'][$key]);

                done4(
                    $pk
                        ? 'Cập nhật điểm phúc khảo thành công.'
                        : 'Cập nhật điểm thi thành công.',
                    $params
                );
            }
        }
    }
}

// ==================================================
// GIAO DIỆN CHUNG MODULE 4
// ==================================================

require __DIR__ . '/../includes/header.php';

?>

<style>

.m4-box {
    background: #ffffff;
    border: 1px solid #dce3ed;
    border-radius: 12px;
    padding: 22px;
    margin: 16px 0;
    overflow-x: auto;
}

.m4-box h2,
.m4-box h3 {
    margin: 0 0 14px;
    color: #17365d;
}

.m4-box h3 {
    margin-top: 20px;
}

.m4-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 14px;
    margin: 14px 0;
}

.m4-table th,
.m4-table td {
    border: 1px solid #dce3ed;
    padding: 11px;
    text-align: left;
    white-space: nowrap;
}

.m4-table th {
    background: #eff6ff;
    color: #17365d;
}

.m4-table tr:hover {
    background: #f8fafc;
}

.m4-btn {
    display: inline-block;
    background: #2563eb;
    color: white;
    border: 0;
    border-radius: 7px;
    padding: 10px 15px;
    text-decoration: none;
    cursor: pointer;
    font-size: 14px;
}

.m4-btn:hover {
    color: white;
    background: #1d4ed8;
}

.m4-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
}

.m4-green {
    background: #15803d;
}

.m4-gray {
    background: #64748b;
}

.m4-input {
    padding: 10px;
    border: 1px solid #cbd5e1;
    border-radius: 7px;
    background: white;
    min-width: 170px;
}

.m4-filter {
    display: flex;
    flex-wrap: wrap;
    gap: 14px;
    align-items: end;
}

.m4-field {
    display: flex;
    flex-direction: column;
    gap: 6px;
}

.m4-actions {
    display: flex;
    gap: 10px;
    align-items: center;
    flex-wrap: wrap;
    margin-top: 15px;
}

.m4-success,
.m4-error,
.m4-info {
    padding: 13px;
    border-radius: 7px;
    margin: 12px 0;
}

.m4-success {
    background: #dcfce7;
    color: #166534;
}

.m4-error,
.m4-invalid {
    background: #fee2e2;
    color: #991b1b;
}

.m4-info {
    background: #f1f5f9;
    color: #334155;
}

.m4-status {
    color: #0369a1;
    font-weight: 600;
}

@media print {

    body * {
        visibility: hidden;
    }

    #phieuBaoDiem,
    #phieuBaoDiem * {
        visibility: visible;
    }

    #phieuBaoDiem {
        position: absolute;
        left: 0;
        top: 0;
        width: 100%;
        border: 0;
    }

    .m4-no-print {
        display: none !important;
    }
}

</style>

<div class="page-heading">

    <div>

        <h1><?= e4($pageTitle) ?></h1>

        <p>
            Quản lý điểm thi và kết quả tuyển sinh lớp 10.
        </p>

    </div>

    <a class="m4-btn m4-gray"
       href="module4.php">

        ← Quay lại Module 4

    </a>

</div>

<?php if ($msg): ?>

    <div class="m4-success">

        <?= e4($msg) ?>

    </div>

<?php endif; ?>

<?php if ($error): ?>

    <div class="m4-error">

        <?= e4($error) ?>

    </div>

<?php endif; ?>

<?php if (!$allowed): ?>

    <div class="m4-error">

        Bạn chưa đăng nhập hoặc không có quyền truy cập.

    </div>

<?php elseif ($uc === 'phanquyen'): ?>

<!-- ==================================================
     GIAO DIỆN USE CASE 1: PHÂN QUYỀN
=================================================== -->

<div class="m4-box">

    <h2>Danh sách người dùng</h2>

    <table class="m4-table">

        <tr>

            <th>Mã người dùng</th>
            <th>Họ tên</th>
            <th>Tên đăng nhập</th>
            <th>Vai trò</th>
            <th>Quyền hiện tại</th>
            <th>Thao tác</th>

        </tr>

        <?php foreach ($d['users'] as $id => $u): ?>

        <tr>

            <td><?= e4($id) ?></td>

            <td><?= e4($u['name']) ?></td>

            <td><?= e4($u['login']) ?></td>

            <td>

                <?= e4($roles[$u['role']]) ?>

            </td>

            <td>

                <?= e4($permissions[$u['role']]) ?>

            </td>

            <td>

                <a class="m4-btn"
                   href="<?= e4(url4([
                       'uc' => $uc,
                       'mand' => $id
                   ])) ?>">

                    Phân quyền

                </a>

            </td>

        </tr>

        <?php endforeach; ?>

    </table>

</div>

<?php if (isset($d['users'][$target])): ?>

<div class="m4-box">

    <h2>Thông tin phân quyền</h2>

    <p>

        Người dùng:

        <b><?= e4($d['users'][$target]['name']) ?></b>

    </p>

    <p>

        Vai trò hiện tại:

        <?= e4($roles[
            $d['users'][$target]['role']
        ]) ?>

    </p>

    <form method="get" class="m4-actions">

        <input type="hidden"
               name="uc"
               value="phanquyen">

        <input type="hidden"
               name="mand"
               value="<?= e4($target) ?>">

        <label>Vai trò mới:</label>

        <select name="vaitro"
                class="m4-input"
                onchange="this.form.submit()">

            <option value="">

                -- Chọn vai trò --

            </option>

            <?php foreach ($roles as $id => $label): ?>

                <option value="<?= e4($id) ?>"
                    <?= $role === $id
                        ? 'selected' : '' ?>>

                    <?= e4($label) ?>

                </option>

            <?php endforeach; ?>

        </select>

    </form>

    <h3>Quyền tương ứng với vai trò</h3>

    <?php if (isset($permissions[$role])): ?>

        <p>

            <input type="checkbox"
                   checked
                   disabled>

            <?= e4($permissions[$role]) ?>

        </p>

    <?php else: ?>

        <p>Vui lòng chọn vai trò.</p>

    <?php endif; ?>

    <form method="post" class="m4-actions">

        <?php token4(); ?>

        <input type="hidden"
               name="mand"
               value="<?= e4($target) ?>">

        <input type="hidden"
               name="vaitro"
               value="<?= e4($role) ?>">

        <button class="m4-btn m4-green"
                name="saveRole"
                <?= isset($roles[$role])
                    ? '' : 'disabled' ?>
                onclick="return confirm(
                    'Xác nhận lưu phân quyền?'
                )">

            Lưu phân quyền

        </button>

        <a class="m4-btn m4-gray"
           href="?uc=phanquyen">

            Hủy

        </a>

    </form>

</div>

<?php endif; ?>

<?php elseif ($uc === 'tracuu'): ?>

<!-- ==================================================
     GIAO DIỆN USE CASE 2:
     TRA CỨU ĐIỂM THI VÀ KẾT QUẢ
=================================================== -->

<?php if ($local): ?>

<details class="m4-box m4-no-print">

    <summary>

        <b>Kiểm thử số báo danh mẫu (không bắt buộc)</b>

    </summary>

    <br>

    <form method="get" class="m4-filter">

        <input type="hidden"
               name="uc"
               value="tracuu">

        <label class="m4-field">

            Số báo danh

            <input class="m4-input"
                   name="sbd"
                   placeholder="Ví dụ: TS001"
                   value="<?= e4($sbd) ?>"
                   required>

        </label>

        <button class="m4-btn">

            Tìm kiếm

        </button>

    </form>

    <div class="m4-info">

        <b>Số báo danh mẫu để kiểm thử:</b>

        <p>
            Đã công bố:
            TS001, TS002, TS005, TS006.
        </p>

        <p>
            Chưa công bố:
            TS003, TS004, TS007, TS008.
        </p>

        <p>

            Chọn số báo danh:

            <?php foreach (
                $d['students'] as $id => $st
            ): ?>

                <a href="<?= e4(url4([
                    'uc' => 'tracuu',
                    'sbd' => $id
                ])) ?>"
                style="
                    margin-right: 12px;
                    text-decoration: underline;
                ">

                    <?= e4($id) ?>

                </a>

            <?php endforeach; ?>

        </p>

    </div>

</details>

<?php endif; ?>

<?php if ($result): ?>

<div class="m4-box" id="phieuBaoDiem">

    <h2 style="text-align:center">

        PHIẾU BÁO ĐIỂM THI TUYỂN SINH LỚP 10

    </h2>

    <p style="text-align:center">

        Năm học 2027 - 2028

    </p>

    <p class="m4-status">

        Điểm thi và kết quả tuyển sinh đã được công bố.

    </p>

    <!-- THÔNG TIN THÍ SINH -->

    <h3>I. Thông tin thí sinh</h3>

    <table class="m4-table">

        <tr>

            <th>Số báo danh</th>

            <td><?= e4($sbd) ?></td>

        </tr>

        <tr>

            <th>Họ và tên</th>

            <td><?= e4($result['name']) ?></td>

        </tr>

        <tr>

            <th>Ngày sinh</th>

            <td><?= e4($result['dob']) ?></td>

        </tr>

    </table>

    <!-- HIỂN THỊ BẢNG ĐIỂM CHI TIẾT -->

    <h3>II. Bảng điểm chi tiết</h3>

    <table class="m4-table">

        <tr>

            <th>Môn thi</th>

            <th>Điểm thi</th>

        </tr>

        <?php foreach (
            $subjects as $id => $label
        ): ?>

        <tr>

            <td><?= e4($label) ?></td>

            <td>

                <?= e4($result['scores'][$id]) ?>

            </td>

        </tr>

        <?php endforeach; ?>

        <tr>

            <th>Điểm ưu tiên</th>

            <td><?= e4($result['priority']) ?></td>

        </tr>

        <tr>

            <th>Tổng điểm xét tuyển</th>

            <td style="
                color: #2563eb;
                font-size: 24px;
                font-weight: bold;
            ">

                <?= e4($result['total']) ?>

            </td>

        </tr>

    </table>

    <!-- HIỂN THỊ KẾT QUẢ TRÚNG TUYỂN -->

    <h3>III. Kết quả tuyển sinh</h3>

    <table class="m4-table">

        <tr>

            <th>Kết quả xét tuyển</th>

            <td class="m4-status">

                <?= e4($result['result']) ?>

            </td>

        </tr>

        <tr>

            <th>Trường trúng tuyển</th>

            <td><?= e4($result['school']) ?></td>

        </tr>

        <tr>

            <th>Nguyện vọng trúng tuyển</th>

            <td><?= e4($result['nv']) ?></td>

        </tr>

        <!-- Chỉ hiển thị khi có trạng thái nhập học -->

        <?php if ($result['enrolled'] !== ''): ?>

        <tr>

            <th>Trạng thái nhập học</th>

            <td>

                <?= e4($result['enrolled']) ?>

            </td>

        </tr>

        <?php endif; ?>

    </table>

    <!-- TẢI PHIẾU BÁO ĐIỂM -->

    <?php if ($hasPdf): ?>

        <a class="m4-btn m4-no-print"
           href="<?= e4(url4([
               'uc' => 'tracuu',
               'sbd' => $sbd,
               'pdf' => 1
           ])) ?>">

            📥 Tải phiếu báo điểm (PDF)

        </a>

    <?php else: ?>

        <button class="m4-btn m4-no-print"
                onclick="window.print()">

            In / Lưu phiếu báo điểm PDF

        </button>

    <?php endif; ?>

</div>

<?php endif; ?>

<?php else: ?>

<!-- ==================================================
     GIAO DIỆN USE CASE 3 VÀ USE CASE 4:
     CẬP NHẬT ĐIỂM THI VÀ PHÚC KHẢO
=================================================== -->

<div class="m4-box">

    <h2>

        <?= $pk
            ? 'Danh sách bài thi phúc khảo'
            : 'Danh sách bài thi' ?>

    </h2>

    <form method="get" class="m4-filter">

        <input type="hidden"
               name="uc"
               value="<?= e4($uc) ?>">

        <!-- BƯỚC 1: CHỌN ĐIỂM THI -->

        <label class="m4-field">

            Điểm thi

            <select class="m4-input"
                    name="diemthi"
                    onchange="
                        this.form.mon.value='';
                        this.form.tui.value='';
                        this.form.submit();
                    ">

                <option value="">

                    -- Chọn điểm thi --

                </option>

                <?php foreach (
                    $siteList as $id => $label
                ): ?>

                    <option value="<?= e4($id) ?>"
                        <?= $site === $id
                            ? 'selected' : '' ?>>

                        <?= e4($label) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </label>

        <!-- BƯỚC 2: CHỌN MÔN THI -->

        <label class="m4-field">

            Môn thi

            <select class="m4-input"
                    name="mon"
                    onchange="
                        this.form.tui.value='';
                        this.form.submit();
                    ">

                <option value="">

                    -- Chọn môn thi --

                </option>

                <?php foreach (
                    $monList as $id => $label
                ): ?>

                    <option value="<?= e4($id) ?>"
                        <?= $mon === $id
                            ? 'selected' : '' ?>>

                        <?= e4($label) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </label>

        <!-- BƯỚC 3: CHỌN MÃ TÚI BÀI -->

        <label class="m4-field">

            Mã túi bài / Phòng thi

            <select class="m4-input"
                    name="tui"
                    onchange="this.form.submit()">

                <option value="">

                    -- Chọn túi bài --

                </option>

                <?php foreach (
                    $bagList as $id => $label
                ): ?>

                    <option value="<?= e4($id) ?>"
                        <?= $bag === $id
                            ? 'selected' : '' ?>>

                        <?= e4($label) ?>

                    </option>

                <?php endforeach; ?>

            </select>

        </label>

        <button class="m4-btn">

            Hiển thị danh sách

        </button>

    </form>

    <?php if (!$list): ?>

        <div class="m4-info">

            Vui lòng chọn điểm thi, môn thi và mã túi bài.

        </div>

    <?php else: ?>

    <!-- BƯỚC 4: HIỂN THỊ DANH SÁCH ĐỐI CHIẾU -->

    <table class="m4-table">

        <tr>

            <th>STT</th>

            <th>Môn thi</th>

            <th>Điểm thi</th>

            <th>Mã túi bài</th>

            <?php if ($pk): ?>

                <th>Mã bài thi</th>

            <?php endif; ?>

            <th>Mã phách</th>

            <?php if ($pk): ?>

                <th>Điểm ban đầu</th>

                <th>Điểm phúc khảo</th>

            <?php else: ?>

                <th>Mã bì</th>

                <th>Điểm</th>

            <?php endif; ?>

            <th>Trạng thái</th>

        </tr>

        <?php $i = 0; ?>

        <?php foreach (
            $list as $mp => $b
        ): ?>

        <?php

        $r = $d['reviews'][$mp] ?? null;

        ?>

        <tr>

            <td><?= ++$i ?></td>

            <td>

                <?= e4($subjects[$b['subject']]) ?>

            </td>

            <td>

                <?= e4($sites[$b['site']]) ?>

            </td>

            <td><?= e4($b['bag']) ?></td>

            <?php if ($pk): ?>

                <td><?= e4($b['id']) ?></td>

            <?php endif; ?>

            <td><?= e4($mp) ?></td>

            <?php if ($pk): ?>

                <td>

                    <?= e4($r['old']) ?>

                </td>

                <td>

                    <?= e4($r['new'] ?? '--') ?>

                </td>

            <?php else: ?>

                <td>

                    <?= e4($b['seal']) ?>

                </td>

                <td>

                    <?= e4($b['score'] ?? '--') ?>

                </td>

            <?php endif; ?>

            <td class="m4-status">

                <?= e4(
                    $pk
                        ? $r['status']
                        : $b['status']
                ) ?>

            </td>

        </tr>

        <?php endforeach; ?>

    </table>

    <!-- BƯỚC 5: UPLOAD FILE ĐIỂM -->

    <h3>

        <?= $pk
            ? 'Upload file điểm phúc khảo'
            : 'Upload file điểm' ?>

    </h3>

    <div class="m4-info">

        Vui lòng chọn file CSV đúng mẫu.

        <?php if ($pk): ?>

            Nếu điểm thay đổi, nhập thông tin
            biên bản giải trình.

        <?php endif; ?>

    </div>

    <form method="post"
          enctype="multipart/form-data"
          class="m4-actions">

        <?php token4(); ?>

        <input class="m4-input"
               type="file"
               name="fileDiem"
               accept=".csv"
               required>

        <button class="m4-btn"
                name="upload">

            <?= $pk
                ? 'Upload file điểm phúc khảo'
                : 'Upload file điểm' ?>

        </button>

        <a class="m4-btn m4-gray"
           href="<?= e4(url4(
               $params + ['taimau' => 1]
           )) ?>">

            Tải file mẫu

        </a>

    </form>

    <?php endif; ?>

</div>

<!-- ==================================================
     BƯỚC 6: HIỂN THỊ KẾT QUẢ KIỂM TRA FILE
=================================================== -->

<?php if ($preview): ?>

<?php $bad = false; ?>

<div class="m4-box">

    <h2>Kết quả kiểm tra dữ liệu upload</h2>

    <table class="m4-table">

        <tr>

            <th>Môn thi</th>

            <th>Điểm thi</th>

            <th>Túi bài</th>

            <?php if ($pk): ?>

                <th>Mã bài thi</th>

            <?php endif; ?>

            <th>Mã phách</th>

            <?php if ($pk): ?>

                <th>Điểm ban đầu</th>

                <th>Điểm phúc khảo</th>

                <th>Biên bản giải trình</th>

            <?php else: ?>

                <th>Mã bì</th>

                <th>Điểm</th>

            <?php endif; ?>

            <th>Trạng thái kiểm tra</th>

        </tr>

        <?php foreach ($preview as $r): ?>

        <?php

        $b = $list[$r['mp']] ?? [];

        $bad = $bad || $r['error'] !== '';

        ?>

        <tr class="<?= $r['error'] !== ''
            ? 'm4-invalid' : '' ?>">

            <td>

                <?= e4($subjects[$mon] ?? '') ?>

            </td>

            <td>

                <?= e4($sites[$site] ?? '') ?>

            </td>

            <td>

                <?= e4($bag) ?>

            </td>

            <?php if ($pk): ?>

                <td>

                    <?= e4($r['id']) ?>

                </td>

            <?php endif; ?>

            <td>

                <?= e4($r['mp']) ?>

            </td>

            <?php if ($pk): ?>

                <td>

                    <?= e4(
                        isset($list[$r['mp']])
                        ? (
                            $d['reviews'][$r['mp']]['old']
                            ?? '--'
                        )
                        : '--'
                    ) ?>

                </td>

                <td>

                    <?= e4($r['score']) ?>

                </td>

                <td>

                    <?= e4($r['note']) ?>

                </td>

            <?php else: ?>

                <td>

                    <?= e4($b['seal'] ?? '--') ?>

                </td>

                <td>

                    <?= e4($r['score']) ?>

                </td>

            <?php endif; ?>

            <td>

                <?= e4(
                    $r['error'] ?: 'Hợp lệ'
                ) ?>

            </td>

        </tr>

        <?php endforeach; ?>

    </table>

    <?php if ($bad): ?>

        <div class="m4-error">

            Dữ liệu còn lỗi.
            Vui lòng chỉnh sửa và upload lại.

        </div>

    <?php else: ?>

        <div class="m4-success">

            Dữ liệu hợp lệ.
            Có thể xác nhận cập nhật.

        </div>

    <?php endif; ?>

    <!-- BƯỚC 7: XÁC NHẬN HOẶC HỦY CẬP NHẬT -->

    <form method="post" class="m4-actions">

        <?php token4(); ?>

        <button name="save"
                class="m4-btn m4-green"
                <?= $bad ? 'disabled' : '' ?>
                onclick="return confirm(
                    'Xác nhận cập nhật điểm?'
                )">

            Xác nhận cập nhật

        </button>

        <button name="cancel"
                class="m4-btn m4-gray">

            Hủy cập nhật

        </button>

    </form>

</div>

<?php endif; ?>

<?php endif; ?>

<!-- ==================================================
     NHẬT KÝ CẬP NHẬT
=================================================== -->

<?php if (
    $allowed
    && $uc !== 'tracuu'
): ?>

<div class="m4-box">

    <h2>Nhật ký thao tác</h2>

    <table class="m4-table">

        <tr>

            <th>Người thực hiện</th>

            <th>Thao tác</th>

            <th>Nội dung</th>

            <th>Thời gian</th>

        </tr>

        <?php $found = false; ?>

        <?php foreach (
            array_reverse($d['logs']) as $l
        ): ?>

        <?php

        if ($l['uc'] !== $uc) {

            continue;
        }

        $found = true;

        ?>

        <tr>

            <td>

                <?= e4(
                    $d['users'][$l['actor']]['name']
                    ?? $l['actor']
                ) ?>

            </td>

            <td>

                <?= e4($l['action']) ?>

            </td>

            <td>

                <?= e4($l['detail']) ?>

            </td>

            <td>

                <?= e4($l['time']) ?>

            </td>

        </tr>

        <?php endforeach; ?>

        <?php if (!$found): ?>

        <tr>

            <td colspan="4"
                style="text-align:center">

                Chưa có nhật ký thao tác.

            </td>

        </tr>

        <?php endif; ?>

    </table>

</div>

<?php endif; ?>

<?php require __DIR__ . '/../includes/footer.php'; ?>
