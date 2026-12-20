---
title: US-00 · Setup del proyecto
labels: user-story,setup,size:L
milestone: Sprint 0
---

## Historia
Como **equipo**, quiero **un repo con entorno reproducible y despliegue básico**, para **poder entregar valor desde el primer sprint**.

## Criterios de aceptación
- [ ] `docker compose up -d` levanta Postgres sin pasos manuales
- [ ] El backend arranca y responde `/api/actuator/health`
- [ ] El frontend muestra una página "hola mundo"
- [ ] El CI compila y corre tests en cada PR
- [ ] "Hola mundo" desplegado en el Debian con Nginx

## Tareas
- [ ] Estructura `backend/` (Spring Initializr) y `frontend/` (React)
- [ ] `docker-compose.yml`, `.env.example` y `nginx/default.conf`
- [ ] `backend/Dockerfile` (multi-stage, JVM acotada)
- [ ] Workflow de GitHub Actions (build + tests)
- [ ] Plantillas de issue y de PR en `.github/`
- [ ] Deploy en el server

## Dependencias
Ninguna.





### Documentado
- [x] Corriendo Debian 13 con los servicios
- []