# Guía Maestra (`v1.4.0`): Modelos (`Gemini Helium`), Context7, 35 Skills, Frontend y Flujo de Desarrollo

Este documento es tu manual de referencia unificado para **Google Antigravity** (sincronizado entre tu PC Personal y tu PC del Trabajo). Todo tu entorno corre en **Piloto Automático** gracias a tu plugin global **`mi-estandar-dev`** (`v1.4.0`), que contiene:
- **1 Regla Global de Alta Densidad (`rules/AGENTS.md`):** Activa las herramientas por ti mientras hablas en español natural, te explica los fundamentos, evita código inflado (`ponytail`) y cuida tu cuota de tokens.
- **1 Cinturón de Seguridad Automático (`hooks.json` + `hooks/safety-guard.js`):** Pide confirmación antes de comandos destructivos (`git reset --hard`, `git push --force`, `git commit --no-verify`, `docker compose down -v`, `DROP TABLE`), subida accidental de `.practice/` o fugas de `.env`/llaves privadas.
- **35 Skills instaladas y optimizadas en tokens** (6 de aprendizaje, 22 universales de ingeniería/minimalismo/APIs/documentos/seguridad/contexto y 7 especialistas de PostgreSQL, Python, Odoo 19 y Frontend Moderno).
- **Plugin compañero `Context7` (Marketplace):** Consulta documentación oficial actualizada de cualquier librería en tiempo real sin gastar tokens en reposo.
- **10 Subagentes auditores** de **Elephant Goldfish (`egm-*`)**.

---

## 0. Brújula Diaria (Actualizada con `Gemini Helium` + `Orchestrator`)

### A. Qué Modelo y Nivel elegir en el menú de Antigravity

> **Novedad importante (`Gemini Helium` vs `Hydrogen`):** Google lanzó **`Gemini Helium`**, que iguala la inteligencia tope de `Hydrogen` consumiendo **>40 % menos tokens de salida**, completa turnos hasta **2x más rápido** y reduce **54 %** las lecturas repetidas de archivos. Ojo: `Helium` abre en nivel **`High` por defecto** (también tiene `Low`, `Medium` y `Extra`/`xhigh`). Te conviene configurar **`Gemini Helium` como Executor dentro de `Orchestrator`** (*Settings → Models → Orchestrator Settings*).

| Modelo en tu menú | Qué es exactamente | Cuándo elegirlo | Nivel recomendado |
| :--- | :--- | :--- | :--- |
| **`Orchestrator` (`Neon` o `Carbon` + Ejecutor `Helium`)** | **Equipo automático de 2 modelos:** el grande (*Neon/Carbon*) planifica y revisa; **`Gemini Helium`** ejecuta rápido el código, búsquedas y tests. | **Tu nuevo modo estrella diario (70–80 % del tiempo):** desarrollar funcionalidades de varios pasos, editar modelos/vistas y correr verificaciones estirando al máximo tu cuota. | Configurar en *Settings → Models → Orchestrator Settings* |
| **`Gemini Helium`** *(reemplaza a Hydrogen)* | Motor veloz y ultra-eficiente de nueva generación (con 4 niveles hasta `Extra`). | Tareas directas sin planificación pesada: escribir tests de funciones claras, ajustes XML, scripts, renombrados, documentación o subagentes rápidos. *(Deja `Hydrogen` solo como respaldo si `Helium` no aparece).* | **`Low`/`Medium`** (mecánico) o **`High`** (default, código rápido) |
| **`Gemini 4 Neon`** | Equilibrio sólido en un solo modelo. | Cuando quieres programar paso a paso en un único modelo conversando con tu mentor (`tdd` + `mentoring-juniors`). | **`Medium`** (`High` si la lógica se complica) |
| **`Gemini 4 Carbon`** | El cerebro más profundo de Google (Tu "Profesor Senior"). | Entender un repo nuevo (`codebase-onboarding`), aprender teoría desde cero (`teach`), diseñar arquitectura compleja (`domain-modeling`) o resolver bugs difíciles. | **`High`** (o `Medium` para mayor agilidad) |
| **`Claude Sonnet 5.5`** | Modelo ágil de Anthropic (**bolsa de cuota independiente**). | Excelente para **diseño Frontend/UI (`impeccable`)**, OWL/CSS, redacción limpia o seguir trabajando sin tocar tu cuota Gemini. | **`Medium`** (`High` al refactorizar) |
| **`Claude Opus 5.5`** | Modelo pesado de Anthropic (**bolsa de cuota independiente**). | Segunda opinión senior independiente para auditar decisiones críticas de arquitectura, seguridad o `code-review`. | **`Medium`** o **`High`** |

---

