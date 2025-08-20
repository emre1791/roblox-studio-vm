if (-not (Get-Module -ListAvailable -Name CredentialManager)) {
  Install-PackageProvider NuGet -Force
  Install-Module CredentialManager -Force -AllowClobber
}

Import-Module CredentialManager

function SetVal {
  param (
    $VarName,
    $VarValue
  )

  $key = 'https://www.roblox.com:RobloxStudioAuth' + $VarName
  $value = $VarValue

  $bytes = [System.Text.Encoding]::UTF8.GetBytes($value)
  $value = [System.Text.Encoding]::Unicode.GetString($bytes)

  New-StoredCredential -Target $key -UserName '' -Password $value -Persist Local

  #? UNCOMMENT TO DEBUG
  # $cred = Get-StoredCredential -Target $key -Type Generic -AsCredentialObject
  # $bytes = [System.Text.Encoding]::Unicode.GetBytes($cred.Password)
  # $decoded = [System.Text.Encoding]::UTF8.GetString($bytes)

  # Write-Output $key;
  # Write-Output $cred.Password;
  # Write-Output $decoded;
}

Write-Output 'Setting auth values...'

$cookie = $env:ROBLOX_COOKIE
$userId = $env:ROBLOX_USER_ID

SetVal -VarName '.ROBLOSECURITY' -VarValue $cookie
SetVal -VarName 'userid' -VarValue $userId
SetVal -VarName 'Cookies' -VarValue '.ROBLOSECURITY'
