# Retro · Sprint 0

**Salió bien**
El pipeline completo funciona: CI en las PRs, build de imágenes en GitHub, deploy automático al Debian de 2 GiB local (Con Self-hosted runner).

**Salió mal**
Perdí tiempo con tres problemas de entorno: repo en SHA-256 con checkout@v4, la carpeta .mvn que no se copió al descomprimir desde el GUI explorer de archivos (tuve que ir por consola a hacer unzip -p), y el context-path que faltaba en application.properties.

**Cambiamos**
Probar el backend en local antes de pushear, revisar con `git ls-files` que las carpetas ocultas estén commiteadas, y usar el formato SHA-1 si hay más fricción.