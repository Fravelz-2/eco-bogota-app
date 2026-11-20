# problems-search — eco-bogota-app

Auditoría rápida de **esta** app Flutter (la raíz es el proyecto; no hay carpeta `app/` dentro). **No** commitear ni corregir salvo que el usuario lo pida. Informe en **español**, con ruta y una línea de arreglo por hallazgo.

## Qué correr

Desde la raíz del repo:

```bash
flutter analyze
flutter test
```

Si analyze o los tests fallan, el informe empieza por esa salida.

## Qué revisar en el código

| Nivel | Qué buscar |
|---|---|
| **P0** | Secretos en el repo: API keys, tokens, `.env` trackeado. Credenciales escritas en `lib/config` o `lib/services` en lugar de `flutter_secure_storage` |
| **P1** | `flutter analyze` con issues. Tests rotos en `test/` (`auth_repository_test`, `points_repository_test`, `education_repository_test`, `api_config_test`). Repositorios en `lib/repositories` que llaman mocks cuando la pantalla ya debería usar la API |
| **P2** | Imports rotos. Pantallas en `lib/screens` o widgets en `lib/widgets` de más de ~200 líneas que mezclan UI y red. Permisos de ubicación (`geolocator`) o cámara (`image_picker`) pedidos sin manejo si el usuario los niega |
| **P3** | Nombres mezclados sin criterio, código muerto en `lib/data`, comentarios que solo repiten el código |

## Informe

Agrupa P0 → P3. Si un nivel está limpio, dilo en una línea. No redirijas a otro comando: este es el diagnóstico.
