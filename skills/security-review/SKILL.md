---
name: security-review
description: Security checklist and safe coding patterns across Python, Web/JS/TS, Databases, and Odoo 19. Covers .env secret management, input validation, SQL injection prevention, XSS/QWeb escaping, and access control (ACL/Record Rules).
---

# Security Review (Seguridad Práctica de Código y Entornos)

Asegura que el código y el entorno de desarrollo cumplan prácticas sólidas de seguridad antes de hacer commit o pasar a producción.

## Cuándo Activarla
- Al configurar variables de entorno, credenciales, tokens o conexiones a bases de datos.
- Al recibir entradas de usuario (formularios, APIs, parámetros URL, subida de archivos).
- Al escribir consultas SQL, controladores web o plantillas HTML/QWeb.
- En **Odoo 19**: al crear nuevos modelos, vistas, rutas `@http.route` o reglas de acceso.

## Los 6 Pilares Obligatorios

### 1. Gestión de Secretos y Variables de Entorno (`.env`)
- **PROHIBIDO:** Escribir contraseñas, tokens o *API keys* directamente en archivos `.py`, `.js`, `.xml`, `__manifest__.py` o `docker-compose.yml`.
- **OBLIGATORIO:**
  - Leer secretos desde variables de entorno (`os.environ.get("MI_CLAVE")` / `process.env.MI_CLAVE`) o archivos de configuración ignorados por Git (`odoo.conf` local / `.env`).
  - Verificar que `.env` y archivos de credenciales estén en `.gitignore`.
  - Mantener un archivo **`.env.example`** con nombres de variables vacíos o de ejemplo para poder replicar el entorno en otra PC sin filtrar claves reales.

### 2. Prevención de Inyección SQL (Consultas Parametrizadas)
- **MAL (Vulnerable a SQL Injection):**
  ```python
  # ¡NUNCA concatenar ni usar f-strings en SQL!
  cr.execute(f"SELECT id FROM res_partner WHERE email = '{email}'")
  ```
- **BIEN (Consulta parametrizada o vía ORM):**
  ```python
  # Opción preferida: usar el ORM
  partners = self.env["res.partner"].search([("email", "=", email)])
  # Si SQL crudo es estrictamente necesario: pasar parámetros separados
  self.env.cr.execute("SELECT id FROM res_partner WHERE email = %s", [email])
  ```

### 3. Control de Acceso y Permisos (Web General y Odoo 19)
- **En APIs / Web General:** Verificar autenticación (*¿quién eres?*) y autorización (*¿tienes permiso para ver/editar este recurso?*) en el servidor antes de ejecutar la acción; nunca confiar solo en ocultar un botón en el frontend.
- **En Odoo 19:**
  - Todo modelo nuevo (`models.Model` / `TransientModel`) **debe** tener sus permisos declarados en `security/ir.model.access.csv`.
  - Si distintos usuarios solo pueden ver sus propios registros o su compañía, definir `ir.rule` (*Record Rules*).
  - **Cuidado con `.sudo()`:** Nunca usar `.sudo()` para "hacer que funcione rápido" un error de permisos; documentar siempre el motivo exacto si se eleva privilegio y validar antes quién hace la llamada.
  - En controladores `@http.route`: evitar `auth="none"` o `csrf=False` salvo webhooks externos que verifiquen firma criptográfica.

### 4. Prevención de XSS en Interfaces y Plantillas (HTML / React / QWeb)
- Escapar o sanitizar cualquier texto proveniente del usuario antes de pintarlo en pantalla.
- En **Odoo 19 QWeb / OWL**: usar siempre **`t-out`** (escapa HTML peligroso por defecto; solo renderiza `Markup()` explícito seguro). Evitar `t-raw` obsoleto o inyectar HTML crudo sin limpiar.

### 5. Validación de Entradas y Archivos Subidos
- Validar tipos, rangos, longitudes y formatos en el backend (ej. `@api.constrains` en Odoo, esquemas/validadores en Python o JS).
- Al aceptar archivos: limitar tamaño máximo y validar extensión/tipo MIME permitido (*lista blanca*).

### 6. No Filtrar Datos Sensibles en Errores ni Logs
- Nunca imprimir contraseñas, tokens o tarjetas en `print()` / `logger.info()`.
- Mostrar mensajes claros y seguros al usuario final (ej. `UserError` / `ValidationError` amigables en Odoo, respuestas HTTP genéricas en APIs) y dejar la traza técnica interna únicamente en el log del servidor.
