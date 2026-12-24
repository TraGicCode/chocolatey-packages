$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.55.0/mongodb-compass-isolated-1.55.0-win32-x64.msi'
$checksum64 = 'dc501ba026a99344ec3286e1a0d6e98779351d5345b289b58804ebe5afab47fa'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
