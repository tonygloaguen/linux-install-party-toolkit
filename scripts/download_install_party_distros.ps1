# =====================================================================
# download_install_party_distros.ps1
# Télécharge et classe les ISO Linux pour une clé Ventoy / MediCat
# Cible par défaut : D:\00_INSTALL_PARTY
# =====================================================================

# IMPORTANT : D: = partition principale MediCat/Ventoy contenant les ISO
# Ne pas utiliser E: si E: = VTOYEFI
$USB = "D:"
$Root = Join-Path $USB "00_INSTALL_PARTY"

# Mettre à $true pour télécharger aussi Ubuntu GNOME, plus lourd.
$DownloadUbuntuGnome = $true

# Mettre à $true pour télécharger aussi Xubuntu Minimal.
$DownloadXubuntuMinimal = $false

# ---------------------------------------------------------------------
# Dossiers
# ---------------------------------------------------------------------
$Folders = @(
    "01_DEBUTANT_WINDOWS",
    "02_PC_ANCIENS",
    "03_PC_MODERNES",
    "04_RESCUE",
    "05_DRIVERS_WIFI",
    "06_DOCUMENTATION",
    "07_BIOS_BOOT",
    "08_POST_INSTALL",
    "09_CHECKSUMS"
)

foreach ($Folder in $Folders) {
    New-Item -Path (Join-Path $Root $Folder) -ItemType Directory -Force | Out-Null
}

# ---------------------------------------------------------------------
# Fonctions
# ---------------------------------------------------------------------
function Download-File {
    param(
        [Parameter(Mandatory=$true)][string]$Url,
        [Parameter(Mandatory=$true)][string]$OutFile
    )

    if (Test-Path $OutFile) {
        Write-Host "Déjà présent : $OutFile" -ForegroundColor Yellow
        return
    }

    Write-Host "Téléchargement : $Url" -ForegroundColor Cyan
    Write-Host "Vers           : $OutFile"

    try {
        Start-BitsTransfer -Source $Url -Destination $OutFile -ErrorAction Stop
    }
    catch {
        Write-Host "BITS indisponible, fallback Invoke-WebRequest..." -ForegroundColor Yellow
        Invoke-WebRequest -Uri $Url -OutFile $OutFile -UseBasicParsing
    }
}

function Get-ExpectedHashFromRemoteSum {
    param(
        [Parameter(Mandatory=$true)][string]$SumUrl,
        [Parameter(Mandatory=$true)][string]$IsoFileName
    )

    $TempFile = Join-Path $env:TEMP ("sha256_" + [IO.Path]::GetFileNameWithoutExtension($IsoFileName) + ".txt")
    Invoke-WebRequest -Uri $SumUrl -OutFile $TempFile -UseBasicParsing

    $Line = Get-Content $TempFile | Where-Object { $_ -match [regex]::Escape($IsoFileName) } | Select-Object -First 1

    if (-not $Line) {
        throw "Impossible de trouver $IsoFileName dans $SumUrl"
    }

    return (($Line -split "\s+")[0]).Trim()
}

function Verify-Sha256 {
    param(
        [Parameter(Mandatory=$true)][string]$File,
        [Parameter(Mandatory=$true)][string]$ExpectedHash
    )

    if (-not (Test-Path $File)) {
        throw "Fichier introuvable : $File"
    }

    Write-Host "Vérification SHA256 : $File" -ForegroundColor Cyan
    $ActualHash = (Get-FileHash -Algorithm SHA256 -Path $File).Hash.ToLower()
    $ExpectedHash = $ExpectedHash.ToLower()

    if ($ActualHash -eq $ExpectedHash) {
        Write-Host "OK SHA256 : $File" -ForegroundColor Green
    }
    else {
        Write-Host "ERREUR SHA256 : $File" -ForegroundColor Red
        Write-Host "Attendu : $ExpectedHash"
        Write-Host "Obtenu  : $ActualHash"
        throw "Téléchargement corrompu ou ISO modifiée : $File"
    }
}

