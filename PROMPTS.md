# AI usage log

Tool: Claude. This file lists every prompt I sent, in order, exactly as I typed or pasted it. I have also pasted Terminal outputs where I was having problems. 

# Part 1: Planning and first build
*Attached:* `Assessment_Brief.pdf`

> guide me complete this with full detailed instruction

# Part 2: Project setup
Pasted `flutter analyze` output. 
*Full pasted text*
```
PS C:\Users\abony\Downloads\notice_101> flutter analyze
Analyzing notice_101...

   info - 'package:flutter/material.dart' is deprecated and shouldn't be used. Use
          package:material_ui/material_ui.dart instead. This feature was deprecated
          after v3.47.0-0.0.pre. Try replacing the use of the deprecated member
          with the replacement - lib\core\theme.dart:1:1 - deprecated_member_use
   info - 'package:flutter/material.dart' is deprecated and shouldn't be used. Use
          package:material_ui/material_ui.dart instead. This feature was deprecated
          after v3.47.0-0.0.pre. Try replacing the use of the deprecated member
          with the replacement -
          lib\features\notices\presentation\notices_screen.dart:3:1 -
          deprecated_member_use
   info - 'package:flutter/material.dart' is deprecated and shouldn't be used. Use
          package:material_ui/material_ui.dart instead. This feature was deprecated
          after v3.47.0-0.0.pre. Try replacing the use of the deprecated member
          with the replacement - lib\features\notices\presentation\widgets.dart:2:1
          - deprecated_member_use
   info - 'package:flutter/material.dart' is deprecated and shouldn't be used. Use
          package:material_ui/material_ui.dart instead. This feature was deprecated
          after v3.47.0-0.0.pre. Try replacing the use of the deprecated member
          with the replacement - lib\main.dart:2:1 - deprecated_member_use

4 issues found. (ran in 11.8s)
PS C:\Users\abony\Downloads\notice_101>
```
# Part 3: Running on a device
Pasted `flutter devices` output (phone not detected).
*Full pasted text*

```
PS C:\Users\abony\Downloads\notice_101> flutter devices
Found 3 connected devices:
  Windows (desktop) • windows • windows-x64    • Microsoft Windows [Version
  10.0.22621.3296]
  Chrome (web)      • chrome  • web-javascript • Google Chrome 148.0.7778.179
  Edge (web)        • edge    • web-javascript • Microsoft Edge 158.0.4370.61

Run "flutter emulators" to list and start any available device emulators.

If you expected another device to be detected, please run "flutter doctor" to
diagnose potential issues. You may also try increasing the time to wait for
connected devices with the "--device-timeout" flag. Visit
https://flutter.dev/setup/ for troubleshooting tips.
PS C:\Users\abony\Downloads\notice_101>
```
### More
Pasted `flutter devices` and `flutter doctor -v` output (Android SDK missing)
*Full pasted text*

```
PS C:\Users\abony\Downloads\notice_101> flutter devices
Found 3 connected devices:
  Windows (desktop) • windows • windows-x64    • Microsoft Windows [Version
  10.0.22621.3296]
  Chrome (web)      • chrome  • web-javascript • Google Chrome 148.0.7778.179
  Edge (web)        • edge    • web-javascript • Microsoft Edge 158.0.4370.61

Run "flutter emulators" to list and start any available device emulators.

If you expected another device to be detected, please run "flutter doctor" to
diagnose potential issues. You may also try increasing the time to wait for
connected devices with the "--device-timeout" flag. Visit
https://flutter.dev/setup/ for troubleshooting tips.
PS C:\Users\abony\Downloads\notice_101> flutter doctor -v
[✓] Flutter (Channel stable, 3.50.2, on Microsoft Windows [Version
    10.0.22621.3296], locale en-US) [257ms]
    • Flutter version 3.50.2 on channel stable at C:\Users\abony\flutter
    • Upstream repository https://github.com/flutter/flutter.git
    • Framework revision 7ba05ddf9b (4 days ago), 2026-12-04 15:16:04 -0800
    • Engine revision 243fd89367
    • Dart version 3.14.2
    • DevTools version 2.61.0
    • Feature flags: enable-web, enable-linux-desktop, enable-macos-desktop,
      enable-windows-desktop, enable-android, enable-ios, cli-animations,
      enable-native-assets, enable-record-use, enable-swift-package-manager,
      omit-legacy-version-file, enable-lldb-debugging, enable-uiscene-migration

[✓] Windows Version (11 Home 64-bit, 22H2, 2009) [1,065ms]

[✗] Android toolchain - develop for Android devices [33ms]
    ✗ Unable to locate Android SDK.
      Install Android Studio from: https://developer.android.com/studio/index.html
      On first launch it will assist you in installing the Android SDK components.
      (or visit https://flutter.dev/to/windows-android-setup for detailed
      instructions).
      If the Android SDK has been installed to a custom location, please use
      `flutter config --android-sdk` to update to that location.


[✓] Chrome - develop for the web [13ms]
    • Chrome at C:\Program Files\Google\Chrome\Application\chrome.exe

[✗] Visual Studio - develop Windows apps [12ms]
    ✗ Visual Studio not installed; this is necessary to develop Windows apps.
      Download at https://visualstudio.microsoft.com/downloads/.
      Please install the "Desktop development with C++" workload, including all of
      its default components

[✓] Connected device (3 available) [148ms]
    • Windows (desktop) • windows • windows-x64    • Microsoft Windows [Version
      10.0.22621.3296]
    • Chrome (web)      • chrome  • web-javascript • Google Chrome 148.0.7778.179
    • Edge (web)        • edge    • web-javascript • Microsoft Edge 158.0.4370.61

[✓] Network resources [1,227ms]
    • All expected network resources are available.

! Doctor found issues in 2 categories. i got this, how about i try the emulator.
```
### More
Pasted terminal output (Android build failed because the NDK could not be installed).
*Full pasted text*

