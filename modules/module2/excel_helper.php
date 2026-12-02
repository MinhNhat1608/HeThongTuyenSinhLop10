<?php
/**
 * Hỗ trợ đọc và tạo file Excel (.xlsx, .xls XML, .csv) thuần PHP
 * Không phụ thuộc ext-zip hay Composer (tương thích XAMPP PHP 8.2 mặc định).
 */

function m2_normalize_header(string $text): string
{
    $text = trim(mb_strtolower($text, 'UTF-8'));
    $map = [
        'à'=>'a','á'=>'a','ạ'=>'a','ả'=>'a','ã'=>'a','â'=>'a','ầ'=>'a','ấ'=>'a','ậ'=>'a','ẩ'=>'a','ẫ'=>'a','ă'=>'a','ằ'=>'a','ắ'=>'a','ặ'=>'a','ẳ'=>'a','ẵ'=>'a',
        'è'=>'e','é'=>'e','ẹ'=>'e','ẻ'=>'e','ẽ'=>'e','ê'=>'e','ề'=>'e','ế'=>'e','ệ'=>'e','ể'=>'e','ễ'=>'e',
        'ì'=>'i','í'=>'i','ị'=>'i','ỉ'=>'i','ĩ'=>'i',
        'ò'=>'o','ó'=>'o','ọ'=>'o','ỏ'=>'o','õ'=>'o','ô'=>'o','ồ'=>'o','ố'=>'o','ộ'=>'o','ổ'=>'o','ỗ'=>'o','ơ'=>'o','ờ'=>'o','ớ'=>'o','ợ'=>'o','ở'=>'o','ỡ'=>'o',
        'ù'=>'u','ú'=>'u','ụ'=>'u','ủ'=>'u','ũ'=>'u','ư'=>'u','ừ'=>'u','ứ'=>'u','ự'=>'u','ử'=>'u','ữ'=>'u',
        'ỳ'=>'y','ý'=>'y','ỵ'=>'y','ỷ'=>'y','ỹ'=>'y',
        'đ'=>'d',
    ];
    $text = strtr($text, $map);
    return preg_replace('/[^a-z0-9]+/', '', $text) ?? '';
}

function m2_normalize_import_date(string $raw): ?string
{
    $raw = trim($raw);
    if ($raw === '') {
        return null;
    }
    if (is_numeric($raw)) {
        $serial = (float)$raw;
        if ($serial >= 1 && $serial <= 100000) {
            $base = new DateTimeImmutable('1899-12-30');
            return $base->modify('+' . (int)round($serial) . ' days')->format('Y-m-d');
        }
    }
    if (preg_match('/^(\d{4})-(\d{1,2})-(\d{1,2})$/', $raw, $m)) {
        if (checkdate((int)$m[2], (int)$m[3], (int)$m[1])) {
            return sprintf('%04d-%02d-%02d', (int)$m[1], (int)$m[2], (int)$m[3]);
        }
        return null;
    }
    if (preg_match('/^(\d{1,2})[\/\-](\d{1,2})[\/\-](\d{4})$/', $raw, $m)) {
        if (checkdate((int)$m[2], (int)$m[1], (int)$m[3])) {
            return sprintf('%04d-%02d-%02d', (int)$m[3], (int)$m[2], (int)$m[1]);
        }
        return null;
    }
    return null;
}

