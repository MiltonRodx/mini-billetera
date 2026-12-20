---
title: US-08 · Estado y comprobante de una transferencia
labels: user-story,epic:transferencias,size:S
milestone: Sprint 3
---

## Historia
Como **usuario**, quiero **ver el estado y el comprobante de una transferencia**, para **tener constancia de lo que hice**.

## Criterios de aceptación
- [ ] `GET /transfers/{id}` devuelve estado, monto, partes y fecha
- [ ] Solo pueden verla el origen y el destino (otros reciben 403/404)
- [ ] Pantalla de comprobante accesible desde el historial

## Tareas
- [ ] Backend: endpoint con verificación de pertenencia
- [ ] Frontend: vista de comprobante
- [ ] Tests: acceso de un tercero

## Dependencias
US-06.
