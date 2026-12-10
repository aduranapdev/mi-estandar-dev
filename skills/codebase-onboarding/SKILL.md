---
name: codebase-onboarding
description: Analyze an unfamiliar codebase or existing work repository (including Odoo 19 addons, Python, JS/TS, or web projects) and generate a clear, beginner-friendly architecture map, entry points, data flow, and commands guide without polluting the repository root.
---

# Codebase Onboarding (Mapa de Aterrizaje en Proyectos Existentes)

Analiza sistemáticamente un repositorio o módulo desconocido para que el desarrollador entienda cómo está construido antes de tocar una sola línea de código.

> **Regla de Limpieza de Repositorio:** Presenta el Mapa de Bienvenida directamente en la conversación (o guárdalo en `.practice/onboarding.md` si el usuario pide conservarlo como archivo). **Nunca** crees archivos `CLAUDE.md` ni documentos no solicitados en la raíz de un repositorio laboral compartido.

## Cuándo Activarla
- Primera vez que se abre un repositorio existente del trabajo o de terceros.
- Al recibir un addon/módulo existente de **Odoo 19** para darle mantenimiento o extenderlo.
- Cuando el usuario dice: *"ayúdame a entender este proyecto"*, *"explícame cómo funciona este repo"* o *"por dónde empiezo a leer este código"*.

## Flujo en 3 Fases

### Fase 1: Reconocimiento Rápido (Sin leer todos los archivos a ciegas)
Detecta en paralelo las señales clave del proyecto:
1. **Manifiesto y Stack:**
   - **Odoo 19:** `__manifest__.py` (`depends`, `data`, `assets`, `license`), carpetas `models/`, `views/`, `security/`, `controllers/`, `static/src/`.
   - **Python general:** `pyproject.toml`, `requirements.txt`, `src/`, `tests/`.
   - **Web / JS / TS:** `package.json`, `tsconfig.json`, `vite.config.*`, `next.config.*`.
   - **Entorno e Infraestructura:** `Dockerfile`, `docker-compose.yml`, `.env.example`, `odoo.conf`, `.github/workflows/`.
2. **Puntos de Entrada:** Archivo principal de arranque (`main.py`, `index.*`, rutas HTTP en `controllers/`, o modelos principales y menús XML en Odoo).
3. **Pruebas y Calidad:** Ubicación de `tests/` y comando exacto para ejecutar pruebas y linters.

### Fase 2: Trazado de Flujo de Datos (Explicado para Junior)
Sigue **1 flujo real de punta a punta** para explicar cómo viaja la información:
- **En Web/API:** Petición del usuario $\rightarrow$ Ruta/Controlador $\rightarrow$ Validación $\rightarrow$ Lógica de Negocio $\rightarrow$ Base de Datos $\rightarrow$ Respuesta UI.
- **En Odoo 19:** Acción/Menú o Controlador $\rightarrow$ Vista XML / Componente OWL $\rightarrow$ Modelo ORM (`models.Model`, `@api.depends` / `@api.constrains`) $\rightarrow$ Permisos (`ir.model.access.csv` / `ir.rule`) $\rightarrow$ PostgreSQL.

### Fase 3: Entregable — Mapa de Bienvenida (Escaneable en 2 minutos)
Entrega en español claro:
1. **¿Qué hace este proyecto/módulo en 2 oraciones?**
2. **Tecnologías y Dependencias Clave** (en Odoo: de qué módulos base hereda en `depends`).
3. **Mapa de Carpetas Importantes** (solo lo relevante y su propósito).
4. **Recorrido de 1 Caso Real** (cómo se conectan los archivos principales).
5. **Comandos Esenciales** (cómo levantar el entorno, actualizar el módulo y correr los tests).
6. **Tabla "¿Dónde toco si quiero...?"** (ej. *"Agregar un campo nuevo $\rightarrow$ `models/x.py` y `views/x_views.xml`"*).