### B. ¿Para qué sirve el plugin `Context7` que instalaste?
Imagina que un modelo de IA estudió con libros impresos hace meses: si una librería (como **OWL 2, FastAPI, Playwright, Prisma, Chart.js o Python**) sacó cambios recientes, un modelo sin ayuda puede inventar funciones viejas. **Context7** es como **abrir el manual oficial actualizado del fabricante en la página exacta** justo cuando programas: cuesta `0` tokens mientras no lo usas, y solo se activa cuando consultas o programas con librerías externas para traerte ejemplos oficiales vigentes.

---

### C. Atajos del Editor y Regla de los 4 Momentos ("Primero el Motor, Luego la Carrocería")

* **`Ctrl + →` en el editor:** Acepta el autocompletado **palabra por palabra** para leer y entender cada parte.
* **`Ctrl + I` sobre código seleccionado:** Pide explicar o ajustar únicamente esas líneas.

```mermaid
flowchart LR
    M1["1. ENTENDER Y PREPARAR\n(Carbon High)\n• Repo existente: codebase-onboarding\n• Idea nueva: /grill-me + domain-modeling + ponytail\n• Entorno limpio: docker-patterns + .env\n• Teoría nueva: teach + scaffold-exercises"]
    M2["2. LÓGICA Y DATOS (EL MOTOR)\n(Orchestrator con Helium / Neon Medium)\n• Minimalismo: ponytail (-50% código inútil)\n• Lógica + Tests: tdd + error-handling-patterns\n• SQL/Postgres: supabase-postgres-best-practices\n• Odoo 19 / APIs: odoo-19 + api-and-interface-design"]
    M3["3. CARROCERÍA Y ENTREGABLES\n(Carbon High / Claude Sonnet 5.5)\n• UI/UX Web u Odoo: impeccable + modern-web-guidance\n• Reportes PDF / Word: pdf + docx\n• Prosa sin clichés IA: unslop"]
    M4["4. BLINDAJE Y CIERRE MULTI-PC\n(Orchestrator / Neon Medium)\n• Seguridad y bordes: security-review + doubt-driven-development\n• Evidencia real: verification-before-completion\n• Memoria y Traspaso: retro + HANDOFF + commit en español"]
    M1 --> M2 --> M3 --> M4
```

---

## 1. Catálogo Completo de tus 35 Skills en `mi-estandar-dev` (`v1.4.0`)

### Grupo 1: Aprendizaje de Fundamentos y Código Auto-Explicativo (6 Skills)
| # | Skill | ¿En qué te ayuda? | Cómo pedirla de forma natural |
| :-: | :--- | :--- | :--- |
| 1 | **`teach`** | Explica un fundamento desde cero con analogías, widgets interactivos (`generative_ui`) o lecciones en `.practice/lessons/`. | *"No sé qué es [concepto], enséñamelo desde cero."* |
| 2 | **`scaffold-exercises`** | Crea de 1 a 3 mini-retos aislados en `.practice/` con huecos `TODO` y pruebas automatizadas. | *"Créame 2 ejercicios cortos para practicar este tema."* |
| 3 | **`mentoring-juniors`** | Tutor socrático: te guía con pistas progresivas y preguntas en vez de darte código sin explicación. | *"Guíame con pistas para resolver esta función."* |
| 4 | **`wait-what`** | Freno de emergencia: detiene el avance y desglosa paso a paso un cambio que pasó rápido. | *"¡Espera! No entendí qué hiciste en esas líneas."* |
| 5 | **`add-educational-comments`** | Añade comentarios limpios en español explicando el *porqué técnico y de negocio* de los bloques no obvios. | *"Comenta este archivo en español explicando el porqué."* |
| 6 | **`retro`** | Cierre de sesión: resume fundamentos aprendidos, bugs superados y 1 pregunta de memoria. | *"Hagamos cierre y retrospectiva de lo aprendido hoy."* |

