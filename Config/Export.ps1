[CmdletBinding()]
param([switch]$Check, [string]$Preview, [string]$InputRoot)
if (!$InputRoot) { $InputRoot = $PSScriptRoot }
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

# Tools are restored once per user, outside the Unity project.
$cache = Join-Path $env:LOCALAPPDATA 'UFE-Luban'
$assets = Join-Path (Split-Path $PSScriptRoot -Parent) 'Assets\GameConfig'

function Resolve-ArchiveTool($name, $entry, $url, $algorithm, $digest) {
    $target = Join-Path $cache $name
    $tool = Join-Path $target $entry
    if (Test-Path -LiteralPath $tool -PathType Leaf) { return $tool }

    $work = Join-Path $cache ([guid]::NewGuid().ToString('N'))
    $unpack = Join-Path $work 'unpacked'
    $archive = Join-Path $work (Split-Path $url -Leaf)
    [IO.Directory]::CreateDirectory($unpack) | Out-Null
    try {
        Write-Host "Restoring $name from $url"
        & curl.exe --fail --location --silent --show-error --retry 2 --output $archive $url
        if ($LASTEXITCODE -ne 0) { throw "Download failed for $name" }
        if ((Get-FileHash -LiteralPath $archive -Algorithm $algorithm).Hash -ne $digest) {
            throw "Checksum mismatch for $name"
        }
        & tar.exe -xf $archive -C $unpack
        if ($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath (Join-Path $unpack $entry))) {
            throw "Cannot extract $name. Use a Windows tar.exe with 7z support."
        }
        [IO.Directory]::Move($unpack, $target)
        return $tool
    }
    finally {
        Remove-Item -LiteralPath $work -Recurse -Force
    }
}

$dotnet = (Get-Command dotnet.exe -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty Source)
if (!$dotnet -or !((& $dotnet --list-runtimes) -match '^Microsoft\.NETCore\.App 10\.0\.\d+ ')) {
    $dotnet = Resolve-ArchiveTool 'dotnet-10.0.16-win-x64' 'dotnet.exe' 'https://builds.dotnet.microsoft.com/dotnet/Runtime/10.0.16/dotnet-runtime-10.0.16-win-x64.zip' 'SHA512' '49d59abed15d08c1369a9b8b4441dc472ef95a915d38c0c1090d0b2d6b5fa9e430cf4e6a410629afeab54dac4b3b0d102ebcdc07ae3930f5954dcf8fe0c30858'
}
$luban = Resolve-ArchiveTool 'luban-5.2.0' 'Luban\Luban.dll' 'https://github.com/focus-creative-games/luban/releases/download/v5.2.0/Luban.7z' 'SHA256' '7c03de9736c52bc5603b6e6abedb06c5bfae839bdcbac6710867a343e0096b95'

