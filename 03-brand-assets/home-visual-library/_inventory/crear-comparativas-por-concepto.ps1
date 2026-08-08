# ============================================================
# HCS Logic — Hojas comparativas por concepto
# ============================================================

Add-Type -AssemblyName System.Drawing

$LibraryRoot = "D:\HCS_Logic\09_Webs\hcs-logic-commercial-website-clean-rebuild\03-brand-assets\home-visual-library"

$Inbox = Join-Path $LibraryRoot "00-inbox"
$CsvPath = Join-Path $LibraryRoot "_inventory\visual-library-inventory-classified-preliminary.csv"
$OutputRoot = Join-Path $LibraryRoot "_comparisons-by-concept"

# Diseño de las hojas
$Columns = 4
$Rows = 5
$ItemsPerSheet = $Columns * $Rows

$CellWidth = 360
$CellHeight = 300
$ThumbnailWidth = 320
$ThumbnailHeight = 220

$HeaderHeight = 95
$Margin = 24

$SheetWidth = ($Columns * $CellWidth) + ($Margin * 2)
$SheetHeight = ($Rows * $CellHeight) + $HeaderHeight + ($Margin * 2)

New-Item -ItemType Directory -Path $OutputRoot -Force | Out-Null

if (-not (Test-Path $CsvPath)) {
    Write-Error "No se encontró el CSV clasificado:"
    Write-Host $CsvPath
    exit 1
}

function Convert-ToSafeName {
    param([string]$Text)

    if ([string]::IsNullOrWhiteSpace($Text)) {
        return "sin-concepto"
    }

    $Safe = $Text.ToLowerInvariant()
    $Safe = $Safe -replace '[áàäâ]', 'a'
    $Safe = $Safe -replace '[éèëê]', 'e'
    $Safe = $Safe -replace '[íìïî]', 'i'
    $Safe = $Safe -replace '[óòöô]', 'o'
    $Safe = $Safe -replace '[úùüû]', 'u'
    $Safe = $Safe -replace 'ñ', 'n'
    $Safe = $Safe -replace '[^a-z0-9]+', '-'
    $Safe = $Safe.Trim('-')

    return $Safe
}

function Get-FittedRectangle {
    param(
        [int]$ImageWidth,
        [int]$ImageHeight,
        [int]$BoxX,
        [int]$BoxY,
        [int]$BoxWidth,
        [int]$BoxHeight
    )

    if ($ImageWidth -le 0 -or $ImageHeight -le 0) {
        return New-Object System.Drawing.Rectangle(
            $BoxX,
            $BoxY,
            $BoxWidth,
            $BoxHeight
        )
    }

    $ImageRatio = $ImageWidth / $ImageHeight
    $BoxRatio = $BoxWidth / $BoxHeight

    if ($ImageRatio -gt $BoxRatio) {
        $Width = $BoxWidth
        $Height = [int]($BoxWidth / $ImageRatio)
    }
    else {
        $Height = $BoxHeight
        $Width = [int]($BoxHeight * $ImageRatio)
    }

    $X = $BoxX + [int](($BoxWidth - $Width) / 2)
    $Y = $BoxY + [int](($BoxHeight - $Height) / 2)

    return New-Object System.Drawing.Rectangle(
        $X,
        $Y,
        $Width,
        $Height
    )
}

$Inventory = Import-Csv $CsvPath

# Excluir registros sin concepto real
$Groups = $Inventory |
    Where-Object {
        -not [string]::IsNullOrWhiteSpace($_.Concept)
    } |
    Group-Object Concept |
    Sort-Object Name

$IndexRows = @()

