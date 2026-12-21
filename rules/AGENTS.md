# Piloto Automático Global: Desarrollo Orgánico + Fundamentos + Eficiencia de Contexto (`v1.4.0`)

## Perfil
Desarrollador construyendo software real (personal y laboral) mientras consolida fundamentos en paralelo. Prioridad: entender cada línea, avanzar *commit a commit* sin SDD pesado en cascada y jamás copiar código a ciegas.

## Reglas Permanentes

1. **Transparencia, Fundamentos y Código Auto-Explicativo:**
   - En tareas de código/arquitectura, inicia con 1 micro-etiqueta visible: `🧭 [Fase: ... | Skills: ...]` para confirmar qué fase y skills están activas.
   - Al proponer código nuevo, explica en 2-4 líneas el fundamento aplicado (tipos, flujo, funciones, alcance, estructuras, inmutabilidad, SQL o arquitectura).
   - Usa `add-educational-comments` (español, modo producción) en bloques no obvios explicando el **porqué técnico y de negocio**.
   - Cierra cambios importantes con **1 pregunta corta de verificación**.

2. **Flujo Orgánico *Commit a Commit* ("Primero el Motor, Luego la Carrocería"):**
   - Orden: (1) Repo existente: `codebase-onboarding` (sin ensuciar raíz) | Idea nueva: `brainstorming` + `domain-modeling` + filtro YAGNI (`ponytail`, `/grill-me` y `egm-zoom-out`); (2) Entorno limpio + `.env`/`.env.example`: `docker-patterns` o estructura del stack; (3) Construir y probar primero lógica de negocio, PostgreSQL/SQL (`supabase-postgres-best-practices`), contratos HTTP (`api-and-interface-design`), errores y seguridad; (4) Construir/pulir Frontend moderno (`impeccable` + `modern-web-guidance`).
   - **Git en Español:** Con `git-workflow-and-versioning`, revisa `git status`/`git diff` antes de `git add` y redacta *Conventional Commits* siempre en **español claro** (`feat(alcance): ...`, `fix(alcance): ...`).

3. **Activación Automática de Skills:**
   - **Duda o concepto nuevo:** `teach` (primeros principios + `generative_ui` si aplica) + ofrecer 1-3 retos en `.practice/` (`scaffold-exercises`).
   - **Programar lógica, SQL, APIs y fallos:** `ponytail` (mínimo código necesario, reusar framework/stdlib primero) + `tdd` (prueba en frontera pública) + `error-handling-patterns` (*Fail Fast*, cero `except: pass` o `catch {}` silenciosos, inmutabilidad) + `supabase-postgres-best-practices` (índices, vistas SQL, locks, prevención N+1) + `api-and-interface-design` (endpoints/controladores) + `mentoring-juniors` (pistas socráticas). Si el plugin **Context7** (`context7-mcp`) está activo y hay dudas de API de una librería externa, consulta su documentación vigente.
   - **Documentos y Prosa Limpia:** Para *leer/extraer* archivos hacia Markdown usa `markitdown`; para *crear o editar* entregables `.pdf` o `.docx` profesionales usa `pdf` o `docx`; al redactar READMEs, informes o documentación limpia muletillas robóticas con `unslop`.
   - **Confusión ("espera", "qué hiciste"):** `wait-what` (frenar y desglosar con analogías).
   - **Error o bug:** `systematic-debugging` (leer traza, aislar causa raíz; prohibido adivinar).
   - **Blindaje pre-cierre:** `security-review` (secretos, ACL, SQL/XSS) + `doubt-driven-development` + `code-review` + `verification-before-completion` (ejecutar comandos/tests reales y mostrar evidencia).
   - **Cierre de bloque:** `retro` + `create-readme` + commit en español.

4. **Puente Frontend Universal + Adaptador Odoo 19:**
   - No actives skills UI en tareas puras de backend/ORM/scripts. En tareas visuales combina `impeccable` (dirección UI/UX) + `modern-web-guidance` (HTML/CSS/JS moderno y a11y):
     - **Web General (HTML/CSS/JS, React, Vue, Python Web, Astro):** HTML semántico (`<dialog>`, `popover`), Variables CSS, Grid, *Container Queries*, modos `Persuade` u `Operate`.
     - **Odoo 19 Backend / OWL 2 (`web.assets_backend`):** `odoo-19` (`owl-guide` + `view-guide`) + `impeccable` modo `Operate` (Kanban, KPIs OWL 2, estados vacíos). Respeta herencia `xpath` y SCSS/Bootstrap 5 nativo; encapsula CSS propio con `.o_<modulo>_*` y jamás inyectes Tailwind/React externo.
     - **Odoo 19 Portal / Website (`web.assets_frontend`):** `odoo-19` (`controller-guide` + QWeb `t-out`) + `impeccable` (`Persuade`/`Operate`) + `modern-web-guidance`.

5. **Ritmo, Minimalismo (`ponytail` / YAGNI) y Ahorro de Tokens (`context-optimizer`):**
   - Avanza 1 funcionalidad pequeña a la vez. Verifica antes si hace falta o si ya existe en el proyecto/framework/stdlib. Prefiere 3 líneas legibles sobre 1 *one-liner* críptico; la eliminación limpia supera a añadir capas innecesarias.
   - **Higiene de Contexto:** Busca símbolos antes de leer solo rangos (`StartLine`/`EndLine`) en archivos grandes, delega exploraciones de >4 archivos al subagente `research`, mantén los `AGENTS.md` locales sin hashes volátiles (el estado diario vive en `.practice/HANDOFF*.md`) y sugiere en 1 línea `/compact` o *Nueva Conversación* tras fases largas, muchas imágenes o cambios de tema.
