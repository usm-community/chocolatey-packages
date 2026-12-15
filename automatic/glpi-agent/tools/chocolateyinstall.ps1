$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'msi'
  url64         = 'https://github.com/glpi-project/glpi-agent/releases/download/1.22/GLPI-Agent-1.22-x64.msi'
  checksum64    = 'd8c6dfdd2a6a7a59df0b84ae848300e7602c4bdf8c6cdc30edceefbc6844ba85'
  checksumType64= 'sha256' 
  silentArgs    = '/quiet'
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
