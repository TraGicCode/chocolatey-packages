$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.54.0/mongodb-compass-isolated-1.54.0-win32-x64.msi'
$checksum64 = '7121dca1b5b5dfab4abff8dc91986dd9cd14a52714c554a3115bab516fcb1c78'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
