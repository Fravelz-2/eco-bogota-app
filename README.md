# EcoBogotá App

[English version](./README.EN.md)

App móvil de EcoBogotá para Android e iOS: clasificar residuos y usar el servicio desde el teléfono. El backend es [eco-bogota-api](https://github.com/FraVelz/eco-bogota-api). El sitio está en [eco-bogota-web](https://github.com/FraVelz/eco-bogota-web).

| | |
| --- | --- |
| Autor | [Fravelz](https://github.com/FraVelz) |
| Licencia | No hay archivo de licencia en el repositorio. |

## Tecnologías

- Flutter, Dart
- Mapas con flutter_map

## Estructura base

Esqueleto del repositorio. El contenido interno cambia; estas piezas se mantienen.

```text
lib/          aplicación
  screens/    pantallas
  data/       datos
  services/   servicios
android/      proyecto Android
ios/          proyecto iOS
test/         pruebas
```

## Puesta en marcha

```bash
flutter pub get
flutter run --dart-define=API_BASE_URL=https://tu-api.example/api/v1
```

`.env.example` es solo referencia: la URL de la API entra por `--dart-define`.