function m2_read_zip_entries(string $binary): array
{
    $len = strlen($binary);
    if ($len < 22 || substr($binary, 0, 2) !== "PK") {
        throw new RuntimeException('Loại file không hợp lệ. Tệp .xlsx không đúng định dạng ZIP.');
    }

    $eocdPos = strrpos($binary, "\x50\x4b\x05\x06");
    if ($eocdPos === false) {
        throw new RuntimeException('Loại file không hợp lệ. Không tìm thấy cấu trúc bảng tính .xlsx.');
    }

    $eocd = unpack('vdisk/vcdDisk/vdiskEntries/vtotalEntries/VcdSize/VcdOffset/vcommentLen', substr($binary, $eocdPos + 4, 18));
    if (!$eocd) {
        throw new RuntimeException('Loại file không hợp lệ.');
    }

    $entries = [];
    $pos = (int)$eocd['cdOffset'];
    $count = (int)$eocd['totalEntries'];

    for ($i = 0; $i < $count; $i++) {
        if ($pos + 46 > $len || substr($binary, $pos, 4) !== "\x50\x4b\x01\x02") {
            break;
        }
        $cd = unpack(
            'vverMade/vverNeed/vflags/vmethod/vmtime/vmdate/Vcrc/VcompSize/VuncompSize/vnameLen/vextraLen/vcommentLen/vdiskStart/vinternalAttr/VexternalAttr/VlocalOffset',
            substr($binary, $pos + 4, 42)
        );
        $name = substr($binary, $pos + 46, $cd['nameLen']);
        $pos += 46 + $cd['nameLen'] + $cd['extraLen'] + $cd['commentLen'];

        $localOffset = (int)$cd['localOffset'];
        if ($localOffset + 30 > $len || substr($binary, $localOffset, 4) !== "\x50\x4b\x03\x04") {
            continue;
        }
        $lh = unpack('vnameLen/vextraLen', substr($binary, $localOffset + 26, 4));
        $dataStart = $localOffset + 30 + (int)$lh['nameLen'] + (int)$lh['extraLen'];
        $compData = substr($binary, $dataStart, (int)$cd['compSize']);

        if ((int)$cd['method'] === 0) {
            $entries[$name] = $compData;
        } elseif ((int)$cd['method'] === 8) {
            $inflated = @gzinflate($compData);
            if ($inflated === false) {
                throw new RuntimeException('Không thể giải nén nội dung tệp Excel (.xlsx).');
            }
            $entries[$name] = $inflated;
        }
    }

    return $entries;
}

function m2_col_letters_to_index(string $letters): int
{
    $letters = strtoupper($letters);
    $index = 0;
    for ($i = 0, $n = strlen($letters); $i < $n; $i++) {
        $index = $index * 26 + (ord($letters[$i]) - 64);
    }
    return $index - 1;
}

function m2_parse_xlsx(string $binary): array
{
    $entries = m2_read_zip_entries($binary);

    $sheetPath = 'xl/worksheets/sheet1.xml';
    if (isset($entries['xl/workbook.xml'], $entries['xl/_rels/workbook.xml.rels'])) {
        $wb = @simplexml_load_string($entries['xl/workbook.xml']);
        $rels = @simplexml_load_string($entries['xl/_rels/workbook.xml.rels']);
        if ($wb && $rels) {
            $relMap = [];
            foreach ($rels->Relationship as $rel) {
                $relMap[(string)$rel['Id']] = (string)$rel['Target'];
            }
            $wb->registerXPathNamespace('s', 'http://schemas.openxmlformats.org/spreadsheetml/2006/main');
            $wb->registerXPathNamespace('r', 'http://schemas.openxmlformats.org/officeDocument/2006/relationships');
            $sheets = $wb->xpath('//s:sheets/s:sheet');
            if ($sheets && isset($sheets[0])) {
                $rid = (string)$sheets[0]->attributes('http://schemas.openxmlformats.org/officeDocument/2006/relationships')['id'];
                if ($rid && isset($relMap[$rid])) {
                    $target = ltrim($relMap[$rid], '/');
                    if (strpos($target, 'xl/') !== 0) {
                        $target = 'xl/' . $target;
                    }
                    if (isset($entries[$target])) {
                        $sheetPath = $target;
                    }
                }
            }
        }
    }

    if (!isset($entries[$sheetPath])) {
        throw new RuntimeException('Loại file không hợp lệ. Tệp .xlsx không chứa dữ liệu trang tính.');
    }

    $sharedStrings = [];
    if (isset($entries['xl/sharedStrings.xml'])) {
        $ssXml = @simplexml_load_string($entries['xl/sharedStrings.xml']);
        if ($ssXml) {
            foreach ($ssXml->si as $si) {
                if (isset($si->t)) {
                    $sharedStrings[] = (string)$si->t;
                } else {
                    $text = '';
                    foreach ($si->r as $run) {
                        $text .= (string)$run->t;
                    }
                    $sharedStrings[] = $text;
                }
            }
        }
    }

    $sheetXml = @simplexml_load_string($entries[$sheetPath]);
    if (!$sheetXml) {
        throw new RuntimeException('Loại file không hợp lệ. Không thể đọc dữ liệu bảng tính.');
    }

    $rows = [];
    if (!isset($sheetXml->sheetData->row)) {
        return [];
    }

    foreach ($sheetXml->sheetData->row as $rowNode) {
        $rowValues = [];
        $fallbackCol = 0;
        foreach ($rowNode->c as $cell) {
            $ref = (string)$cell['r'];
            if (preg_match('/^([A-Z]+)\d+$/i', $ref, $m)) {
                $colIdx = m2_col_letters_to_index($m[1]);
            } else {
                $colIdx = $fallbackCol;
            }
            $fallbackCol = $colIdx + 1;

            $type = (string)$cell['t'];
            $val = '';
            if ($type === 's') {
                $idx = (int)(string)$cell->v;
                $val = $sharedStrings[$idx] ?? '';
            } elseif ($type === 'inlineStr') {
                if (isset($cell->is->t)) {
                    $val = (string)$cell->is->t;
                } elseif (isset($cell->is->r)) {
                    foreach ($cell->is->r as $run) {
                        $val .= (string)$run->t;
                    }
                }
            } else {
                $val = isset($cell->v) ? (string)$cell->v : '';
            }
            $rowValues[$colIdx] = trim($val);
        }
        if ($rowValues) {
            $maxCol = max(array_keys($rowValues));
            $normalized = [];
            for ($c = 0; $c <= $maxCol; $c++) {
                $normalized[] = $rowValues[$c] ?? '';
            }
            if (implode('', $normalized) !== '') {
                $rows[] = $normalized;
            }
        }
    }

    return $rows;
}

