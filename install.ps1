<#
  Installs the Cobalt skin into a Thunderbird profile.
  Usage:  .\install.ps1 -Profile "$env:APPDATA\Thunderbird\Profiles\<your-profile>"
          .\install.ps1 -Profile <path> -Uninstall
  Close Thunderbird first.
#>
param(
  [Parameter(Mandatory)] [string]$Profile,
  [switch]$Uninstall
)
$ErrorActionPreference = 'Stop'
if (Get-Process thunderbird -ErrorAction SilentlyContinue) { throw "Close Thunderbird first." }
if (-not (Test-Path (Join-Path $Profile 'prefs.js'))) { throw "Not a Thunderbird profile: $Profile" }

$chrome = Join-Path $Profile 'chrome'
$src    = Join-Path $PSScriptRoot 'chrome'
$userJs = Join-Path $Profile 'user.js'
$pref   = 'user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);'

if ($Uninstall) {
  foreach ($f in 'userChrome.css','userContent.css') {
    $bak = Join-Path $chrome "$f.bak"
    $cur = Join-Path $chrome $f
    if (Test-Path $bak) { Move-Item $bak $cur -Force } elseif (Test-Path $cur) { Remove-Item $cur }
  }
  Write-Host "Skin removed."; return
}

New-Item -ItemType Directory -Force $chrome | Out-Null
foreach ($f in 'userChrome.css','userContent.css') {
  $dst = Join-Path $chrome $f
  if ((Test-Path $dst) -and -not (Test-Path "$dst.bak")) { Copy-Item $dst "$dst.bak" }
  Copy-Item (Join-Path $src $f) $dst -Force
}
if (-not (Test-Path $userJs) -or -not (Select-String -Path $userJs -SimpleMatch 'legacyUserProfileCustomizations' -Quiet)) {
  Add-Content $userJs $pref
}
Write-Host "Installed to $chrome. Start Thunderbird."
