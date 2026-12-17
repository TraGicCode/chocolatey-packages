$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.54.1/mongodb-compass-isolated-1.54.1-win32-x64.msi'
$checksum64 = '1f7fb22479a85c2d7bdf6026ff7a0017f8ca50d451cf3f38caacc809c0c55592'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