# Never point Luban's output cleanup at a live Assets directory.
$stage = Join-Path $cache ([guid]::NewGuid().ToString('N'))
$code = Join-Path $stage 'Generated'
$data = Join-Path $stage 'Resources\Luban'
[IO.Directory]::CreateDirectory($stage) | Out-Null
Push-Location -LiteralPath $InputRoot
try {
    & $dotnet $luban --conf luban.conf -t client -c cs-simple-json -d json -x "outputCodeDir=$code" -x "outputDataDir=$data"
    if ($LASTEXITCODE -ne 0) { throw "Luban export failed ($LASTEXITCODE)." }
    & $dotnet $luban --conf luban.conf -t models -d json -x "outputDataDir=$data\Models"
    if ($LASTEXITCODE -ne 0) { throw "Luban model export failed ($LASTEXITCODE)." }

    $rules = Get-Content -LiteralPath "$data\tbroundrule.json" -Raw -Encoding UTF8 | ConvertFrom-Json
    if (!$rules) { throw 'RoundRule must contain at least one row.' }
    foreach ($rule in $rules) {
        if ($rule.config_guid -cnotmatch '^[0-9a-f]{32}$' -or !$rule.config_name -or
            $rule.total_rounds -lt 1 -or $rule.timer_seconds -lt 1 -or $rule.timer_speed_percent -lt 1) {
            throw "Invalid RoundRule for '$($rule.config_name)'. Check GUID, name and positive round/timer values."
        }
    }

    # Check the exported root keys and the shared round table before publishing any files.
    $owners = @{}
    $globals = @{}
    foreach ($folder in Get-ChildItem -LiteralPath (Join-Path $InputRoot 'Datas\Models') -Directory) {
        $root = $folder.Name.ToLowerInvariant()
        $path = Join-Path "$data\Models" ("tb" + $root + ".json")
        $rows = Get-Content -LiteralPath $path -Raw -Encoding UTF8 | ConvertFrom-Json
        foreach ($row in $rows) {
            $id = $row.owner
            if ($id -cnotmatch '^[0-9a-f]{32}$' -or $owners.ContainsKey($id) -or !$row.title) {
                throw "Invalid or duplicate owner '$id' in $path"
            }
            $owners[$id] = $root
            if ($root -eq 'globalinfo') { $globals[$id] = $true }
        }
        foreach ($book in Get-ChildItem -LiteralPath $folder.FullName -Filter '*.xlsx' -File) {
            if ($book.Name.StartsWith('~$')) { continue }
            $suffix = if ($book.BaseName -ieq $root) { '' } else { '_' + $book.BaseName.ToLowerInvariant() }
            if (!(Test-Path -LiteralPath (Join-Path "$data\Models" ("tb" + $root + $suffix + ".json")))) {
                throw "Missing output for $($book.Name). Check __models__.xlsx."
            }
        }
    }
    foreach ($rule in $rules) {
        if (!$globals.ContainsKey($rule.config_guid)) { throw "Unknown GlobalInfo $($rule.config_guid)" }
        $globals.Remove($rule.config_guid)
    }
    if ($globals.Count) { throw "Missing RoundRule for $($globals.Keys -join ', ')" }
    if ($Preview) {
        if (Test-Path -LiteralPath $Preview) { throw "Preview path must be new." }
        Copy-Item -LiteralPath $data -Destination $Preview -Recurse
        return
    }
    $changes = @()
    foreach ($dir in @('Generated', 'Resources\Luban')) {
        $src = Join-Path $stage $dir
        $dest = Join-Path $assets $dir
        $pattern = if ($dir -eq 'Generated') { '*.cs' } else { '*.json' }
        $files = @(Get-ChildItem -LiteralPath $src -Recurse -File -Filter $pattern)
        if (!$files.Count) { throw "No output for $dir" }
        if (Test-Path -LiteralPath $dest) {
            foreach ($old in Get-ChildItem -LiteralPath $dest -Recurse -File -Filter $pattern) {
                if (!(Test-Path -LiteralPath ($src + $old.FullName.Substring($dest.Length)))) {
                    throw "Unexpected output file. Review and move or remove it in Unity first: $($old.FullName)"
                }
            }
        }
        foreach ($file in $files) {
            $output = $dest + $file.FullName.Substring($src.Length)
            if (!(Test-Path -LiteralPath $output) -or (Get-FileHash -LiteralPath $output).Hash -ne (Get-FileHash -LiteralPath $file.FullName).Hash) {
                $changes += [pscustomobject]@{ Source = $file.FullName; Output = $output }
            }
        }
    }
    if ($Check -and $changes.Count) {
        throw "Generated files are out of date. Run Config\Export.bat. $($changes.Output -join ', ')"
    }
    foreach ($change in $changes) {
        [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($change.Output)) | Out-Null
        [IO.File]::Copy($change.Source, $change.Output, $true)
        Write-Host "Updated $($change.Output)"
    }
    Write-Host "Luban OK. Round rules: $(@($rules).Count). Changed files: $($changes.Count)."
}
finally {
    Pop-Location
    Remove-Item -LiteralPath $stage -Recurse -Force
}