foreach ($Group in $Groups) {

    $Concept = $Group.Name
    $SafeConcept = Convert-ToSafeName $Concept
    $Items = @($Group.Group | Sort-Object AssetID)

    $ConceptFolder = Join-Path $OutputRoot $SafeConcept
    New-Item -ItemType Directory -Path $ConceptFolder -Force | Out-Null

    $TotalSheets = [Math]::Ceiling($Items.Count / $ItemsPerSheet)

    for ($SheetIndex = 0; $SheetIndex -lt $TotalSheets; $SheetIndex++) {

        $Bitmap = New-Object System.Drawing.Bitmap(
            $SheetWidth,
            $SheetHeight
        )

        $Graphics = [System.Drawing.Graphics]::FromImage($Bitmap)

        $Graphics.SmoothingMode =
            [System.Drawing.Drawing2D.SmoothingMode]::HighQuality

        $Graphics.InterpolationMode =
            [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

        $Graphics.PixelOffsetMode =
            [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality

        $Graphics.Clear(
            [System.Drawing.Color]::FromArgb(247, 243, 236)
        )

        $TitleFont = New-Object System.Drawing.Font(
            "Arial",
            22,
            [System.Drawing.FontStyle]::Bold
        )

        $SubtitleFont = New-Object System.Drawing.Font(
            "Arial",
            10,
            [System.Drawing.FontStyle]::Regular
        )

        $IdFont = New-Object System.Drawing.Font(
            "Arial",
            13,
            [System.Drawing.FontStyle]::Bold
        )

        $NameFont = New-Object System.Drawing.Font(
            "Arial",
            8,
            [System.Drawing.FontStyle]::Regular
        )

        $DarkBrush = New-Object System.Drawing.SolidBrush(
            [System.Drawing.Color]::FromArgb(12, 31, 58)
        )

        $MutedBrush = New-Object System.Drawing.SolidBrush(
            [System.Drawing.Color]::FromArgb(78, 88, 101)
        )

        $AmberBrush = New-Object System.Drawing.SolidBrush(
            [System.Drawing.Color]::FromArgb(138, 98, 21)
        )

        $BorderPen = New-Object System.Drawing.Pen(
            [System.Drawing.Color]::FromArgb(212, 225, 236),
            1
        )

        $SheetNumber = $SheetIndex + 1
        $StartNumber = ($SheetIndex * $ItemsPerSheet) + 1
        $EndNumber = [Math]::Min(
            ($SheetIndex + 1) * $ItemsPerSheet,
            $Items.Count
        )

        $Title = "Concepto: $Concept"

        $Subtitle = "Hoja $SheetNumber de $TotalSheets · " +
                    "Activos $StartNumber-$EndNumber de $($Items.Count)"

        $Graphics.DrawString(
            $Title,
            $TitleFont,
            $DarkBrush,
            $Margin,
            18
        )

        $Graphics.DrawString(
            $Subtitle,
            $SubtitleFont,
            $MutedBrush,
            $Margin,
            56
        )

        for ($Position = 0; $Position -lt $ItemsPerSheet; $Position++) {

            $ItemIndex = ($SheetIndex * $ItemsPerSheet) + $Position

            if ($ItemIndex -ge $Items.Count) {
                break
            }

            $Item = $Items[$ItemIndex]

            $Column = $Position % $Columns
            $RowNumber = [Math]::Floor($Position / $Columns)

            $CellX = $Margin + ($Column * $CellWidth)
            $CellY = $HeaderHeight + $Margin + ($RowNumber * $CellHeight)

            $CardRect = New-Object System.Drawing.Rectangle(
                $CellX + 6,
                $CellY + 6,
                $CellWidth - 12,
                $CellHeight - 12
            )

            $Graphics.FillRectangle(
                [System.Drawing.Brushes]::White,
                $CardRect
            )

            $Graphics.DrawRectangle(
                $BorderPen,
                $CardRect
            )

            $FilePath = Join-Path $Inbox $Item.FileName

            try {
                $Image = [System.Drawing.Image]::FromFile($FilePath)

                $TargetRect = Get-FittedRectangle `
                    -ImageWidth $Image.Width `
                    -ImageHeight $Image.Height `
                    -BoxX ($CellX + 20) `
                    -BoxY ($CellY + 16) `
                    -BoxWidth $ThumbnailWidth `
                    -BoxHeight $ThumbnailHeight

                $Graphics.DrawImage(
                    $Image,
                    $TargetRect
                )

                $Image.Dispose()
            }
            catch {
                $Graphics.DrawString(
                    "No se pudo cargar",
                    $NameFont,
                    [System.Drawing.Brushes]::Red,
                    $CellX + 25,
                    $CellY + 90
                )
            }

            $TextY = $CellY + 240

            $Graphics.DrawString(
                $Item.AssetID,
                $IdFont,
                $AmberBrush,
                $CellX + 18,
                $TextY
            )

            $DisplayName = $Item.FileName

            if ($DisplayName.Length -gt 42) {
                $DisplayName =
                    $DisplayName.Substring(0, 39) + "..."
            }

            $Graphics.DrawString(
                $DisplayName,
                $NameFont,
                $MutedBrush,
                $CellX + 75,
                $TextY + 2
            )

            $Meta = "$($Item.Width)×$($Item.Height) · $($Item.Variant)"

            if ($Meta.Length -gt 55) {
                $Meta = $Meta.Substring(0, 52) + "..."
            }

            $Graphics.DrawString(
                $Meta,
                $NameFont,
                $MutedBrush,
                $CellX + 18,
                $TextY + 24
            )
        }

        $OutputName = if ($TotalSheets -gt 1) {
            "comparison-$SafeConcept-{0:D2}.jpg" -f $SheetNumber
        }
        else {
            "comparison-$SafeConcept.jpg"
        }

        $OutputPath = Join-Path $ConceptFolder $OutputName

        $Bitmap.Save(
            $OutputPath,
            [System.Drawing.Imaging.ImageFormat]::Jpeg
        )

        $IndexRows += [PSCustomObject]@{
            Concept       = $Concept
            SafeConcept   = $SafeConcept
            TotalAssets   = $Items.Count
            SheetNumber   = $SheetNumber
            TotalSheets   = $TotalSheets
            OutputFile    = $OutputPath
            AssetIDs      = (
                $Items[
                    ($SheetIndex * $ItemsPerSheet) ..
                    ([Math]::Min(
                        (($SheetIndex + 1) * $ItemsPerSheet) - 1,
                        $Items.Count - 1
                    ))
                ].AssetID -join ", "
            )
        }

        $Graphics.Dispose()
        $Bitmap.Dispose()

        $TitleFont.Dispose()
        $SubtitleFont.Dispose()
        $IdFont.Dispose()
        $NameFont.Dispose()

        $DarkBrush.Dispose()
        $MutedBrush.Dispose()
        $AmberBrush.Dispose()
        $BorderPen.Dispose()

        Write-Host "Creada: $OutputPath" -ForegroundColor Green
    }
}

# Crear índice general de comparativas
$IndexPath = Join-Path $OutputRoot "comparison-index.csv"

$IndexRows |
    Export-Csv `
        -Path $IndexPath `
        -NoTypeInformation `
        -Encoding UTF8

Write-Host ""
Write-Host "Proceso completado." -ForegroundColor Cyan
Write-Host "Conceptos procesados: $($Groups.Count)"
Write-Host "Índice creado:" -ForegroundColor Yellow
Write-Host $IndexPath
Write-Host ""
Write-Host "Comparativas guardadas en:" -ForegroundColor Yellow
Write-Host $OutputRoot