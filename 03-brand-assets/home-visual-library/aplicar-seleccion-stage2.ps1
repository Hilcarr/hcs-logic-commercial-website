# ============================================================
# HCS Logic — Aplicar selección Stage 2
# Copia y renombra seleccionados; NO borra ni mueve originales.
# ============================================================

$LibraryRoot = "D:\HCS_Logic\09_Webs\hcs-logic-commercial-website-clean-rebuild\03-brand-assets\home-visual-library"
$Inbox = Join-Path $LibraryRoot "00-inbox"
$CsvPath = Join-Path $LibraryRoot "_inventory\visual-library-selection-stage2.csv"

if (-not (Test-Path $CsvPath)) {
    Write-Error "No se encontró el CSV: $CsvPath"
    exit 1
}

$Rows = Import-Csv $CsvPath
$Copied = 0
$Skipped = 0
$Errors = 0

foreach ($Row in $Rows) {
    if ($Row.SelectionStage -ne "stage-2-reviewed") {
        continue
    }

    if (-not $Row.Status.StartsWith("selected")) {
        continue
    }

    if ([string]::IsNullOrWhiteSpace($Row.NewName) -or
        [string]::IsNullOrWhiteSpace($Row.Destination)) {
        Write-Warning "Falta NewName o Destination para $($Row.AssetID)"
        $Skipped++
        continue
    }

    $Source = Join-Path $Inbox $Row.FileName
    $DestinationFolder = Join-Path $LibraryRoot $Row.Destination
    $DestinationFile = Join-Path $DestinationFolder $Row.NewName

    try {
        if (-not (Test-Path $Source)) {
            Write-Warning "No existe el original: $Source"
            $Errors++
            continue
        }

        New-Item -ItemType Directory -Path $DestinationFolder -Force | Out-Null

        if (Test-Path $DestinationFile) {
            Write-Host "Ya existe, no se sobrescribe: $DestinationFile" -ForegroundColor Yellow
            $Skipped++
            continue
        }

        Copy-Item -LiteralPath $Source -Destination $DestinationFile
        Write-Host "Copiado $($Row.AssetID) -> $DestinationFile" -ForegroundColor Green
        $Copied++
    }
    catch {
        Write-Warning "Error con $($Row.AssetID): $($_.Exception.Message)"
        $Errors++
    }
}

Write-Host ""
Write-Host "Proceso terminado." -ForegroundColor Cyan
Write-Host "Copiados: $Copied"
Write-Host "Omitidos: $Skipped"
Write-Host "Errores: $Errors"
Write-Host ""
Write-Host "Los originales permanecen intactos en 00-inbox."