function m2_parse_csv_string(string $content): array
{
    if (strpos($content, "\0") !== false) {
        throw new RuntimeException('Loại file không hợp lệ. Tệp tải lên chứa dữ liệu nhị phân không phải CSV.');
    }
    $content = preg_replace('/^\xEF\xBB\xBF/', '', $content) ?? $content;
    $lines = preg_split("/\r\n|\n|\r/", $content);
    if (!$lines) {
        return [];
    }

    $delimiter = ',';
    foreach ($lines as $line) {
        if (trim($line) !== '') {
            if (substr_count($line, ';') > substr_count($line, ',')) {
                $delimiter = ';';
            } elseif (substr_count($line, "\t") > substr_count($line, ',')) {
                $delimiter = "\t";
            }
            break;
        }
    }

    $rows = [];
    $stream = fopen('php://temp', 'r+');
    fwrite($stream, $content);
    rewind($stream);
    while (($row = fgetcsv($stream, 0, $delimiter)) !== false) {
        $cleaned = array_map(static fn($v) => trim((string)$v), $row);
        if (implode('', $cleaned) !== '') {
            $rows[] = $cleaned;
        }
    }
    fclose($stream);
    return $rows;
}

function m2_parse_xls_xml(string $content): array
{
    $xml = @simplexml_load_string($content);
    if (!$xml) {
        throw new RuntimeException('Loại file không hợp lệ. Tệp .xls không đúng định dạng bảng tính hợp lệ.');
    }
    $namespaces = $xml->getNamespaces(true);
    $ssNs = $namespaces['ss'] ?? 'urn:schemas-microsoft-com:office:spreadsheet';
    $rows = [];
    foreach ($xml->Worksheet as $ws) {
        if (!isset($ws->Table->Row)) {
            continue;
        }
        foreach ($ws->Table->Row as $rowNode) {
            $rowValues = [];
            $colIdx = 0;
            foreach ($rowNode->Cell as $cell) {
                $attrs = $cell->attributes($ssNs);
                if (isset($attrs['Index'])) {
                    $colIdx = max(0, (int)$attrs['Index'] - 1);
                }
                $rowValues[$colIdx] = isset($cell->Data) ? trim((string)$cell->Data) : '';
                $colIdx++;
            }
            if ($rowValues) {
                $maxCol = max(array_keys($rowValues));
                $normalized = [];
                for ($c = 0; $c <= $maxCol; $c++) {
                    $normalized[] = $rowValues[$c] ?? '';
                }
                if (implode('', $normalized) !== '') {
                    $rows[] = $normalized;
                }
            }
        }
        break;
    }
    return $rows;
}

/**
 * Kiểm tra loại file và đọc dữ liệu bảng (hỗ trợ .xlsx, .xls XML/CSV, .csv)
 */
