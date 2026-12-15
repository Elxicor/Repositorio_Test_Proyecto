# SecureShop: panorama del proyecto

SecureShop es una aplicación de comercio de demostración organizada como servicios independientes. El repositorio contiene un gateway Traefik, autenticación y usuarios con NestJS, catálogo con FastAPI, órdenes con Spring Boot y bases de datos separadas. La orquestación está en ../compose.yaml.

## Solicitud general
El cliente local entra por el gateway en http://localhost:8088. Traefik enruta las API de autenticación, usuarios, productos, categorías y órdenes al servicio correspondiente. Las aplicaciones se comunican por la red interna de Compose.

| Componente | Tecnología | Responsabilidad |
| --- | --- | --- |
| Gateway | Traefik | Punto de entrada local y enrutamiento |
| Users | NestJS, PostgreSQL | Login, JWT, roles y MFA |
| Products | FastAPI, PostgreSQL | Productos, categorías y validación de tokens |
| Orders | Spring Boot, MySQL | Órdenes, reglas de estado y auditoría |

## Empezar
Sigue la guía de configuración del gateway en ../api-gateway/docs/GUIA-CONFIGURACION.md y la guía de endpoints en ../api-gateway/docs/GUIA-ENDPOINTS.md. Usa valores secretos propios en el archivo local .env; nunca lo publiques.