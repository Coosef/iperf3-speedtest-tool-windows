# Kullanıcıdan seçim al
Write-Host "=== iPerf3 Speed Test Aracı ==="
Write-Host "1 - Server olarak çalıştır"
Write-Host "2 - Client olarak çalıştır"
$choice = Read-Host "Lütfen bir seçim yapınız (1 veya 2)"

# Temel yol ve indirme ayarları
$baseDir = "$PSScriptRoot\iperf"
$zipUrl = "https://iperf.fr/download/windows/iperf-3.1.3-win64.zip"
$zipFile = "$baseDir\iperf.zip"
$iperfExe = "$baseDir\iperf-3.1.3-win64\iperf3.exe"

# iperf klasörü yoksa oluştur
if (!(Test-Path $baseDir)) {
    New-Item -ItemType Directory -Path $baseDir | Out-Null
}

# iperf3.exe yoksa indir ve çıkar
if (!(Test-Path $iperfExe)) {
    Write-Host "`n[*] iperf3 bulunamadı. İndiriliyor..."
    Invoke-WebRequest -Uri $zipUrl -OutFile $zipFile
    Write-Host "[*] İndirildi: $zipFile"
    
    Write-Host "[*] Zip çıkartılıyor..."
    Expand-Archive -Path $zipFile -DestinationPath $baseDir -Force
    Remove-Item $zipFile
    Write-Host "[✓] iperf3 başarıyla kuruldu.`n"
} else {
    Write-Host "`n[✓] iperf3 zaten mevcut.`n"
}

# Seçime göre işlemler
switch ($choice) {
    "1" {
        Write-Host "[*] Server modu başlatılıyor..."
        & $iperfExe -s
    }
    "2" {
        $serverIP = Read-Host "Lütfen sunucu IP adresini girin"
        Write-Host "[*] Client modu başlatılıyor: $serverIP adresine bağlanılıyor..."
        & $iperfExe -c $serverIP
    }
    default {
        Write-Host "❌ Geçersiz seçim. Lütfen 1 veya 2 girin."
    }
}
