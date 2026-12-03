<#
build.ps1 — assemble the TRINITY source tree into one chunk.

    .\build.ps1                  # -> ..\build\TRINITY.lua
    .\build.ps1 -Out <path>
    .\build.ps1 -Verify          # assemble, then parse and compile it

The tree is order-sensitive; this is the only thing that knows the order.
#>
param(
    [string]$Out = 'D:\ROADDIE\build\TRINITY.lua',
    [string]$LuauCompile = 'C:\Users\Hii\AppData\Local\Temp\opencode\luau\luau-compile.exe',
    [switch]$Verify
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$utf8 = New-Object System.Text.UTF8Encoding($false)

$parts = @(
    '00_head.lua',
    '01_b64.lua',
    '02_pool.lua',
    '03_pool_bind.lua',
    '04_vm_table.lua'
)

$vm = Get-ChildItem (Join-Path $here '10_vm') -Filter 'e*.lua' | Sort-Object Name
$parts += $vm.FullName
$parts += '90_boot.lua'

$sb = New-Object System.Text.StringBuilder
foreach ($p in $parts) {
    $full = if ([IO.Path]::IsPathRooted($p)) { $p } else { Join-Path $here $p }
    if (-not (Test-Path $full)) { throw "missing part: $full" }
    [void]$sb.Append([IO.File]::ReadAllText($full))
}

$dir = Split-Path -Parent $Out
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
[IO.File]::WriteAllText($Out, $sb.ToString(), $utf8)

$len = (Get-Item $Out).Length
Write-Host ("assembled {0} parts -> {1}  {2:N0} B" -f $parts.Count, $Out, $len)

if (-not $Verify) { return }

Write-Host ""
& $LuauCompile --only-parse $Out
$parseOk = $LASTEXITCODE
Write-Host "parse exit: $parseOk"

$bin = [IO.Path]::ChangeExtension($Out, '.luac')
if (Test-Path $bin) { Remove-Item $bin -Force }
cmd /c "`"$LuauCompile`" --binary `"$Out`" > `"$bin`""
$binOk = $LASTEXITCODE
Write-Host "compile exit: $binOk"
if (Test-Path $bin) { Write-Host ("bytecode {0:N0} B" -f (Get-Item $bin).Length) }

if ($parseOk -ne 0 -or $binOk -ne 0) { exit 1 }
