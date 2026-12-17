$items = @(
    @{ src = "nvim";      dst = "$HOME\appdata\local\nvim"; isfolder = $true }
    @{ src = "gitconfig"; dst = "$HOME\.gitconfig";       isFolder = $false }
)

Write-Host "=======================Folder======================" -ForegroundColor Cyan
foreach ($item in $Items | Where-Object { $_.isFolder }) {
    $src = Join-Path $PSScriptRoot $item.src
    $dst = $item.dst

    if (-not (Test-Path $src)) {
        Write-Host "[SKIP] Source not found: '$src'" -ForegroundColor Yellow
        continue
    }

    if (Test-Path $dst) {
        Write-Host "[CLEAN] Removing existing folder: '$dst'" -ForegroundColor DarkGray
        Remove-Item -Path $dst -Recurse -Force
    } else {
        $parent = Split-Path -Path $dst -Parent
        if ($parent -and -not (Test-Path $parent)) {
            Write-Host "[MKDIR] Creating parent directory: '$parent'" -ForegroundColor DarkGray
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
    }

    Copy-Item -Path $src -Destination $dst -Recurse -Force
    Write-Host "[COPY] '$src' -> '$dst'" -ForegroundColor Green
}

Write-Host "`n=======================File======================" -ForegroundColor Cyan
foreach ($item in $Items | Where-Object { -not $_.isFolder }) {
    $src = Join-Path $PSScriptRoot $item.src
    $dst = $item.dst

    if (-not (Test-Path $src)) {
        Write-Host "[SKIP] Source not found: '$src'" -ForegroundColor Yellow
        continue
    }

    $parent = Split-Path -Path $dst -Parent
    if ($parent -and -not (Test-Path $parent)) {
        Write-Host "[MKDIR] Creating parent directory: '$parent'" -ForegroundColor DarkGray
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    Copy-Item -Path $src -Destination $dst -Force
    Write-Host "[COPY] '$src' -> '$dst'" -ForegroundColor Green
}
