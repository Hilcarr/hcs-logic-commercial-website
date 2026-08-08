# ============================================================
# HCS Logic — Verificación final de Visual Asset Library
# NO copia, NO mueve y NO elimina archivos.
# Comprueba que los seleccionados del manifiesto final existan
# tanto en 00-inbox como en su carpeta destino.
# ============================================================

$LibraryRoot = "D:\HCS_Logic\09_Webs\hcs-logic-commercial-website-clean-rebuild\03-brand-assets\home-visual-library"
$Inbox = Join-Path $LibraryRoot "00-inbox"
$CsvPath = Join-Path $LibraryRoot "_inventory\visual-library-master-final.csv"
$ReportPath = Join-Path $LibraryRoot "_inventory\visual-library-closure-verification.txt"

if (-not (Test-Path $CsvPath)) {
    Write-Error "No se encontró el manifiesto final: $CsvPath"
    exit 1
}

$Rows = Import-Csv $CsvPath
$Selected = @($Rows | Where-Object { $_.Status -like "selected*" })

$MissingSource = New-Object System.Collections.Generic.List[string]
$MissingDestination = New-Object System.Collections.Generic.List[string]
$InvalidRows = New-Object System.Collections.Generic.List[string]
$DestinationKeys = @{}
$DuplicateDestinations = New-Object System.Collections.Generic.List[string]

foreach ($Row in $Selected) {
    if ([string]::IsNullOrWhiteSpace($Row.FileName) -or
        [string]::IsNullOrWhiteSpace($Row.NewName) -or
        [string]::IsNullOrWhiteSpace($Row.Destination)) {
        $InvalidRows.Add("$($Row.AssetID) | faltan FileName/NewName/Destination")
        continue
    }

    $Source = Join-Path $Inbox $Row.FileName
    $DestinationFolder = Join-Path $LibraryRoot $Row.Destination
    $DestinationFile = Join-Path $DestinationFolder $Row.NewName

    if (-not (Test-Path -LiteralPath $Source)) {
        $MissingSource.Add("$($Row.AssetID) | $Source")
    }

    if (-not (Test-Path -LiteralPath $DestinationFile)) {
        $MissingDestination.Add("$($Row.AssetID) | $DestinationFile")
    }

    $Key = $DestinationFile.ToLowerInvariant()
    if ($DestinationKeys.ContainsKey($Key)) {
        $DuplicateDestinations.Add("$($DestinationKeys[$Key]) + $($Row.AssetID) | $DestinationFile")
    }
    else {
        $DestinationKeys[$Key] = $Row.AssetID
    }
}

$Preliminary = @($Rows | Where-Object { $_.Status -eq "preliminary-grouped" })

$Lines = @()
$Lines += "HCS Logic — Visual Asset Library — Verificación de cierre"
$Lines += "Fecha: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$Lines += ""
$Lines += "Registros totales: $($Rows.Count)"
$Lines += "Seleccionados: $($Selected.Count)"
$Lines += "Preliminary-grouped pendientes: $($Preliminary.Count)"
$Lines += "Fuentes faltantes en 00-inbox: $($MissingSource.Count)"
$Lines += "Archivos seleccionados faltantes en destino: $($MissingDestination.Count)"
$Lines += "Filas seleccionadas inválidas: $($InvalidRows.Count)"
$Lines += "Rutas destino duplicadas: $($DuplicateDestinations.Count)"
$Lines += ""

if ($MissingSource.Count -gt 0) {
    $Lines += "=== FUENTES FALTANTES ==="
    $Lines += $MissingSource
    $Lines += ""
}
if ($MissingDestination.Count -gt 0) {
    $Lines += "=== DESTINOS FALTANTES ==="
    $Lines += $MissingDestination
    $Lines += ""
}
if ($InvalidRows.Count -gt 0) {
    $Lines += "=== FILAS INVÁLIDAS ==="
    $Lines += $InvalidRows
    $Lines += ""
}
if ($DuplicateDestinations.Count -gt 0) {
    $Lines += "=== RUTAS DESTINO DUPLICADAS ==="
    $Lines += $DuplicateDestinations
    $Lines += ""
}

$Ok = (
    $Rows.Count -eq 362 -and
    $Selected.Count -eq 174 -and
    $Preliminary.Count -eq 0 -and
    $MissingSource.Count -eq 0 -and
    $MissingDestination.Count -eq 0 -and
    $InvalidRows.Count -eq 0 -and
    $DuplicateDestinations.Count -eq 0
)

if ($Ok) {
    $Lines += "RESULTADO: CIERRE CORRECTO"
    Write-Host "CIERRE CORRECTO" -ForegroundColor Green
    Write-Host "362 originales registrados / 174 seleccionados / 0 pendientes / 0 faltantes." -ForegroundColor Green
}
else {
    $Lines += "RESULTADO: REVISAR"
    Write-Host "RESULTADO: REVISAR" -ForegroundColor Yellow
    Write-Host "Consulta el reporte: $ReportPath" -ForegroundColor Yellow
}

$Lines | Set-Content -Path $ReportPath -Encoding UTF8
Write-Host "Reporte generado: $ReportPath"

if (-not $Ok) { exit 1 }
