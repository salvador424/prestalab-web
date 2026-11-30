# PrestaLab Web en Docker

Complemento web de PrestaLab (préstamos y devoluciones de equipo de los laboratorios DTIC · UTTEC), servido con **NGINX** dentro de un contenedor.

```
prestalab-docker/
├── index.html          ← la aplicación completa (SPA)
├── Dockerfile          ← imagen nginx:1.27-alpine
├── nginx.conf          ← cabeceras de seguridad, gzip, /health
├── docker-compose.yml  ← puerto 8080 → 80
└── .dockerignore
```

## Requisitos

- Docker Desktop (Windows / macOS) o Docker Engine (Linux).
- Internet en el navegador la primera vez: Bootstrap, Chart.js, JsBarcode y jsPDF se cargan por CDN.

## Opción A · Docker Compose (recomendada)

```bash
cd prestalab-docker
docker compose up -d --build
```

Abre **http://localhost:8080**

| Acción | Comando |
|---|---|
| Ver estado y salud | `docker compose ps` |
| Ver registros | `docker compose logs -f` |
| Detener | `docker compose down` |
| Actualizar tras cambiar `index.html` | `docker compose up -d --build` |

## Opción B · Solo Docker

```bash
docker build -t prestalab-web:1.0.0 .
docker run -d --name prestalab-web -p 8080:80 --restart unless-stopped prestalab-web:1.0.0
```

Comprobar salud:

```bash
curl http://localhost:8080/health
# {"status":"ok","app":"PrestaLab Web","version":"1.0.0"}
docker inspect --format "{{.State.Health.Status}}" prestalab-web
# healthy
```

## Usuarios de demostración

| Usuario | Rol | PIN |
|---|---|---|
| Mtro. Ricardo Hernández Salas | Administrador | 1234 |
| Ana Karen López Martínez | Laboratorista | 2580 |
| Luis Ángel Pérez Ramos | Laboratorista | 1357 |
| Dra. Patricia Gómez Islas | Consulta | 4321 |

## Importante sobre los datos

- La API está **simulada en el navegador** (`CONFIG.USE_MOCK = true`) y los datos se guardan en el `localStorage` **de cada navegador**. El contenedor solo sirve el archivo: reiniciar o borrar el contenedor **no borra** los datos, y dos computadoras distintas **no comparten** información (igual que la app móvil, que vive en un solo dispositivo).
- Para respaldar, usa **Administración › Respaldo y restauración** dentro de la app.

## Cámara web y acceso desde otra computadora

- En `http://localhost:8080` la cámara funciona porque el navegador trata *localhost* como contexto seguro.
- Si se entra desde **otra PC por IP** (`http://192.168.x.x:8080`), el navegador bloquea la cámara por no ser HTTPS; la app sigue funcionando con el botón **Subir imagen**. Para habilitar la cámara en red se necesita HTTPS (por ejemplo, un proxy inverso con certificado).

## Relación con la documentación del proyecto

La sección 12 del documento indica que los contenedores **no aplican a la app móvil** (se instala como APK). Esta versión web sí tiene un componente de servidor (el servidor de archivos estáticos), por lo que aquí el contenedor permite desplegarla igual en cualquier equipo con un solo comando.
