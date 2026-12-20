---
title: US-03 · Endpoints protegidos y autorización
labels: user-story,epic:auth,size:M
milestone: Sprint 1
---

## Historia
Como **usuario**, quiero **que nadie pueda ver ni tocar mis datos**, para **confiar en que mi cuenta está protegida**.

## Criterios de aceptación
- [ ] Todo endpoint, salvo register, login y health, exige token (401 si falta o expiró)
- [ ] Acceder a una cuenta o recurso ajeno devuelve 403
- [ ] El dueño del recurso se verifica siempre en el servidor, nunca por un id enviado por el cliente
- [ ] El frontend redirige al login ante un 401

## Tareas
- [ ] Backend: configuración de Spring Security y validación de JWT
- [ ] Obtener el usuario desde el token, no desde parámetros
- [ ] Frontend: interceptor de 401 y rutas protegidas
- [ ] Tests de autorización (sin token, token vencido, recurso ajeno)

## Dependencias
US-02.