function m2_read_spreadsheet_upload(array $file): array
{
    if (($file['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_OK) {
        throw new RuntimeException('Vui lòng chọn file thông tin để tải lên.');
    }
    $tmpPath = $file['tmp_name'] ?? '';
    $origName = $file['name'] ?? '';
    $ext = strtolower(pathinfo($origName, PATHINFO_EXTENSION));

    if (!in_array($ext, ['xlsx', 'xls', 'csv'], true) || !is_uploaded_file($tmpPath) && !is_file($tmpPath)) {
        throw new RuntimeException('Loại file không hợp lệ. Hệ thống chỉ hỗ trợ file Excel (.xlsx, .xls, .csv).');
    }

    $binary = file_get_contents($tmpPath);
    if ($binary === false || $binary === '') {
        throw new RuntimeException('Loại file không hợp lệ hoặc file rỗng.');
    }

    if ($ext === 'xlsx') {
        $rows = m2_parse_xlsx($binary);
    } elseif ($ext === 'csv') {
        $rows = m2_parse_csv_string($binary);
    } else {
        // .xls: hỗ trợ SpreadsheetML XML hoặc văn bản phân tách tab/phẩy; từ chối các tệp giả mạo (PDF, ảnh, nhị phân khác)
        $trimmed = ltrim($binary);
        if (stripos($trimmed, '<?xml') === 0 || stripos($trimmed, '<Workbook') !== false) {
            $rows = m2_parse_xls_xml($binary);
        } elseif (strpos($binary, "\0") === false) {
            $rows = m2_parse_csv_string($binary);
        } else {
            throw new RuntimeException('Loại file .xls nhị phân cũ chưa được hỗ trợ trực tiếp. Vui lòng lưu file dưới dạng .xlsx hoặc .csv.');
        }
    }

    if (count($rows) < 2) {
        throw new RuntimeException('File tải lên chưa có dữ liệu (cần ít nhất 1 dòng tiêu đề và 1 dòng bản ghi).');
    }

    return $rows;
}

function m2_xml_escape(string $val): string
{
    return htmlspecialchars($val, ENT_XML1 | ENT_QUOTES, 'UTF-8');
}

function m2_index_to_col_letters(int $idx): string
{
    $letters = '';
    $n = $idx + 1;
    while ($n > 0) {
        $rem = ($n - 1) % 26;
        $letters = chr(65 + $rem) . $letters;
        $n = intdiv($n - 1, 26);
    }
    return $letters;
}

/**
 * Tạo file .xlsx hợp lệ thuần PHP (dùng để tải file mẫu Excel trực tiếp)
 */
function m2_build_simple_xlsx(array $headers, array $rows): string
{
    $allRows = array_merge([$headers], $rows);
    $sheetRowsXml = '';
    foreach ($allRows as $rIdx => $row) {
        $rowNum = $rIdx + 1;
        $cellsXml = '';
        foreach (array_values($row) as $cIdx => $val) {
            $ref = m2_index_to_col_letters($cIdx) . $rowNum;
            $str = (string)$val;
            if (is_int($val) || is_float($val)) {
                $cellsXml .= '<c r="' . $ref . '"><v>' . $str . '</v></c>';
            } else {
                $cellsXml .= '<c r="' . $ref . '" t="inlineStr"><is><t>' . m2_xml_escape($str) . '</t></is></c>';
            }
        }
        $sheetRowsXml .= '<row r="' . $rowNum . '">' . $cellsXml . '</row>';
    }

    $files = [
        '[Content_Types].xml' => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
            . '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
            . '<Default Extension="xml" ContentType="application/xml"/>'
            . '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
            . '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            . '</Types>',
        '_rels/.rels' => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            . '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
            . '</Relationships>',
        'xl/workbook.xml' => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
            . '<sheets><sheet name="DuLieu" sheetId="1" r:id="rId1"/></sheets>'
            . '</workbook>',
        'xl/_rels/workbook.xml.rels' => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            . '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
            . '</Relationships>',
        'xl/worksheets/sheet1.xml' => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            . '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
            . '<sheetData>' . $sheetRowsXml . '</sheetData>'
            . '</worksheet>',
    ];

    $localData = '';
    $centralDir = '';
    $offset = 0;

    foreach ($files as $name => $data) {
        $crc = crc32($data);
        $size = strlen($data);
        $nameLen = strlen($name);

        $localHeader = "\x50\x4b\x03\x04"
            . pack('vvvvvVVVvv', 20, 0, 0, 0, 0, $crc, $size, $size, $nameLen, 0)
            . $name;
        $localData .= $localHeader . $data;

        $centralHeader = "\x50\x4b\x01\x02"
            . pack('vvvvvvVVVvvvvvVV', 20, 20, 0, 0, 0, 0, $crc, $size, $size, $nameLen, 0, 0, 0, 0, 0, $offset)
            . $name;
        $centralDir .= $centralHeader;

        $offset += strlen($localHeader) + $size;
    }

    $count = count($files);
    $eocd = "\x50\x4b\x05\x06"
        . pack('vvvvVVv', 0, 0, $count, $count, strlen($centralDir), $offset, 0);

    return $localData . $centralDir . $eocd;
}