function Download-And-Verify {
    param(
        [Parameter(Mandatory=$true)][string]$Name,
        [Parameter(Mandatory=$true)][string]$Url,
        [Parameter(Mandatory=$true)][string]$OutFile,
        [Parameter(Mandatory=$true)][string]$SumUrl,
        [Parameter(Mandatory=$true)][string]$IsoFileName
    )

    Write-Host ""
    Write-Host "=============================================" -ForegroundColor DarkGray
    Write-Host "$Name" -ForegroundColor White
    Write-Host "=============================================" -ForegroundColor DarkGray

    Download-File -Url $Url -OutFile $OutFile

    $Expected = Get-ExpectedHashFromRemoteSum -SumUrl $SumUrl -IsoFileName $IsoFileName
    Verify-Sha256 -File $OutFile -ExpectedHash $Expected

    $ChecksumOut = Join-Path $Root "09_CHECKSUMS\$IsoFileName.sha256.txt"
    "$Expected  *$IsoFileName" | Set-Content -Path $ChecksumOut -Encoding ASCII
}

# ---------------------------------------------------------------------
# Définition des ISO
# ---------------------------------------------------------------------

$Distros = @()

# Linux Mint Cinnamon : recommandé débutants / anciens utilisateurs Windows
$Distros += [PSCustomObject]@{
    Name = "Linux Mint 22.3 Cinnamon - débutants Windows"
    Folder = "01_DEBUTANT_WINDOWS"
    FileName = "linuxmint-22.3-cinnamon-64bit.iso"
    Url = "https://mirrors.kernel.org/linuxmint/stable/22.3/linuxmint-22.3-cinnamon-64bit.iso"
    SumUrl = "https://mirrors.kernel.org/linuxmint/stable/22.3/sha256sum.txt"
}

# MX Linux XFCE : recommandé vieux PC / HDD / stabilité Debian
$Distros += [PSCustomObject]@{
    Name = "MX Linux 25.1 XFCE - vieux PC / HDD"
    Folder = "02_PC_ANCIENS"
    FileName = "MX-25.1_Xfce_x64.iso"
    Url = "https://sourceforge.net/projects/mx-linux/files/Final/Xfce/MX-25.1_Xfce_x64.iso/download"
    SumUrl = "https://sourceforge.net/projects/mx-linux/files/Final/Xfce/MX-25.1_Xfce_x64.iso.sha256/download"
}

# Lubuntu : léger LXQt
$Distros += [PSCustomObject]@{
    Name = "Lubuntu 26.04 LTS - léger LXQt"
    Folder = "02_PC_ANCIENS"
    FileName = "lubuntu-26.04-desktop-amd64.iso"
    Url = "https://cdimage.ubuntu.com/lubuntu/releases/resolute/release/lubuntu-26.04-desktop-amd64.iso"
    SumUrl = "https://cdimage.ubuntu.com/lubuntu/releases/resolute/release/SHA256SUMS"
}

# Xubuntu : XFCE équilibré
$Distros += [PSCustomObject]@{
    Name = "Xubuntu 26.04 LTS - XFCE équilibré"
    Folder = "02_PC_ANCIENS"
    FileName = "xubuntu-26.04-desktop-amd64.iso"
    Url = "https://cdimage.ubuntu.com/xubuntu/releases/resolute/release/xubuntu-26.04-desktop-amd64.iso"
    SumUrl = "https://cdimage.ubuntu.com/xubuntu/releases/resolute/release/SHA256SUMS"
}

# Kubuntu : KDE moderne
$Distros += [PSCustomObject]@{
    Name = "Kubuntu 26.04 LTS - KDE moderne"
    Folder = "03_PC_MODERNES"
    FileName = "kubuntu-26.04-desktop-amd64.iso"
    Url = "https://cdimage.ubuntu.com/kubuntu/releases/resolute/release/kubuntu-26.04-desktop-amd64.iso"
    SumUrl = "https://cdimage.ubuntu.com/kubuntu/releases/resolute/release/SHA256SUMS"
}

