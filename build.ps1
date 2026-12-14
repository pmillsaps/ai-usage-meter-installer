<#
.SYNOPSIS
  Builds the AI Usage Meter installer and update packages into .\Releases.
.EXAMPLE
  ./build.ps1 -Version 1.2.0 -Source ..\AU_Usage_Meter
#>
param(
    [Parameter(Mandatory)][ValidatePattern('^\d+\.\d+\.\d+$')][string]$Version,
    # A checkout of https://github.com/pmillsaps/ai-usage-meter
    [string]$Source = "$PSScriptRoot/source",
    # Fetch the previous release first, so a small delta update can be made from it.
    [switch]$Delta
)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$Source = (Resolve-Path $Source).Path
Push-Location $PSScriptRoot
try {
    foreach ($dir in 'build', 'Releases') { if (Test-Path $dir) { Remove-Item $dir -Recurse -Force } }
    dotnet tool restore
    dotnet test "$Source/tests/UsageMeter.Tests"

    # Self-contained, so nobody has to install .NET first.
    dotnet publish "$Source/src/UsageMeter.App" -c Release -r win-x64 --self-contained -o build "-p:Version=$Version"

    if ($Delta) { dotnet vpk download github --repoUrl https://github.com/pmillsaps/ai-usage-meter-installer }

    dotnet vpk pack --packId AIUsageMeter --packVersion $Version --packDir build --mainExe AIUsageMeter.exe `
        --packTitle 'AI Usage Meter' --packAuthors pmillsaps --icon "$Source/src/UsageMeter.App/app.ico" --shortcuts StartMenuRoot
}
finally { Pop-Location }
