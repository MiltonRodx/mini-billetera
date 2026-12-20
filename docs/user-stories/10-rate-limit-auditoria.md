---
title: US-10 · Rate limiting y log de auditoría
labels: user-story,epic:calidad,size:M
milestone: Sprint 4
---

## Historia
Como **equipo**, quiero **limitar abusos y registrar eventos críticos**, para **poder detectar y rastrear actividad sospechosa**.

## Criterios de aceptación
- [ ] Rate limiting en login y transferencias (Nginx y/o backend)
- [ ] Excederlo devuelve 429
- [ ] Tabla `audit_log` con: login exitoso y fallido, logout, transferencias, accesos denegados
- [ ] El log nunca guarda passwords, tokens ni claves
- [ ] Cada evento incluye usuario, IP, acción y fecha

## Tareas
- [ ] Backend: servicio de auditoría
- [ ] Ajustar los límites de Nginx
- [ ] Tests: 429 y contenido del log

## Dependencias
US-03, US-06.
