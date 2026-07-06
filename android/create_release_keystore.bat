@echo off
setlocal

set KEYSTORE=app\upload-keystore.jks
set KEYPROPS=key.properties

if exist "%KEYSTORE%" (
  echo Keystore already exists: %KEYSTORE%
  exit /b 0
)

echo Creating release keystore for Task App...
echo You will be asked for a password. Use the same password for both prompts.
echo.

keytool -genkeypair -v -storetype PKCS12 -keystore "%KEYSTORE%" -alias upload -keyalg RSA -keysize 2048 -validity 10000

if errorlevel 1 (
  echo Failed to create keystore.
  exit /b 1
)

if not exist "%KEYPROPS%" (
  (
    echo storePassword=YOUR_STORE_PASSWORD
    echo keyPassword=YOUR_KEY_PASSWORD
    echo keyAlias=upload
    echo storeFile=upload-keystore.jks
  ) > "%KEYPROPS%"
  echo.
  echo Created %KEYPROPS% - replace YOUR_STORE_PASSWORD and YOUR_KEY_PASSWORD with your keystore passwords.
)

echo.
echo Done. Build a signed release APK with:
echo   flutter build apk --release
echo.
echo Install on phone:
echo   build\app\outputs\flutter-apk\app-release.apk