if ($DownloadUbuntuGnome) {
    $Distros += [PSCustomObject]@{
        Name = "Ubuntu 26.04 LTS GNOME - PC moderne"
        Folder = "03_PC_MODERNES"
        FileName = "ubuntu-26.04-desktop-amd64.iso"
        Url = "https://releases.ubuntu.com/26.04/ubuntu-26.04-desktop-amd64.iso"
        SumUrl = "https://releases.ubuntu.com/26.04/SHA256SUMS"
    }
}

if ($DownloadXubuntuMinimal) {
    $Distros += [PSCustomObject]@{
        Name = "Xubuntu 26.04 Minimal - test vieux PC"
        Folder = "02_PC_ANCIENS"
        FileName = "xubuntu-26.04-minimal-amd64.iso"
        Url = "https://cdimage.ubuntu.com/xubuntu/releases/resolute/release/xubuntu-26.04-minimal-amd64.iso"
        SumUrl = "https://cdimage.ubuntu.com/xubuntu/releases/resolute/release/SHA256SUMS"
    }
}

# ---------------------------------------------------------------------
# Téléchargement
# ---------------------------------------------------------------------
foreach ($Distro in $Distros) {
    $TargetDir = Join-Path $Root $Distro.Folder
    New-Item -Path $TargetDir -ItemType Directory -Force | Out-Null

    $OutFile = Join-Path $TargetDir $Distro.FileName

    Download-And-Verify `
        -Name $Distro.Name `
        -Url $Distro.Url `
        -OutFile $OutFile `
        -SumUrl $Distro.SumUrl `
        -IsoFileName $Distro.FileName
}

# ---------------------------------------------------------------------
# README noyaux / recommandations
# ---------------------------------------------------------------------
$KernelReadme = @"
INSTALL PARTY - NOTES NOYAUX ET CHOIX DES ISO
================================================

Choix recommandé selon matériel :

1) Très vieux PC / HDD / 2 à 4 Go RAM
   - MX Linux XFCE en priorité.
   - Lubuntu ou Xubuntu si compatibilité Ubuntu souhaitée.

2) Débutants venant de Windows
   - Linux Mint Cinnamon en priorité.
   - Interface rassurante, proche Windows.

3) PC moderne / SSD / 8 Go RAM ou plus
   - Kubuntu pour l'effet visuel moderne.
   - Ubuntu GNOME seulement sur PC récent et SSD.

Noyau Linux 7.0 :
- Ubuntu 26.04 et ses variantes utilisent le noyau Linux 7.0.
- Ce n'est pas forcément "plus lourd" en usage normal.
- Le poids réel ressenti vient surtout de l'environnement graphique :
  GNOME > Cinnamon/KDE > XFCE > LXQt.
- Sur très vieux PC, le risque n'est pas seulement le poids :
  il peut y avoir des soucis de pilotes anciens, GPU ancien, Wi-Fi Broadcom, BIOS legacy.

Noyaux plus conservateurs :
- MX Linux 25.1 standard utilise un noyau Debian 6.12.
- MX Linux AHS utilise un noyau plus récent pour matériel moderne.
- Pour vieux PC : rester sur MX Linux XFCE standard.
- Pour PC très récent : MX AHS peut être utile, mais pas nécessaire dans le pack de base.

Contrôle intégrité :
- Les fichiers .sha256.txt sont stockés dans 09_CHECKSUMS.
- Si une vérification échoue, ne pas utiliser l'ISO.

"@

Set-Content -Path (Join-Path $Root "README_NOYAUX_ET_CHOIX.txt") -Value $KernelReadme -Encoding UTF8

Write-Host ""
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Téléchargements terminés et vérifiés" -ForegroundColor Green
Write-Host "Dossier : $Root" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
