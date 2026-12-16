$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.54.0/mongodb-compass-1.54.0-win32-x64.msi'
$checksum64 = 'dba7c98e412bbec4656d71112cf1341957b9611cca96823e2e92c2cd9c2f615e'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
