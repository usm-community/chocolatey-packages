$ErrorActionPreference = 'Stop';
$url = 'http://jeanmarie.biansan.free.fr/telechargement/lazarus/optgeo/4.00/installateuroptgeo_4.00.exe'

$packageArgs = @{
  packageName  = $packageName
  softwareName = 'optgeo*'
  fileType     = 'exe'
  url          = $url
  checksum     = '0c55628d2302ba252cf64d585000b924a84a87d19fb389860c9c476c526cb5ec'
  checksumType = 'sha256'
  silentArgs   = '/VERYSILENT /NORESTART'
}

Install-ChocolateyPackage @packageArgs

Remove-Item -Path "$env:Temp\$packageName" -Recurse -Force

