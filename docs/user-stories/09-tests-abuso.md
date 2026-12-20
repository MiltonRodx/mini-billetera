---
title: US-09 · Tests de abuso
labels: user-story,epic:calidad,size:M
milestone: Sprint 4
---

## Historia
Como **equipo**, quiero **tests que intenten romper el sistema**, para **demostrar que la seguridad y la consistencia funcionan**.

## Criterios de aceptación
- [ ] Transferir desde una cuenta ajena falla
- [ ] Saldo negativo es imposible
- [ ] Doble envío concurrente con la misma clave procesa una sola vez
- [ ] Transferencias concurrentes desde la misma cuenta no superan el saldo
- [ ] Token manipulado o expirado es rechazado
- [ ] Los tests corren en el CI con Postgres real (Testcontainers)

## Tareas
- [ ] Suite de integración con Testcontainers
- [ ] Test de concurrencia (varios hilos)
- [ ] Documentar los resultados en el README

## Dependencias
US-06, US-07.