```
PS C:\Users\abony\Downloads\notice_101> flutter run
[1/3] Android SDK
  ├─ [1/6] android-arm-profile/windows-x64                       (1.9MB in 0.7s)
  ├─ [2/6] android-arm-release/windows-x64                       (1.6MB in 0.5s)
  ├─ [3/6] android-arm64-profile/windows-x64                     (2.1MB in 0.8s)
  ├─ [4/6] android-arm64-release/windows-x64                     (1.8MB in 0.7s)
  ├─ [5/6] android-x64-profile/windows-x64                       (2.1MB in 0.6s)
  └─ [6/6] android-x64-release/windows-x64                       (1.8MB in 0.5s)
Launching lib\main.dart on Pixel 10 in debug mode...
WARNING: The SDK Manager CLI tool (sdkmanager) is deprecated. Android CLI will be used instead.
The 'android' binary can also be found in the cmdline-tools directory, and 'android sdk' is the replacement for 'sdkmanager'.
To learn more about the Android CLI and how to use it, see the documentation (https://d.android.com/tools/agents/android-cli)

Tip: For the best experience using Android CLI with agents, we strongly recommend running android init to install the necessary skills and resources.

Downloading Android CLI...
Unpacking embedded installation...

Terms of Service and License Agreement for the Android Software Development Kit

https://developer.android.com/studio/terms

Google collects usage data for the Android CLI, such as commands, sub-commands, and flags used. This data does not include custom parameters or identifiable information. This information helps improve the tool and is collected in accordance with Google's Privacy Policy.

https://policies.google.com/privacy

Disable Android CLI metrics collection by using the --no-metrics flag.

Tip: For the best experience using Android CLI with agents, we strongly recommend running android init to install the necessary skills and resources.
Package ndk not found.
Package 28.2.13676358 not found.

FAILURE: Build failed with an exception.

* Where:
Build file 'C:\Users\abony\Downloads\notice_101\android\build.gradle.kts' line: 19

* What went wrong:
A problem occurred configuring project ':app'.
> Android sdkmanager did not install NDK 28.2.13676358 into C:\Users\abony\AppData\Local\Android\sdk.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 5m 11s
Running Gradle task 'assembleDebug'...                            312.2s
Error: Gradle task assembleDebug failed with exit code 1
PS C:\Users\abony\Downloads\notice_101> flutter run
Launching lib\main.dart on Pixel 10 in debug mode...
WARNING: The SDK Manager CLI tool (sdkmanager) is deprecated. Android CLI will be used instead.
The 'android' binary can also be found in the cmdline-tools directory, and 'android sdk' is the replacement for 'sdkmanager'.
To learn more about the Android CLI and how to use it, see the documentation (https://d.android.com/tools/agents/android-cli)

Tip: For the best experience using Android CLI with agents, we strongly recommend running android init to install the necessary skills and resources.

Package ndk not found.
Package 28.2.13676358 not found.

FAILURE: Build failed with an exception.

* Where:
Build file 'C:\Users\abony\Downloads\notice_101\android\build.gradle.kts' line: 19

* What went wrong:
A problem occurred configuring project ':app'.
> Android sdkmanager did not install NDK 28.2.13676358 into C:\Users\abony\AppData\Local\Android\sdk.

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights from a Build Scan (powered by Develocity).
> Get more help at https://help.gradle.org.

BUILD FAILED in 9s
Running Gradle task 'assembleDebug'...                              9.4s
Err
```

# Part 4: Testing and screenshots
what should i take ss and screen record
