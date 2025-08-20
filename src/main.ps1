# start webserver
$scriptPath = Join-Path -Path $PSScriptRoot -ChildPath "\webserver\index.js" -Resolve

Start-Process -FilePath "node.exe" -ArgumentList $scriptPath -NoNewWindow

# start studio
$scriptPath = Join-Path -Path $PSScriptRoot -ChildPath "\studio-runner\main.ps1" -Resolve

& $scriptPath
