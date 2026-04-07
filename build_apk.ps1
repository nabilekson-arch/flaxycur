Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    Write-Error "Java 17 is not installed or not in PATH. Install JDK 17 first."
}

if (-not (Test-Path ".\gradlew.bat")) {
    if (-not (Get-Command gradle -ErrorAction SilentlyContinue)) {
        Write-Error "Gradle is not installed and gradlew is missing. Install Gradle, then run again."
    }
    gradle wrapper
}

.\gradlew.bat assembleDebug

Write-Host ""
Write-Host "APK generated at: app\build\outputs\apk\debug\app-debug.apk"
