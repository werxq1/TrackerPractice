$ErrorActionPreference = 'Stop'
$path = Join-Path (Split-Path -Parent $PSScriptRoot) 'data\tasks.csv'
$rows = @(Import-Csv -LiteralPath $path -Encoding UTF8)
if ($rows.Count -ne 5) { throw 'Expected 5 tasks' }
if (@($rows.id | Sort-Object -Unique).Count -ne 5) { throw 'Duplicate IDs' }
for ($i = 0; $i -lt $rows.Count; $i++) {
    $r = $rows[$i]
    $start = [datetime]::ParseExact($r.start, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
    $end = [datetime]::ParseExact($r.deadline, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture)
    if ($start -gt $end) { throw 'Invalid dates' }
    $expected = if ($i -eq 0) { '' } else { [string]$i }
    if ([string]$r.predecessor -ne $expected) { throw 'Invalid predecessor' }
}
if ($rows[-1].deadline -ne '2026-12-25') { throw 'Invalid final deadline' }
Write-Output 'PASS: 5 tasks, unique IDs, valid dates, 4 predecessor references'
Write-Output 'Final deadline: 2026-12-25'
