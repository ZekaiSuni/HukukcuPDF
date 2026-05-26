#Requires -Version 5.1
<#
.SYNOPSIS
    HukukçuPDF yayınlama betiği: derleme → imzalama → SHA256 → özet yazdırma.
.DESCRIPTION
    1. FolderProfile1 (net48, win-x64) kullanarak yayınlar — ayrıca kaynak kodları ziplemek için bundle-source.ps1 çalıştırır.
    2. HukukcuPDF.exe dosyasını signtool aracılığıyla Certum sertifikanızla imzalar.
    3. Web sayfalarına veya sürüm notlarına yapıştırmak için SHA256 değerini hesaplar ve yazdırır.

.PARAMETER CertName
    Windows sertifika deposunda göründüğü şekliyle Certum sertifikanızın CN (Konu) değeri.
    Bulmak için şu komutu çalıştırın: Get-ChildItem Cert:\CurrentUser\My | Select Subject
    Varsayılan olarak boştur.

.PARAMETER SkipSign
    İmzalama adımını atlar (test derlemeleri için kullanışlıdır).

.EXAMPLE
    .\release.ps1 -CertName "Sertifika Sahibinin Adı"
#>
param(
    [string]$CertName   = "",
    [switch]$SkipSign
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$proj      = Join-Path $PSScriptRoot "KillerPDF.csproj"
$publishDir = Join-Path $PSScriptRoot "bin\Release\net48\publish"
$exe       = Join-Path $publishDir "HukukcuPDF.exe"

# ── 1. Derleme ve Yayınlama ─────────────────────────────────────────────────
Write-Host "`n==> Derleniyor (Release, net48, win-x64)..." -ForegroundColor Cyan

# MSBuild bul
$msbuild = $null
$vsWhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
if (Test-Path $vsWhere) {
    $vsPath = & $vsWhere -latest -requires Microsoft.Component.MSBuild -property installationPath 2>$null
    if ($vsPath) {
        $candidate = Join-Path $vsPath "MSBuild\Current\Bin\MSBuild.exe"
        if (Test-Path $candidate) { $msbuild = $candidate }
    }
}
if (-not $msbuild) {
    # dotnet komutunu dene
    $msbuild = "dotnet"
}

if ($msbuild -eq "dotnet") {
    & dotnet publish $proj /p:PublishProfile=FolderProfile1 -c Release
} else {
    & $msbuild $proj /t:Publish /p:PublishProfile=FolderProfile1 /p:Configuration=Release /m /nologo /v:m
}

if ($LASTEXITCODE -ne 0) { throw "Derleme başarısız oldu." }
if (-not (Test-Path $exe)) { throw "EXE şu konumda bulunamadı: $exe" }
Write-Host "    EXE: $exe" -ForegroundColor Green

# ── 2. İmzalama ─────────────────────────────────────────────────────────────
if ([string]::IsNullOrWhiteSpace($CertName)) {
    $SkipSign = $true
}
if (-not $SkipSign) {
    Write-Host "`n==> Certum sertifikası ile imzalanıyor: $CertName..." -ForegroundColor Cyan

    # signtool bul
    $signtool = $null
    $kitBase  = "${env:ProgramFiles(x86)}\Windows Kits\10\bin"
    if (Test-Path $kitBase) {
        $signtool = Get-ChildItem "$kitBase\*\x64\signtool.exe" -Recurse -ErrorAction SilentlyContinue |
                    Sort-Object FullName -Descending | Select-Object -First 1 -ExpandProperty FullName
    }
    if (-not $signtool) { throw "signtool.exe bulunamadı. Lütfen Windows SDK yükleyin." }
    Write-Host "    signtool: $signtool"

    & $signtool sign `
        /fd  sha256 `
        /tr  "http://timestamp.digicert.com" `
        /td  sha256 `
        /n   $CertName `
        /d   "HukukçuPDF" `
        /du  "https://github.com/ZekaiSuni/HukukcuPDF" `
        /v   $exe

    if ($LASTEXITCODE -ne 0) { throw "İmzalama başarısız oldu. Certum SimplySign Desktop çalışıyor mu?" }
    Write-Host "    İmzalama Başarılı" -ForegroundColor Green
} else {
    Write-Host "`n==> İmzalama atlanıyor (-SkipSign)" -ForegroundColor Yellow
}

# ── 3. SHA256 Hesaplanması ──────────────────────────────────────────────────
Write-Host "`n==> SHA256 değeri hesaplanıyor..." -ForegroundColor Cyan
$hash = (Get-FileHash $exe -Algorithm SHA256).Hash
Write-Host "    SHA256: $hash" -ForegroundColor Green

# ── 4. Kaynak Kod Paketi ────────────────────────────────────────────────────
$srcZip = Get-ChildItem $publishDir -Filter "*-src.zip" -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if ($srcZip) {
    Write-Host "`n==> Kaynak kod zip dosyası: $($srcZip.FullName)" -ForegroundColor Green
} else {
    Write-Host "`n    (Kaynak kod zip dosyası bulunamadı — bundle-source.ps1 çalıştı mı?)" -ForegroundColor Yellow
}

# ── 5. Özet Bilgiler ────────────────────────────────────────────────────────
Write-Host "`n╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host   "  HukukçuPDF Sürüm Çıktıları" -ForegroundColor White
Write-Host   "  EXE    : $exe"
if ($srcZip) { Write-Host "  KAYNAK : $($srcZip.FullName)" }
Write-Host   "  SHA256 : $hash" -ForegroundColor Green
Write-Host   ""
Write-Host   "  EXE ve kaynak kod zip dosyasını GitHub Releases'e yükleyin."
Write-Host   "  SHA256 değerini sürüm notlarına ekleyin."
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
