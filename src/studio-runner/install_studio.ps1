$studioPath = Join-Path $PSScriptRoot "\RobloxStudio.exe"
$downloadUrl = "https://setup.rbxcdn.com/RobloxStudioLauncherBeta.exe"

if (!(Test-Path $studioPath)) {
  Write-Output "Downloading Roblox Studio..."
  Invoke-WebRequest -Uri $downloadUrl -OutFile $studioPath
}

taskkill /f /im "RobloxStudioBeta.exe"
Start-Sleep -Seconds 2

Start-Process $studioPath

Do {
  $status = Get-Process -Name "RobloxStudioBeta" -ErrorAction SilentlyContinue

  if ($null -eq $status) {
    Write-Host "Roblox Studio is not installed yet. Waiting 5 seconds..."
    Start-Sleep -Seconds 5
  }
} Until ($null -ne $status)

Start-Sleep -Seconds 15

# Requires admin perms
$process = Get-Process -Name RobloxStudioBeta -FileVersionInfo
$filePath = Join-Path $PSScriptRoot 'roblox-path.txt'
Write-Output $process.FileName > $filePath

taskkill /f /im "RobloxStudioBeta.exe"

Write-Output "Roblox Studio is installed."
