# Flutter SDK Setup (Windows)

Your Flutter SDK is located at: `C:\Agrigo\SDK\flutter_windows_3.44.0-stable`

Follow these PowerShell commands to set up the SDK for the current session and permanently.

## Temporary (current PowerShell session)

```powershell
$env:FLUTTER_ROOT = 'C:\Agrigo\SDK\flutter_windows_3.44.0-stable'
$env:PATH = "$env:FLUTTER_ROOT\bin;" + $env:PATH
flutter doctor
```

## Permanent (system/user) — PowerShell (run as Administrator for system-level)

```powershell
setx FLUTTER_ROOT "C:\Agrigo\SDK\flutter_windows_3.44.0-stable" /M
setx PATH "%PATH%;C:\Agrigo\SDK\flutter_windows_3.44.0-stable\bin" /M
# Restart terminal (or Windows) after setx
```

## Verify

```powershell
flutter doctor -v
flutter pub upgrade
flutter pub get
```

## VS Code
- I added `.vscode/settings.json` pointing `dart.flutterSdkPath` to your SDK.
- Restart VS Code so the Dart/Flutter extensions pick up the path.

If you want, I can run `flutter doctor` here in the workspace terminal to confirm environment once you allow me to run terminal commands.

## Code to clone the repository

```powershell
git clone https://github.com/basetishopapp/AgriGo-V1.git
```
