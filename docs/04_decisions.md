# Registro de decisiones

Cada decisión técnica relevante queda acá: **qué** se decidió, **por qué** y **qué se descartó**.
Sirve para el equipo, para el README y para contestar "¿por qué hiciste esto?" en una entrevista.

**Reglas**
- Una decisión por bloque, numerada (`D-01`, `D-02`...).
- Estados: `Propuesta` → `Aceptada` → (`Reemplazada por D-XX`).
- Si cambiás de idea, no borres: agregá una nueva y marcá la anterior como reemplazada.
- Se escribe en 5 minutos. Si lleva más, es demasiado largo.

## Plantilla

```md
## D-XX · Título corto
- **Fecha:**
- **Estado:** Propuesta | Aceptada | Reemplazada por D-XX
- **Contexto:** qué problema o duda había.
- **Decisión:** qué elegimos.
- **Alternativas descartadas:** qué más se consideró y por qué no.
- **Consecuencias:** qué ganamos y qué costo o riesgo asumimos.
```

---

## D-01 · Stack: Spring Boot + React
- **Estado:** Aceptada
- **Contexto:** Proyecto de portfolio para el mercado laboral local, con dos personas.
- **Decisión:** Backend en Java con Spring Boot, frontend en React.
- **Alternativas descartadas:** Node/NestJS (es válido, pero Java es lo que se busca y lo que se cursa en la facu).
- **Consecuencias:** Más consumo de RAM que Node. Hay que limitar la JVM por el server de 2 GiB (ver D-10).

## D-02 · Base de datos: PostgreSQL
- **Estado:** Propuesta
- **Contexto:** Se necesitan transacciones ACID para las transferencias.
- **Decisión:** PostgreSQL, con migraciones versionadas (Flyway).
- **Alternativas descartadas:** SQLite (no es lo ideal con concurrencia y deploy real), MySQL.
- **Consecuencias:** Un servicio más para correr en el server; se ajusta a poca memoria.

## D-03 · Autenticación: JWT de vida corta + refresh token
- **Estado:** Propuesta
- **Contexto:** Hay que autenticar sin guardar estado pesado y poder invalidar sesiones al hacer logout.
- **Decisión:** Access token JWT de vida corta y refresh token guardado en la base (revocable).
- **Alternativas descartadas:** Sesiones con cookie del lado del servidor (también válido, pero con SPA separada agrega fricción de CORS/CSRF).
- **Consecuencias:** Hay que implementar rotación y revocación del refresh token. Dónde guardarlo en el frontend (cookie `HttpOnly` vs memoria) queda como decisión aparte.

## D-04 · Hash de contraseñas: Argon2id (o bcrypt)
- **Estado:** Propuesta
- **Contexto:** Nunca se guardan passwords en claro.
- **Decisión:** Argon2id con los parámetros por defecto de Spring Security; bcrypt si hay problemas de memoria.
- **Consecuencias:** Argon2 consume memoria al hashear; hay que probarlo en el server chico.

## D-05 · Dinero: nunca `double`
- **Estado:** Propuesta
- **Contexto:** Los errores de redondeo con decimales binarios son inaceptables en un sistema de plata.
- **Decisión:** Guardar montos como enteros en centavos (`BIGINT`) o `NUMERIC` en la base, y `BigDecimal` en Java. Una sola moneda en el MVP.
- **Consecuencias:** Hay que formatear en el frontend.

## D-06 · Libro contable de doble entrada
- **Estado:** Propuesta
- **Contexto:** Las transferencias deben ser auditables y consistentes.
- **Decisión:** Cada transferencia genera dos asientos (débito en origen, crédito en destino) dentro de una única transacción. El saldo se puede reconstruir sumando asientos.
- **Alternativas descartadas:** Solo actualizar el campo `saldo` (más simple, pero sin trazabilidad).
- **Consecuencias:** Más tablas y más lógica, pero es el diferencial del proyecto.

## D-07 · Idempotencia en transferencias
- **Estado:** Propuesta
- **Contexto:** Un reintento (doble click, red lenta) no debe duplicar la operación.
- **Decisión:** El cliente envía una `Idempotency-Key`; el servidor guarda la clave con el resultado, con restricción única, y devuelve el resultado original si se repite.
- **Consecuencias:** Hay que definir cuánto tiempo se guardan las claves.

## D-08 · Control de concurrencia en saldos
- **Estado:** Pendiente de decidir
- **Contexto:** Dos transferencias simultáneas desde la misma cuenta no pueden dejar saldo negativo.
- **Opciones:** Bloqueo pesimista (`SELECT ... FOR UPDATE`) vs. bloqueo optimista (campo de versión).
- **Nota:** Elegir y dejar un test de concurrencia que lo demuestre (US-09).

## D-09 · Contrato de API primero (OpenAPI)
- **Estado:** Propuesta
- **Contexto:** Dos personas trabajando en paralelo en front y back.
- **Decisión:** El contrato se define antes de implementar y se versiona en el repo.
- **Consecuencias:** Un poco de trabajo inicial; evita bloqueos entre ambos.

## D-10 · Despliegue en servidor de 2 GiB de RAM
- **Estado:** Propuesta
- **Contexto:** Spring Boot, Postgres y Nginx tienen que convivir en poca memoria.
- **Decisión:** Docker Compose; JVM limitada (`-Xmx` entre 384m y 512m); el React se buildea en el CI o en la máquina local y Nginx sirve solo los estáticos; swap como respaldo; sin servicios pesados extra.
- **Consecuencias:** El build no se hace en el server. Hay que monitorear el uso de memoria.

## D-11 · Organización del trabajo
- **Estado:** Aceptada
- **Decisión:** GitHub Issues como user stories, Projects como tablero, Milestones como sprints, `/docs` para visión, MVP, DoD y decisiones. Una rama por US, PR obligatorio y review cruzada.
- **Consecuencias:** Todo vive junto al código; la fuente de verdad es GitHub.

## D-12 · Alcance: es una demo
- **Estado:** Aceptada
- **Decisión:** Saldos ficticios, sin plata real ni integraciones con sistemas de pago. Se aclara en el README.
- **Consecuencias:** Evita riesgos legales y de seguridad innecesarios y mantiene el foco en la ingeniería.

---

## Pendientes por decidir
- Dónde guardar el token en el frontend.
- Alias vs. email para identificar al destinatario.
- Estrategia de tests de integración (Testcontainers con Postgres).
- Estilo de API de errores (formato estándar de respuesta).