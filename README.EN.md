# EcoBogotá App

[Versión en español](./README.md)

EcoBogotá mobile app for Android and iOS: classify waste and use the service from the phone. The backend is [eco-bogota-api](https://github.com/FraVelz/eco-bogota-api). The site is [eco-bogota-web](https://github.com/FraVelz/eco-bogota-web).

| | |
| --- | --- |
| Autor | [Fravelz](https://github.com/FraVelz) |
| Licencia | This repository does not include a license file. |

## Stack

- Flutter, Dart
- Maps with flutter_map

## Base layout

Repository skeleton. Inner files change; these pieces stay.

```text
lib/          application
  screens/    screens
  data/       data
  services/   services
android/      Android project
ios/          iOS project
test/         tests
```

## Run

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=https://your-api.example/api/v1
```

`.env.example` is only a reference: the API URL is passed with `--dart-define`.
