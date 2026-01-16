@echo off
echo Getting SHA-1 fingerprint for debug keystore...
echo.

REM Try to find keytool in common Java locations
set KEYTOOL_PATH=""

REM Check if keytool is in PATH
where keytool >nul 2>&1
if %errorlevel% == 0 (
    set KEYTOOL_PATH=keytool
    goto :run_keytool
)

REM Check common Java installation paths
if exist "C:\Program Files\Java\jdk*\bin\keytool.exe" (
    for /d %%i in ("C:\Program Files\Java\jdk*") do (
        if exist "%%i\bin\keytool.exe" (
            set KEYTOOL_PATH="%%i\bin\keytool.exe"
            goto :run_keytool
        )
    )
)

if exist "C:\Program Files\Java\jre*\bin\keytool.exe" (
    for /d %%i in ("C:\Program Files\Java\jre*") do (
        if exist "%%i\bin\keytool.exe" (
            set KEYTOOL_PATH="%%i\bin\keytool.exe"
            goto :run_keytool
        )
    )
)

REM Check Android Studio embedded JDK
if exist "%LOCALAPPDATA%\Android\Sdk\jre\bin\keytool.exe" (
    set KEYTOOL_PATH="%LOCALAPPDATA%\Android\Sdk\jre\bin\keytool.exe"
    goto :run_keytool
)

echo keytool not found. Please install Java JDK or use Android Studio.
echo Alternative: Run this command in Android Studio terminal:
echo ./gradlew signingReport
pause
exit /b 1

:run_keytool
echo Using keytool at: %KEYTOOL_PATH%
echo.

%KEYTOOL_PATH% -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android

echo.
echo Copy the SHA1 fingerprint above and add it to your Google Cloud Console OAuth configuration.
echo.
pause