### Grupo 2: Ingeniería Universal, Minimalismo, APIs, Documentos, Seguridad y Tokens (22 Skills)
| # | Skill | ¿En qué te ayuda exactamente? | Cómo pedirla de forma natural |
| :-: | :--- | :--- | :--- |
| 7 | **`ponytail`** *(Nueva)* | **Modo "Senior Práctico" (-50 % código inflado):** Resuelve toda la tarea con el diff más corto y legible posible, reutilizando funciones nativas del proyecto/Odoo/stdlib antes de inventar capas o dependencias. | *"Resolvamos esto en modo ponytail: la solución más simple y limpia que cumpla todo."* |
| 8 | **`codebase-onboarding`** | Escanea un repositorio o addon desconocido del trabajo y genera un Mapa de Bienvenida claro sin ensuciar la raíz. | *"Acabo de abrir este proyecto, hazme un mapa para entenderlo."* |
| 9 | **`brainstorming`** | Aterriza alcance mínimo (MVP), requisitos y opciones antes de programar algo nuevo. | *"Hagamos lluvia de ideas para aterrizar esta funcionalidad."* |
| 10 | **`domain-modeling`** | Traduce las reglas del negocio real a entidades, tablas, campos y relaciones (`GLOSSARY.md` / ADRs). | *"Modelemos qué tablas/modelos y relaciones necesita este negocio."* |
| 11 | **`api-and-interface-design`** *(Nueva)* | **Diseño de contratos HTTP/REST/RPC:** Define rutas claras, códigos de error consistentes (`400/403/404/422`), validación en frontera e idempotencia (ideal para `@http.route` en Odoo o APIs Python/Web). | *"Diseñemos primero el contrato y errores de este endpoint/controlador."* |
| 12 | **`writing-plans`** | Divide una tarea mediana/grande en pasos pequeños, verificables y comiteables uno por uno. | *"Divide este desarrollo en pasos pequeños commit a commit."* |
| 13 | **`docker-patterns`** | Crea entornos `Dockerfile` y `docker-compose.yml` reproducibles entre Casa y Trabajo. | *"Prepara un entorno Docker limpio con PostgreSQL para este proyecto."* |
| 14 | **`tdd`** | Ciclo Rojo → Verde: escribe primero la prueba sobre la interfaz pública y luego el código mínimo. | *"Programemos esta regla escribiendo primero su test."* |
| 15 | **`error-handling-patterns`** | Validaciones tempranas (*Fail Fast*) y excepciones claras sin `except: pass` silenciosos. | *"Apliquemos manejo de errores limpio y mensajes claros."* |
| 16 | **`systematic-debugging`** | Lee la traza completa, aísla la causa raíz y verifica hipótesis (prohibido adivinar). | *"Me salió este error, busquemos la causa raíz."* |
| 17 | **`security-review`** | Audita `.env`, prevención de SQL Injection, permisos ACL/`ir.rule`, escape `t-out`/XSS y logs seguros. | *"Haz una revisión de seguridad y permisos antes de guardar."* |
| 18 | **`doubt-driven-development`** | Busca casos borde traicioneros (nulos, fechas vencidas, negativos, permisos de operador vs admin). | *"¿En qué casos extremos de la vida real podría fallar esto?"* |
| 19 | **`verification-before-completion`** | Exige correr comandos/tests reales y mostrar evidencia antes de afirmar que algo está listo. | *"Ejecuta las verificaciones y muéstrame la evidencia."* |
| 20 | **`code-review`** | Revisión en dos ejes independientes: estándares/olores de código y cumplimiento exacto del requerimiento. | *"Haz un code-review completo a mis cambios actuales."* |
| 21 | **`create-readme`** | Redacta un `README.md` profesional con arquitectura, setup, variables y pruebas. | *"Actualiza el README del proyecto."* |
| 22 | **`unslop`** *(Nueva)* | **Limpiador de prosa robótica de IA:** Elimina muletillas artificiales, exceso de adjetivos y frases de relleno en tus READMEs, documentación técnica, correos o informes académicos. | *"Pásale unslop a este texto/README para que suene directo y humano."* |
| 23 | **`git-workflow-and-versioning`** | Higiene `git status`/`git diff`, commits atómicos y *Conventional Commits* en español. | *"Revisemos el diff y hagamos un commit limpio en español."* |
| 24 | **`find-skills`** | Descubre y audita skills en `skills.sh` verificando instalaciones, fuente oficial y cero duplicidad. | *"Busca con find-skills si hay algo confiable para [tema]."* |
| 25 | **`markitdown`** | **LECTURA de archivos:** Convierte PDFs, Word, Excel, PowerPoint o videos de YouTube a Markdown limpio para analizarlos. | *"Convierte este requerimiento en Excel/PDF a Markdown."* |
| 26 | **`pdf`** *(Nueva)* | **CREACIÓN y manipulación de PDFs:** Genera reportes PDF limpios en Python (`reportlab`, `pypdf`, `pdfplumber`), une/divide páginas, rellena formularios y evita glifos rotos. | *"Generemos o procesemos este archivo PDF con formato limpio."* |
| 27 | **`docx`** *(Nueva)* | **CREACIÓN y edición de Word (`.docx`):** Construye o edita documentos Word profesionales (portadas, tablas con anchos exactos, índice automático TOC, márgenes APA/UNEXPO, control de cambios y validación XML). | *"Editemos o generemos este informe en formato Word (.docx)."* |
| 28 | **`context-optimizer`** | Audita duplicados de tokens, enruta a `Gemini Helium` + `Orchestrator`, aplica lectura quirúrgica y gestiona traspasos Casa ↔ Trabajo en `.practice/`. | *"Audita los tokens de esta PC o preparemos el HANDOFF de cierre."* |

