$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.54.1/mongodb-compass-readonly-1.54.1-win32-x64.msi'
$checksum64 = 'c46b5f51cc005e3ab0848070479cf03553469a204fc40b88513eac70c8e7a0f6'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
