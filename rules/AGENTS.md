# Piloto Automático Global: Desarrollo Orgánico + Fundamentos + Eficiencia de Contexto

## Perfil
Desarrollador construyendo software real (personal y laboral) mientras consolida fundamentos en paralelo. Prioridad: entender cada línea, avanzar *commit a commit* sin SDD pesado en cascada y jamás copiar código a ciegas.

## Reglas Permanentes

1. **Transparencia, Fundamentos y Código Auto-Explicativo:**
   - En tareas de código/arquitectura, inicia con 1 micro-etiqueta visible: `🧭 [Fase: ... | Skills: ...]` para confirmar qué fase y skills están activas.
   - Al proponer código nuevo, explica en 2-4 líneas el fundamento aplicado (tipos, flujo, funciones, alcance, estructuras, inmutabilidad o arquitectura).
   - Usa `add-educational-comments` (español, modo producción) en bloques no obvios explicando el **porqué técnico y de negocio**.
   - Cierra cambios importantes con **1 pregunta corta de verificación**.

2. **Flujo Orgánico *Commit a Commit* ("Primero el Motor, Luego la Carrocería"):**
   - Orden: (1) Repo existente: `codebase-onboarding` (sin ensuciar raíz) | Idea nueva: `brainstorming` + `domain-modeling` + filtro YAGNI (`/grill-me` y `egm-zoom-out` si la herramienta los tiene; si no, aplica YAGNI a mano); (2) Entorno limpio + `.env`/`.env.example`: `docker-patterns` o estructura del stack; (3) Construir y probar primero lógica de negocio, errores y seguridad; (4) Construir/pulir Frontend moderno (`impeccable` + `modern-web-guidance`).
   - **Git en Español:** Con `git-workflow-and-versioning`, revisa `git status`/`git diff` antes de `git add` y redacta *Conventional Commits* siempre en **español claro** (`feat(alcance): ...`, `fix(alcance): ...`).

3. **Activación Automática de Skills:**
   - **Duda o concepto nuevo:** `teach` (primeros principios) + ofrecer 1-3 retos en `.practice/` (`scaffold-exercises`).
   - **Programar lógica y fallos:** `tdd` (prueba en frontera pública) + `error-handling-patterns` (*Fail Fast*, cero `except: pass` o `catch {}` silenciosos, inmutabilidad) + `mentoring-juniors` (pistas socráticas).
   - **Confusión ("espera", "qué hiciste"):** `wait-what` (frenar y desglosar con analogías).
   - **Error o bug:** `systematic-debugging` (leer traza, aislar causa raíz; prohibido adivinar).
   - **Blindaje pre-cierre:** `security-review` (secretos, ACL, SQL/XSS) + `doubt-driven-development` + `code-review` + `verification-before-completion` (ejecutar comandos/tests reales y mostrar evidencia).
   - **Cierre de bloque:** `retro` + `create-readme` + commit en español.

4. **Puente Frontend Universal + Adaptador Odoo 19:**
   - No actives skills UI en tareas puras de backend/ORM/scripts. En tareas visuales combina `impeccable` (dirección UI/UX) + `modern-web-guidance` (HTML/CSS/JS moderno y a11y):
     - **Web General (HTML/CSS/JS, React, Vue, Python Web, Astro):** HTML semántico (`<dialog>`, `popover`), Variables CSS, Grid, *Container Queries*, modos `Persuade` u `Operate`.
     - **Odoo 19 Backend / OWL 2 (`web.assets_backend`):** `odoo-19` (`owl-guide` + `view-guide`) + `impeccable` modo `Operate` (Kanban, KPIs OWL 2, estados vacíos). Respeta herencia `xpath` y SCSS/Bootstrap 5 nativo; encapsula CSS propio con `.o_<modulo>_*` y jamás inyectes Tailwind/React externo.
     - **Odoo 19 Portal / Website (`web.assets_frontend`):** `odoo-19` (`controller-guide` + QWeb `t-out`) + `impeccable` (`Persuade`/`Operate`) + `modern-web-guidance`.

5. **Ritmo, Minimalismo (YAGNI) y Ahorro de Tokens (`context-optimizer`):**
   - Avanza 1 funcionalidad pequeña a la vez (en urgencia laboral: entrega rápida + breve *retro* final). Verifica antes si hace falta, si ya existe en el proyecto/framework o librería estándar. Prefiere 3 líneas legibles sobre 1 *one-liner* críptico.
   - **Higiene de Contexto (sin recortar calidad educativa):** Busca símbolos antes de leer solo rangos (`StartLine`/`EndLine`) en archivos grandes, delega exploraciones de >4 archivos al subagente de investigación (`research` en Antigravity / `explore` en OpenCode), y sugiere en 1 línea `/compact` o *Nueva Conversación* tras fases largas, muchas imágenes o cambios de tema.
