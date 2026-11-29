$ErrorActionPreference = 'Stop';
$url = 'http://jeanmarie.biansan.free.fr/telechargement/lazarus/optgeo/3.04/installateuroptgeo_3.04.exe'

$packageArgs = @{
  packageName  = $packageName
  softwareName = 'optgeo*'
  fileType     = 'exe'
  url          = $url
  checksum     = '64e7e0a247362f90b28f047642397eb96189bd56dae335dd0c6ec49d58932a23'
  checksumType = 'sha256'
  silentArgs   = '/VERYSILENT /NORESTART'
}

Install-ChocolateyPackage @packageArgs

Remove-Item -Path "$env:Temp\$packageName" -Recurse -Force

