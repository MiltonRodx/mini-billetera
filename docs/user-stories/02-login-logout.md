---
title: US-02 · Inicio y cierre de sesión
labels: user-story,epic:auth,size:M
milestone: Sprint 1
---

## Historia
Como **usuario**, quiero **iniciar y cerrar sesión**, para **acceder a mi cuenta de forma segura**.

## Criterios de aceptación
- [ ] Login correcto devuelve access token de vida corta y refresh token revocable
- [ ] Credenciales inválidas devuelven 401 con mensaje genérico (no revela si el email existe)
- [ ] Logout invalida el refresh token
- [ ] Bloqueo temporal tras 5 intentos fallidos
- [ ] Pantalla de login y botón de logout

## Tareas
- [ ] Backend: `POST /auth/login`, `/auth/refresh`, `/auth/logout`
- [ ] Contador de intentos fallidos
- [ ] Frontend: login, manejo de sesión y refresh
- [ ] Tests: token expirado, refresh revocado, bloqueo

## Dependencias
US-01.
