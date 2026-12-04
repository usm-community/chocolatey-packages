$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'OpenCode*'
  fileType       = 'EXE'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    # The UninstallString is a quoted path plus arguments (e.g. "...\Uninstall OpenCode.exe" /currentuser), so split them
    if ($_.UninstallString -match '^"([^"]+)"\s*(.*)$') {
      $packageArgs['file'] = $Matches[1]
      $packageArgs['silentArgs'] = "$($Matches[2]) /S".Trim()
    } else {
      $packageArgs['file'] = "$($_.UninstallString)"
    }
    Uninstall-ChocolateyPackage @packageArgs
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$($packageArgs['packageName']) has already been uninstalled by other means."
} elseif ($key.Count -gt 1) {
  Write-Warning "$($key.Count) matches found!"
  Write-Warning "To prevent accidental data loss, no programs will be uninstalled."
  Write-Warning "Please alert package maintainer the following keys were matched:"
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}