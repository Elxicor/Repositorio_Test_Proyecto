# SecureShop en Windows

Esta guía usa PowerShell y Docker Desktop con contenedores Linux. Ejecuta los comandos desde la raíz del clon.

## Requisitos
- Git para Windows.
- Docker Desktop iniciado; comprueba con docker info.
- PowerShell y conexión a Internet para descargar imágenes.

## Preparar configuración
~~~powershell
Copy-Item .env.example .env
notepad .env
~~~
Sustituye los marcadores replace_with_ por contraseñas aleatorias propias. JWT_SECRET debe ser aleatorio y tener al menos 32 caracteres. .env está ignorado por Git.

## Validar y levantar
~~~powershell
docker compose config --quiet
docker compose up -d --build --wait
docker compose ps
curl.exe -f http://localhost:8088/ping
curl.exe -f http://localhost:8088/api/v1/health
curl.exe -f http://localhost:8088/api/v1/health/products
curl.exe -f http://localhost:8088/api/v1/health/orders
~~~
Si el puerto 8088 está ocupado, configura GATEWAY_PORT en .env y usa ese puerto en las URL. Para parar sin borrar datos, ejecuta docker compose down.