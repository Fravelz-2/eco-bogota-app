# auditoria-seguridad — eco-bogota-app

Secrets, API client y almacenamiento local.

## Archivos clave

- `lib/config/api_config.dart`
- `lib/services/api_client.dart`
- `lib/repositories/auth_repository.dart`
- `.env.example`

## Checklist

- [ ] ¿API URL desde env/config, no hardcoded en release?
- [ ] ¿Tokens no en logs?
- [ ] ¿`shared_preferences` sin datos sensibles sin cifrar?
- [ ] ¿Certificados SSL (no `badCertificateCallback` en prod)?
- [ ] ¿Secrets no en `lib/` commiteados?

## Informe (chat, español)

Severidad: crítico | alto | medio | bajo | info.
