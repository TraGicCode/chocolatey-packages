$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.53.4/mongodb-compass-1.53.4-win32-x64.msi'
$checksum64 = 'a7df81e8b32c29b5fda326d6032e2a2e0062e8510d8eb6e51844cda6008b3be0'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
