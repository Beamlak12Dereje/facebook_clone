# PowerShell script to get SHA-1 fingerprint
Write-Host "Getting SHA-1 fingerprint for debug keystore..." -ForegroundColor Green
Write-Host ""

# Function to find keytool
function Find-Keytool {
    # Check if keytool is in PATH
    $keytool = Get-Command keytool -ErrorAction SilentlyContinue
    if ($keytool) {
        return $keytool.Source
    }
    
    # Check common Java installation paths
    $javaPaths = @(
        "C:\Program Files\Java\jdk*\bin\keytool.exe",
        "C:\Program Files\Java\jre*\bin\keytool.exe",
        "C:\Program Files (x86)\Java\jdk*\bin\keytool.exe",
        "C:\Program Files (x86)\Java\jre*\bin\keytool.exe",
        "$env:LOCALAPPDATA\Android\Sdk\jre\bin\keytool.exe"
    )
    
    foreach ($path in $javaPaths) {
        $found = Get-ChildItem -Path $path -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($found) {
            return $found.FullName
        }
    }
    
    return $null
}

# Find keytool
$keytoolPath = Find-Keytool

if (-not $keytoolPath) {
    Write-Host "keytool not found. Please install Java JDK or use Android Studio." -ForegroundColor Red
    Write-Host "Alternative: Run this command in your project directory:" -ForegroundColor Yellow
    Write-Host "cd android && ./gradlew signingReport" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Using keytool at: $keytoolPath" -ForegroundColor Cyan
Write-Host ""

# Run keytool command
$keystorePath = "$env:USERPROFILE\.android\debug.keystore"

if (-not (Test-Path $keystorePath)) {
    Write-Host "Debug keystore not found at: $keystorePath" -ForegroundColor Red
    Write-Host "Please run your Flutter app once to generate the debug keystore." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

try {
    & $keytoolPath -list -v -keystore $keystorePath -alias androiddebugkey -storepass android -keypass android
    
    Write-Host ""
    Write-Host "Copy the SHA1 fingerprint above and add it to your Google Cloud Console OAuth configuration." -ForegroundColor Green
    Write-Host "Package name should be: com.example.app" -ForegroundColor Yellow
} catch {
    Write-Host "Error running keytool: $_" -ForegroundColor Red
}

Write-Host ""
Read-Host "Press Enter to exit"