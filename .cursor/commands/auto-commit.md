# Autocommit — eco-bogota-app (Flutter)

Usar cuando el usuario pida **hacer commit** del trabajo actual. Mensajes **Conventional Commits**, coherentes con
`git log` de **este repo**. **No** hacer `git push` salvo petición explícita.

Cumplir siempre [`.cursor/rules/git-commits.mdc`](../rules/git-commits.mdc).

## Cuándo ejecutar

- Invocación de **`/auto-commit`** o petición explícita de **commit** / **autocommit**.
- **No** commitear si el usuario no lo pidió.

## Antes de commitear

1. `git status` — staged y unstaged.
2. `git diff` — qué entra en el commit.
3. `git log -15 --oneline` — tono reciente.
4. **Respetar borrados:** no restaurar archivos eliminados salvo petición explícita.

**No** incluir `.env`, `android/local.properties`, ni `build/` salvo petición explícita.

## Scopes habituales

`classifier`, `map`, `reports`, `education`, `stats`, `home`, `shell`, `theme`, `services`, `auth`, `android`, `ios`, `cursor`, `ci`, `deps`.

## Commit (obligatorio con `-F`)

```bash
cat > /tmp/commit-msg.txt <<'EOF'
feat(map): connect recycling points to NestJS API

chore(cursor): add EcoBogotá Flutter agent rules
EOF
git commit -F /tmp/commit-msg.txt
git log -1 --format=%B
```

## Reglas

- Mensaje en **inglés**; respuesta al chat en **español**.
- Hook rechazado → corregir y **nuevo** commit; sin `--no-verify` salvo petición explícita.
