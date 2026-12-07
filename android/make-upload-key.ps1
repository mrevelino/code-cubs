# Creates your Play Store upload key. Run it ONCE, then back up the two files it makes.
# Keytool asks you to choose a password. Nobody else ever sees it.
Set-Location $PSScriptRoot
. .\tools-env.ps1
if (Test-Path upload-key.jks) { Write-Host 'upload-key.jks already exists. Keep using it; do not make a new one.' -ForegroundColor Yellow; exit 1 }
& "$env:JAVA_HOME\bin\keytool.exe" -genkeypair -v -keystore upload-key.jks -storetype PKCS12 -alias upload -keyalg RSA -keysize 2048 -validity 10000
if ($LASTEXITCODE -ne 0) { Write-Host 'The key was not made.' -ForegroundColor Red; exit 1 }
$p = Read-Host 'Type the same password again so the build can use it' -AsSecureString
$plain = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($p))
"storeFile=upload-key.jks`nstorePassword=$plain`nkeyAlias=upload`nkeyPassword=$plain" | Set-Content -Encoding ascii keystore.properties
Write-Host ''
Write-Host 'Done. Back up upload-key.jks and keystore.properties somewhere safe (not GitHub).' -ForegroundColor Green
