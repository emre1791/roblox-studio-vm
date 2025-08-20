function Start-Script {
  param (
    $ScriptName
  )

  $scriptPath = Join-Path -Path $PSScriptRoot -ChildPath $ScriptName -Resolve
  
  Start-Process -FilePath 'powershell.exe' -ArgumentList "-File $scriptPath" -NoNewWindow -Wait
}

Start-Script "install_studio.ps1"
Start-Script "studio_auth.ps1"
Start-Script "download_artifact.ps1"
Start-Script "run_tests.ps1"
