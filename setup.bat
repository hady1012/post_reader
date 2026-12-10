@echo off
REM Run once from inside the post_reader folder: adds android/ios/web folders
REM (keeps the existing lib, pubspec and test files) and downloads packages.
call flutter create . --project-name post_reader
call flutter pub get
echo.
echo Android release builds: add the INTERNET permission line to android\app\src\main\AndroidManifest.xml (see README).
echo Done. Run:  flutter run
echo With AI:    flutter run --dart-define=AI_API_KEY=your_key_here
