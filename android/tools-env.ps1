# Points the build at the Java and Android SDK installed for Code Cubs.
$jdk = Get-ChildItem "$env:USERPROFILE\CodeCubsTools" -Directory -Filter 'jdk-17*' | Select-Object -First 1
if (-not $jdk) { throw 'Java 17 not found in %USERPROFILE%\CodeCubsTools' }
$env:JAVA_HOME = $jdk.FullName
$env:ANDROID_HOME = "$env:USERPROFILE\CodeCubsTools\Sdk"
"sdk.dir=$($env:ANDROID_HOME.Replace([string][char]92,'/'))" | Set-Content -Encoding ascii (Join-Path $PSScriptRoot 'local.properties')
# Java needs a short temp path for its local sockets (long paths fail on Windows).
$short = Join-Path $env:USERPROFILE '.codecubs-tmp'
New-Item -ItemType Directory -Force $short | Out-Null
$env:JAVA_TOOL_OPTIONS = "-Djdk.net.unixdomain.tmpdir=$short"
