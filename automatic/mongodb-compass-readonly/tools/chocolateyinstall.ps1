$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.54.0/mongodb-compass-readonly-1.54.0-win32-x64.msi'
$checksum64 = 'c6b217f7743a1e3b881e06132f6072e3f365ae84a432ca92cf763f07a32e79ce'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