### Grupo 3: Especialistas de Base de Datos, Stack y Frontend Moderno (7 Skills)
| # | Skill | Dominio | ¿En qué te ayuda exactamente? |
| :-: | :--- | :--- | :--- |
| 29 | **`supabase-postgres-best-practices`** *(Nueva)* | **PostgreSQL / SQL (Odoo 19 + Web)** | **Guía oficial de rendimiento PostgreSQL:** diseño de esquemas y tipos de columnas, índices parciales/compuestos, vistas SQL (`_auto = False`), diagnóstico con `EXPLAIN`, prevención de bloqueos (*locks*) y consultas N+1. |
| 30 | **`python-project-structure`** | Python Puro / APIs | Estructura `src/`, `tests/`, `.venv` y `pyproject.toml`. *(En addons Odoo manda `odoo-19`)*. |
| 31 | **`python-code-style`** | Todo Python | PEP 8, nombres claros `snake_case`, *type hints* y *docstrings*. |
| 32 | **`python-anti-patterns`** | Todo Python | Evita trampas clásicas de Python (argumentos mutables por defecto, fugas de recursos, imports circulares). |
| 33 | **`odoo-19`** | **Odoo 19 Enterprise** | 18 guías oficiales de Odoo 19: ORM, `models.Constraint`, decoradores, vistas XML/XPath, OWL 2, QWeb, ACL/`ir.rule`, reportes y tests. |
| 34 | **`impeccable`** | **Frontend / UI-UX** | Director de Diseño Visual (`v4.8.1`): modos `Operate`, `Persuade`, `Read`, `Experience` + comandos anti-diseño genérico (`craft-floor`, `shape`, `critique`, `quieter`, `distill`, `polish`). |
| 35 | **`modern-web-guidance`** | **Plataforma Web** | Estándares modernos de HTML semántico, CSS (Variables, Grid, Container Queries, Dark Mode) y JS accesible. |

---

## 2. Diagrama Maestro del Flujo Integrado (`v1.4.0`)

```mermaid
flowchart TD
    subgraph F1 ["FASE 1: Aterrizaje y Diseño — Gemini 4 Carbon (High)"]
        A0["¿Requerimiento en PDF/Excel/Word? -> markitdown"]
        A1{"¿Proyecto existente\no desde cero?"}
        A2["Existente: codebase-onboarding\n+ leer .practice/HANDOFF*.md"]
        A3["Nuevo: /grill-me + brainstorming + domain-modeling\n+ filtro ponytail / egm-zoom-out (YAGNI)"]
        A0 --> A1
        A1 -- "Existente" --> A2
        A1 -- "Desde cero" --> A3
    end

    subgraph F2 ["FASE 2: Plan, Entorno y Nivelación — Carbon (High) / Orchestrator"]
        B1["writing-plans (Pasos pequeños commit a commit)"]
        B2["Entorno limpio: docker-patterns + .env / .env.example"]
        B3["¿Concepto nuevo? -> teach (+ generative_ui) + scaffold-exercises"]
        A2 --> B1
        A3 --> B1
        B1 --> B2 --> B3
    end

    subgraph F3 ["FASE 3: El Motor (Lógica, PostgreSQL y APIs) — Orchestrator (Planner + Helium)"]
        C1["ponytail (mínimo código) + tdd + error-handling-patterns\n• PostgreSQL/SQL: supabase-postgres-best-practices\n• Odoo 19 / HTTP: odoo-19 + api-and-interface-design + Context7"]
        C2["add-educational-comments (Porqué técnico y de negocio en español)"]
        C3{"¿Duda o Error?"}
        C4["wait-what (explicar) o systematic-debugging (causa raíz)"]
        B3 --> C1 --> C2 --> C3
        C3 -- "Sí" --> C4 --> C1
    end

    subgraph F4 ["FASE 4: Carrocería UI y Entregables — Carbon / Claude Sonnet 5.5 / Helium"]
        D1["• Web / Odoo 19 UI: impeccable (Operate / Persuade) + modern-web-guidance\n• Documentos PDF o Word (.docx): pdf / docx\n• Textos, informes y READMEs sin clichés IA: unslop"]
        C3 -- "Motor listo" --> D1
    end

    subgraph F5 ["FASE 5: Blindaje, Evidencia y Sincronización Casa-Trabajo"]
        E1["security-review + doubt-driven-development + code-review"]
        E2["verification-before-completion (Tests reales + /browser si hay UI)"]
        E3["retro + create-readme + git-workflow-and-versioning (commit en español)\n+ actualizar .practice/HANDOFF y correr 2-salir.ps1"]
        D1 --> E1 --> E2 --> E3
    end
```
