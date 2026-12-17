$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.54.1/mongodb-compass-1.54.1-win32-x64.msi'
$checksum64 = '7d74f2791bad6386ab70ac870231edbcd1612c7c98e5c7988f89fb06cf7cdea8'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
