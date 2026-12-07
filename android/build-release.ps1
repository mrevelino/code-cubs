# Builds the signed .aab file you upload to Google Play.
# Before each new upload, raise versionCode in app\build.gradle (1, 2, 3...).
Set-Location $PSScriptRoot
. .\tools-env.ps1
if (-not (Test-Path keystore.properties)) { throw 'Run make-upload-key.ps1 first.' }
.\gradlew.bat bundleRelease
if ($LASTEXITCODE -ne 0) { Write-Host 'Build failed. See the messages above.' -ForegroundColor Red; exit 1 }
Copy-Item app\build\outputs\bundle\release\app-release.aab ..\..\CodeCubs-release.aab -Force
Write-Host 'Made CodeCubs-release.aab. Upload this file to Google Play.' -ForegroundColor Green
