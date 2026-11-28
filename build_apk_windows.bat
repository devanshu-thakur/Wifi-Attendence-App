@echo off
echo Installing Capacitor dependencies...
call npm install
if not exist android (
    echo Creating Android native wrapper...
    call npx cap add android
)
echo Syncing exact HTML/CSS/JS theme into APK...
call npx cap sync android
cd android
echo Building app-debug.apk...
call gradlew.bat assembleDebug
echo.
echo DONE! Your APK is located at:
echo android\app\build\outputs\apk\debug\app-debug.apk
pause
