# manibo_mobprog

# Lab Activity 0B: Discussion

## 1. What was my experience creating and running my first Flutter application?

Creating my first Flutter application with `flutter create` and running it with `flutter run` was a smooth introduction to cross-platform mobile development. Coming from web development with HTML, CSS, JavaScript, and PHP, I found the widget-based structure similar to component thinking, so it felt familiar. Seeing the default counter app appear on a device and update instantly with hot reload made the edit-and-test cycle fast and approachable.

## 2. What challenges did I encounter with dependencies, SDK configuration, or device selection?

My first challenge was SDK configuration, because Flutter could not find the Android SDK until I installed the command-line tools, set the SDK path, and accepted the Android licenses. I also had a dependency issue, since the app would not build after I added a package to `pubspec.yaml` until I ran `flutter pub get`. For device selection, no device was detected at first, so I had to start an Android emulator or enable USB debugging on a physical phone and then choose the target with `flutter devices` and `flutter run -d <device_id>`.

## 3. What errors did I encounter, and how did I troubleshoot them?

I saw errors such as "Unable to locate Android SDK," "Android license status unknown," and "No connected devices," and I resolved them by setting the SDK path, running `flutter doctor --android-licenses`, and launching an emulator. When packages could not be found, I ran `flutter pub get`, and when the build behaved strangely, I used `flutter clean` and ran the app again. My most useful troubleshooting tool was `flutter doctor -v`, because it pointed out each missing component step by step.

## 4. What did I learn about executing Flutter applications?

I learned that `flutter doctor` is the best first step for any environment problem and that Flutter needs a target device, such as an emulator, a physical phone, or a browser, before it can run an app. I also learned that `pubspec.yaml` manages dependencies and assets, that hot reload keeps the app state while hot restart resets it, and that reading the first failing line of an error message usually reveals the real cause.

## 5. What best practices can I apply in future mobile development?

In future projects, I will run `flutter doctor` after every installation or update, keep Flutter, Dart, and package versions consistent, and commit both `pubspec.yaml` and `pubspec.lock` to version control. I will test on both an emulator and a real device, use `flutter analyze` and `flutter test` regularly to catch problems early, and organize my code into reusable widgets and separate files as the project grows. I will also try `flutter clean` before assuming that my code is the source of a strange build problem.

## How I verified the application was working

I confirmed that the application worked by running `flutter doctor` with no reported issues, launching the app with `flutter run`, and checking that the interface displayed correctly. I also tapped the counter button to make sure the value updated and used hot reload to confirm that my code changes appeared without errors.