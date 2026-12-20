---
title: US-07 · Idempotencia en transferencias
labels: user-story,epic:transferencias,size:M
milestone: Sprint 3
---

## Historia
Como **usuario**, quiero **que un reintento no duplique mi transferencia**, para **no pagar dos veces por un doble click o una red lenta**.

## Criterios de aceptación
- [ ] `Idempotency-Key` es obligatorio en `POST /transfers`
- [ ] La misma clave con el mismo contenido devuelve el resultado original, sin repetir la operación
- [ ] La misma clave con distinto contenido devuelve error
- [ ] La clave tiene restricción única en la base
- [ ] El frontend genera una clave por intento y deshabilita el botón al enviar

## Tareas
- [ ] Backend: tabla y lógica de claves de idempotencia
- [ ] Frontend: generación de UUID y bloqueo de doble envío
- [ ] Tests: reintento, mismo key con distinto monto, requests concurrentes

## Dependencias
US-06.
