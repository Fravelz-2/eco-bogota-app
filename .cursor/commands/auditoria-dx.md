# auditoria-dx — eco-bogota-app

analysis_options, pubspec y CI Flutter.

## Comandos

```bash
cd app && flutter analyze
cat analysis_options.yaml pubspec.yaml | head -40
```

## Archivos clave

- `analysis_options.yaml` — `flutter_lints`
- `pubspec.yaml`
- `.github/workflows/ci.yml`

## Checklist

- [ ] ¿`flutter_lints` activo?
- [ ] ¿CI: analyze + test + build apk?
- [ ] ¿Scripts/documentación para run en dispositivo?
- [ ] ¿Versiones SDK acotadas en pubspec?

## Informe (chat, español)

Severidad: crítico | alto | medio | bajo | info.
