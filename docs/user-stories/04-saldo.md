---
title: US-04 · Ver saldo y datos de cuenta
labels: user-story,epic:cuentas,size:S
milestone: Sprint 2
---

## Historia
Como **usuario**, quiero **ver mi saldo y los datos de mi cuenta**, para **saber cuánta plata tengo**.

## Criterios de aceptación
- [ ] `GET /accounts/me` devuelve alias, saldo en centavos y moneda
- [ ] Solo devuelve la cuenta del usuario autenticado
- [ ] El frontend formatea el monto (ARS) correctamente
- [ ] Pantalla principal (dashboard) con el saldo

## Tareas
- [ ] Backend: endpoint y DTO
- [ ] Frontend: dashboard con saldo
- [ ] Tests: no se puede ver la cuenta de otro

## Dependencias
US-03.
