---
title: US-06 · Transferir a otro usuario
labels: user-story,epic:transferencias,size:L
milestone: Sprint 3
---

## Historia
Como **usuario**, quiero **transferir plata a otro usuario**, para **pagarle**.

## Criterios de aceptación
- [ ] `POST /transfers` con alias destino y monto en centavos
- [ ] Rechaza monto menor o igual a 0 (400)
- [ ] Rechaza saldo insuficiente y transferencia a sí mismo (422)
- [ ] Destinatario inexistente devuelve 404
- [ ] Débito y crédito ocurren en una única transacción (juntos o nada)
- [ ] Registra dos asientos en el libro contable (doble entrada)
- [ ] El saldo nunca queda negativo, ni con requests simultáneos (decidir D-08)
- [ ] Pantalla de transferencia con confirmación

## Tareas
- [ ] Backend: servicio transaccional y control de concurrencia
- [ ] Migración: tablas de transferencias y asientos
- [ ] Frontend: formulario y confirmación
- [ ] Tests: saldo insuficiente, monto inválido, atomicidad

## Dependencias
US-04, US-05.
