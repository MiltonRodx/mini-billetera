---
title: US-01 · Registro de usuario
labels: user-story,epic:auth,size:M
milestone: Sprint 1
---

## Historia
Como **visitante**, quiero **registrarme**, para **tener una cuenta con saldo de demo**.

## Criterios de aceptación
- [ ] El email debe ser único (409 si ya existe)
- [ ] Password de al menos 10 caracteres, guardada con hash (BCrypt/Argon2)
- [ ] El hash nunca se devuelve en ninguna respuesta
- [ ] Input inválido devuelve 400 con un mensaje claro
- [ ] Se crea automáticamente una cuenta con alias y saldo inicial de demo
- [ ] Pantalla de registro funcional

## Tareas
- [ ] Backend: `POST /auth/register`, entidades User y Account, migración Flyway
- [ ] Frontend: formulario de registro con validación
- [ ] Tests: email duplicado, password débil, el hash no se filtra

## Dependencias
US-00, US-00b.
