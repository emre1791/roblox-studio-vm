$downloadURL = $env:ARTIFACT_DOWNLOAD_URL
$dest = Join-Path -Path $PSScriptRoot -ChildPath 'place.rbxlx'

if (!$downloadURL) {
  # for testing (url may not work)
  $downloadURL = 'https://m.eaksy.com/place.rbxlx'
}

if (!(Test-Path $dest)) {
  Write-Output "Downloading place artifact..."
  Invoke-WebRequest -Uri $downloadUrl -OutFile $dest
}
