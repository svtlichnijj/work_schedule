## Firebase
### Install Firebase Tools

```shell
npm install -g firebase-tools && \
export PATH="$PATH":"$HOME/.pub-cache/bin"
```
### Login

```shell
firebase login
```

### Config project
1. Install FlutterFire CLI (if not already installed):
    ```shell
    dart pub global activate flutterfire_cli
    ```
2. Run the authorization and configuration command at the root of the Flutter project:
    ```shell
    flutterfire configure
    ```
The CLI will ask for which platforms to generate the configuration (`android`, `ios`, `web`, `macos`) and automatically create an up-to-date `lib/firebase_options.dart`.

## Build
* pre-clear
    ```shell
    flutter clean && flutter pub get
    ```
* build
    ```shell
    dart run build_runner build --force-jit
    ```
* build some folder
    ```shell
    dart run build_runner build --build-filter="lib/features/room/**"
    ```
* ios/macos fixed
  ```shell
  mkdir -p build/ios/SourcePackages/cloud_firestore-6.10.0
  mkdir -p build/macos/SourcePackages/cloud_firestore-6.10.0
  ```

### Packages
* flutter_native_splash:
    ```shell
    dart run flutter_native_splash:create --path=flutter_native_splash.yaml
    ```

