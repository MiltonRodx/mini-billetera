# Onboarding · Mini Billetera

Guía para sumarte al proyecto. **No necesitás acceso al servidor**: todo se desarrolla
en tu máquina y el deploy lo hace el pipeline cuando se mergea a `main`.

## 1. Requisitos
- Git
- Docker con Compose v2 (`docker compose version`)
- Java 21 (`java -version`)
- Node 22 (`node -v`)

## 2. Primera vez
```bash
git clone <URL-del-repo>
cd mini-billetera
cp .env.example .env     # ponete tus propias passwords locales (no las del server)
```
El `.env` está en `.gitignore`. **Nunca se commitea.**

## 3. Levantar el entorno local

**Backend + base de datos** (en una terminal):
```bash
./scripts/dev-backend.sh
```
Levanta Postgres con Docker y arranca Spring Boot. Probalo en otra terminal:
```bash
curl -i localhost:8080/api/actuator/health     # 200 {"status":"UP"}
```

**Frontend** (en otra terminal):
```bash
cd frontend
npm ci
npm run dev
```
Se abre en `http://localhost:5173`. Para que `/api` llegue al backend local,
`frontend/vite.config.js` necesita este proxy:
```js
server: { proxy: { '/api': 'http://localhost:8080' } },
```

**Apagar la base:** `docker compose down` (con `-v` borra también los datos locales).

## 4. Flujo de trabajo (Git)
- `main` = lo desplegado. **Nadie pushea directo.**
- `develop` = integración del sprint.
- Cada US se trabaja en su propia rama, que sale de `develop`:
  ```bash
  git switch develop && git pull
  git switch -c feature/us-XX-descripcion-corta
  ```
- Commits chicos y claros. Cuando termines: push y **PR hacia `develop`**.
- El PR referencia la issue (`Closes #N`) y usa el checklist de la plantilla.
- Lo revisa **otra persona** del equipo. Nadie mergea su propio PR.
- Al cierre del sprint, `develop` se mergea a `main` (PR) y eso dispara el deploy.

## 5. Antes de pedir revisión
- [ ] `cd backend && ./mvnw verify` pasa en local
- [ ] `cd frontend && npm run build` pasa en local
- [ ] Cumple el Definition of Done (`docs/definition-of-done.md`)
- [ ] Si cambió un endpoint, se actualizó `docs/openapi.yaml`

## 6. Cómo trabajamos (Scrum liviano)
- **Tablero:** GitHub Projects. Agarrás una issue del sprint, te la asignás y la movés a *Doing*.
- **Sprint:** 1 a 2 semanas. Planning al inicio, Review y Retro al cierre.
- **Aviso diario:** un mensaje corto en el chat (qué hice, qué hago, si algo me traba).
- **Si te trabás más de 30 minutos, preguntá.** Es parte del proceso, no un problema.

## 7. Reglas de seguridad
- Nada de passwords, tokens o claves en el código ni en los commits.
- No toques `.github/workflows/` sin avisar: esos archivos controlan el deploy.
- Si subís un secreto por error, avisá enseguida para rotarlo (borrar el commit no alcanza).

## 8. Problemas frecuentes
| Síntoma | Causa probable |
|---|---|
| `Connection refused` al arrancar el backend | Postgres no está arriba: `docker compose ps` |
| `password authentication failed` | El `.env` cambió después de crear el volumen: `docker compose down -v` |
| `/api` devuelve 404 desde el frontend | Falta el proxy en `vite.config.js` |
| Puerto 5432 ocupado | Tenés otro Postgres local corriendo |