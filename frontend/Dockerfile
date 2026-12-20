# syntax=docker/dockerfile:1
# Contexto de build: RAÍZ del repo (necesita nginx/default.conf)
#   docker build -f frontend/Dockerfile .
# Asume Vite (salida en dist/). Si usás otra herramienta, ajustá la ruta del COPY.

# ---- Build ----
FROM node:22-alpine AS build
WORKDIR /app
COPY frontend/package*.json ./
RUN npm ci
COPY frontend/ ./
RUN npm run build

# ---- Nginx con los estáticos y la config ----
FROM nginx:1.27-alpine
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
