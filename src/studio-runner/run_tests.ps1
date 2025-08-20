Write-Output "Running tests..."

#* Install the test runner plugin
$pluginsDir = $env:LOCALAPPDATA + '\Roblox\Plugins'

mkdir $pluginsDir -ErrorAction SilentlyContinue

Copy-Item -Path "$PSScriptRoot\run-in-roblox.lua" -Destination "$pluginsDir\container-test-runner.lua" -Force

#* Start studio process
$robloxStudioFilename = Get-Content -Path "$PSScriptRoot\roblox-path.txt" -Raw
$placePath = Join-Path -Path $PSScriptRoot -ChildPath 'place.rbxlx'

Start-Sleep -Seconds 2
& $robloxStudioFilename.Trim() $placePath
