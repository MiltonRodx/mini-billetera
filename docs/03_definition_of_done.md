# Definition of Done

Una user story está **terminada** solo si cumple **todo** lo de esta lista.
Si falta un punto, la issue no pasa a Done y no cuenta para el sprint.

## 1. Funcionalidad
- [ ] Cumple todos los **criterios de aceptación** de la issue.
- [ ] Funciona de punta a punta (frontend + backend + base de datos), no solo "en el endpoint".
- [ ] Maneja los casos de error y muestra mensajes claros al usuario.

## 2. Seguridad (aplica a toda US)
- [ ] La validación de input y la autorización se hacen **del lado del servidor**, aunque el frontend también valide.
- [ ] Ningún endpoint nuevo queda sin proteger: sin token devuelve 401 y recurso ajeno devuelve 403.
- [ ] No hay secretos, passwords ni tokens en el código ni en los logs.
- [ ] Los datos sensibles no se devuelven en las respuestas (hashes, claves internas).

## 3. Calidad de código
- [ ] Tests automáticos de la lógica nueva (unitarios y/o de integración).
- [ ] Incluye al menos un test del **caso de abuso o error** (no solo el camino feliz).
- [ ] El CI pasa en verde (compila, tests, lint).
- [ ] Sin código muerto, `console.log` ni TODOs sueltos sin issue asociada.
- [ ] Cambios de base de datos hechos con **migración** (Flyway), nunca a mano.

## 4. Proceso
- [ ] Rama propia por US (`feature/us-XX-descripcion`).
- [ ] Pull Request que referencia la issue (`Closes #N`).
- [ ] **Revisado y aprobado por la otra persona** del equipo (nadie mergea su propio PR).
- [ ] Commits claros y atómicos.

## 5. Documentación
- [ ] El contrato de la API (OpenAPI) está actualizado si cambió algún endpoint.
- [ ] Si hubo una decisión de diseño relevante, quedó en `decisiones.md`.
- [ ] El README se actualizó si cambia cómo se levanta o se usa el proyecto.

## 6. Despliegue
- [ ] Mergeado a `main`.
- [ ] Desplegado y probado en el servidor (no solo en local).
- [ ] Se levanta con un solo comando (`docker compose up`) sin pasos manuales ocultos.

## 7. Cierre de sprint
- [ ] Demostrada en la Review (en vivo o con un video corto).
- [ ] La issue está en **Done** en el tablero.

---

## Cómo usarlo
Copiá la sección **Checklist** en la plantilla de issues (`.github/ISSUE_TEMPLATE`) y en la plantilla de PR (`.github/pull_request_template.md`), así cada US y cada PR arrancan con la lista a la vista.

### Checklist corto para el PR
```md
- [ ] Criterios de aceptación cumplidos
- [ ] Validación y autorización en el servidor
- [ ] Tests (incluye caso de abuso/error) y CI en verde
- [ ] Migración si tocó la base
- [ ] OpenAPI / docs actualizados
- [ ] Revisado por la otra persona
- [ ] Desplegado y probado en el server
```