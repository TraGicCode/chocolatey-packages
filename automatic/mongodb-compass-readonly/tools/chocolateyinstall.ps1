$ErrorActionPreference = 'Stop'

$url64bit   = 'https://github.com/mongodb-js/compass/releases/download/v1.55.0/mongodb-compass-readonly-1.55.0-win32-x64.msi'
$checksum64 = '2369af5f4da314ee4a5da8343e257bf40d4843599aa2cd9533d8026060488816'


$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'MSI'
  url64bit       = $url64bit
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/qn /norestart'
}

Install-ChocolateyPackage @packageArgs
