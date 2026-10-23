# auditoria-arquitectura — eco-bogota-app

Capas screens, repositories, services y models.

## Comandos

```bash
cd app && find lib -name '*.dart' | head -40
```

## Archivos clave

- `lib/screens/`
- `lib/repositories/`
- `lib/services/api_client.dart`, `classifier_service.dart`
- `lib/models/`
- `lib/config/api_config.dart`

## Checklist

- [ ] ¿Screens solo UI y navegación; datos vía repositories?
- [ ] ¿Repositories abstraen API vs mocks?
- [ ] ¿Models inmutables y serialización clara?
- [ ] ¿Sin lógica de negocio duplicada entre screens?
- [ ] ¿`main_shell.dart` centraliza navegación?

## Informe (chat, español)

Severidad: crítico | alto | medio | bajo | info.
