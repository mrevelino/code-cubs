# Builds an APK you can copy to a tablet and install, for testing.
Set-Location $PSScriptRoot
. .\tools-env.ps1
.\gradlew.bat assembleDebug
if ($LASTEXITCODE -ne 0) { Write-Host 'Build failed. See the messages above.' -ForegroundColor Red; exit 1 }
Copy-Item app\build\outputs\apk\debug\app-debug.apk ..\..\CodeCubs-test.apk -Force
Write-Host 'Made CodeCubs-test.apk' -ForegroundColor Green
