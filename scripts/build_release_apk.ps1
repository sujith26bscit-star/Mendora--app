$ErrorActionPreference = "Stop"

Write-Host "Checking Flutter installation..."
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    Write-Error "Flutter SDK is not installed or not in PATH."
    exit 1
}

Write-Host "Fetching dependencies..."
flutter pub get

Write-Host "Running tests..."
flutter test

Write-Host "Building Android release APK..."
flutter build apk --release

$apkPath = "build\app\outputs\flutter-apk\app-release.apk"
if (Test-Path $apkPath) {
    Write-Host "Release APK built successfully at: $apkPath"
    if (Get-Command adb -ErrorAction SilentlyContinue) {
        Write-Host "Installing APK on connected device..."
        adb install -r $apkPath
    } else {
        Write-Host "ADB not found in PATH. Install manually via: adb install -r $apkPath"
    }
} else {
    Write-Error "APK not found at $apkPath"
    exit 1
}
