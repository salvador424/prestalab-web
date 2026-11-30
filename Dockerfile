# PrestaLab Web · Imagen de producción
# Servidor estático NGINX (Alpine) que publica la SPA index.html.
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="PrestaLab Web" \
      org.opencontainers.image.description="Complemento web de PrestaLab: préstamos y devoluciones de equipo de laboratorio (DTIC UTTEC)" \
      org.opencontainers.image.version="1.0.0" \
      org.opencontainers.image.authors="Equipo AMCSJ"

# Configuración del sitio (cabeceras de seguridad, caché, compresión y /health)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Aplicación (un solo archivo HTML con CSS y JS integrados)
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

# Docker marca el contenedor como "healthy" cuando /health responde 200
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/health || exit 1
