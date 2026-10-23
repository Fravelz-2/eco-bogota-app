# auditoria-rendimiento — eco-bogota-app

Mapa, rebuilds, memoria y tamaño de la app.

## Comandos

```bash
cd app && flutter analyze && flutter test
# Opcional: flutter build apk --analyze-size
```

## Archivos clave

- `lib/screens/map_screen.dart`
- `lib/widgets/eco_card.dart`, `impact_gauge.dart`
- `pubspec.yaml` — deps pesadas

## Checklist

- [ ] ¿Mapa (`flutter_map`) sin rebuilds en cada frame innecesarios?
- [ ] ¿`const` constructors donde aplique?
- [ ] ¿Listas largas con builder lazy?
- [ ] ¿Imágenes cacheadas/comprimidas?
- [ ] ¿Tamaño APK razonable?
- [ ] ¿Geolocator sin polling agresivo?

## Informe (chat, español)

Severidad: crítico | alto | medio | bajo | info.
