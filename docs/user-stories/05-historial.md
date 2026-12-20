---
title: US-05 · Historial de movimientos
labels: user-story,epic:cuentas,size:M
milestone: Sprint 2
---

## Historia
Como **usuario**, quiero **ver mi historial de movimientos paginado**, para **revisar en qué se fue mi plata**.

## Criterios de aceptación
- [ ] `GET /accounts/me/movements?page=&size=` con orden descendente por fecha
- [ ] Tamaño máximo de página: 50
- [ ] Solo se ven los movimientos propios
- [ ] Cada movimiento muestra tipo (débito/crédito), monto, contraparte y fecha
- [ ] Pantalla con paginación

## Tareas
- [ ] Backend: consulta paginada sobre el libro contable
- [ ] Frontend: lista paginada
- [ ] Tests: paginación, límite de tamaño, aislamiento entre usuarios

## Dependencias
US-04.
