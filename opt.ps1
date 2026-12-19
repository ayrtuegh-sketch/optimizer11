#Requires -RunAsAdministrator
Write-Host "=== Mi Optimizador ===" -ForegroundColor Cyan

# Limpieza de archivos temporales del usuario y Windows
$paths = @($env:TEMP, "$env:windir\Temp")
foreach ($p in $paths) {
    if (Test-Path $p) {
        Get-ChildItem -Path $p -Recurse -Force -ErrorAction SilentlyContinue |
            Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "[OK] Limpiado: $p" -ForegroundColor Green
    }
}

# Chequeo rapido de espacio en C:
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$freeGB = [math]::Round($disk.FreeSpace / 1GB, 2)
Write-Host "[i] Espacio libre en C:: $freeGB GB" -ForegroundColor Gray
