$ErrorActionPreference = 'Stop'

$parts = @(
    'module5_schema_seed.sql',
    'module1_schema_seed.sql',
    'module2_schema_seed.sql',
    'module3_schema_seed.sql',
    'module4.sql'
)

$builder = [System.Text.StringBuilder]::new()
[void]$builder.AppendLine('-- TUYEN SINH 10 - DATABASE DUNG CHUNG CHO TOAN BO NHOM')
[void]$builder.AppendLine('-- File tong hop tu cac schema module. Khong sua truc tiep file nay.')
[void]$builder.AppendLine('-- De cap nhat, sua file schema module tuong ung roi chay build_team_shared_schema.ps1.')
[void]$builder.AppendLine('-- Import file nay vao phpMyAdmin de tao database tuyen_sinh_10 va seed du lieu test.')
[void]$builder.AppendLine()

foreach ($part in $parts) {
    $path = Join-Path $PSScriptRoot $part
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Khong tim thay schema module: $path"
    }

    [void]$builder.AppendLine("-- >>> BEGIN $part")
    $moduleSql = [System.IO.File]::ReadAllText($path).TrimEnd([char[]]"`r`n")
    [void]$builder.AppendLine($moduleSql)
    [void]$builder.AppendLine("-- <<< END $part")
}

$outputPath = Join-Path $PSScriptRoot 'team_shared_schema_seed.sql'
$utf8NoBom = [System.Text.UTF8Encoding]::new($false)
[System.IO.File]::WriteAllText($outputPath, $builder.ToString(), $utf8NoBom)
Write-Output "Da tao: $outputPath"
