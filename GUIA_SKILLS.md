# Guía Maestra: Modelos, Comandos, Skills, Frontend y Flujo de Desarrollo

Este documento es tu manual de referencia unificado para **Google Antigravity** (sincronizado entre tu PC Personal y tu PC del Trabajo). Todo tu entorno corre en **Piloto Automático** gracias a tu plugin global **`mi-estandar-dev`** (`v1.3.0`), que contiene:
- **1 Regla Global de Alta Densidad (`rules/AGENTS.md`):** Activa las herramientas por ti mientras hablas en español natural, te explica siempre los fundamentos y cuida tu cuota de tokens.
- **1 Cinturón de Seguridad Automático (`hooks.json`):** Te pide confirmación antes de ejecutar comandos destructivos (`git reset --hard`, `git push --force`, `docker compose down -v`) o si intentas subir un archivo `.env` con secretos a Git.
- **29 Skills instaladas y optimizadas en tokens** (6 de aprendizaje, 17 universales de ingeniería/entornos/seguridad/contexto y 6 especialistas por stack: Python, Odoo 19 y Frontend Moderno).
- **6 Comandos `/` nativos** del chat de Antigravity.
- **10 Subagentes auditores** del plugin **Elephant Goldfish (`egm`)**.

---

## 0. Brújula Diaria (Para NO tener que memorizar nada)

### A. Qué Modelo y Nivel elegir en el menú de Antigravity

| Modelo en tu menú | Qué es exactamente | Cuándo elegirlo | Nivel recomendado |
| :--- | :--- | :--- | :--- |
| **`Gemini 4 Neon`** | Equilibrio ideal entre inteligencia, rapidez y ahorro de cuota. | **Tu modelo por defecto (80% del tiempo):** programar modelos/funciones, hacer `tdd` y avanzar con tu mentor. | **`Medium`** (`High` si una lógica se complica) |
| **`Gemini 4 Carbon`** | El cerebro más profundo de Google (Tu "Profesor Senior"). | Entender un repo nuevo (`codebase-onboarding`), aprender teoría (`teach`), diseñar arquitectura/UI o resolver un bug difícil. | **`High`** (o `Medium` para mayor agilidad) |
| **`Gemini 4 Hydrogen`** | Motor ultraligero y casi instantáneo. | Tareas mecánicas: renombrar variables, formatear archivos, generar datos XML/JSON de prueba o dudas rápidas de sintaxis. | **`Low`** o **`Medium`** |
| **`Orchestrator (Neon / Carbon / Argon)`** | **Equipo automático de 2 modelos:** el grande (*Neon/Carbon/Argon*) planifica y supervisa; *Hydrogen* ejecuta rápido el código y comandos. | Cuando vas a ejecutar un plan de varios pasos seguidos (levantar entorno Docker, correr pruebas y editar varios archivos) **ahorrando mucha cuota**. | Automático (se regula solo) |
| **`Claude Sonnet 5.5`** | Modelo ágil de Anthropic (**bolsa de cuota independiente**). | Excelente para **diseño Frontend/UI (`impeccable`)**, OWL/CSS, redacción limpia o seguir trabajando cuidando tu barra de cuota Gemini. | **`Medium`** (`High` al refactorizar) |
| **`Claude Opus 5.5`** | Modelo pesado de Anthropic (**bolsa de cuota independiente**). | Segunda opinión senior independiente para auditar decisiones críticas de arquitectura, seguridad o `code-review`. | **`Medium`** o **`High`** |

---

### B. Atajos del Editor y Regla de los 4 Momentos ("Primero el Motor, Luego la Carrocería")

* **`Ctrl + →` en el editor:** Acepta el autocompletado **palabra por palabra** para leer y entender cada parte (evita presionar `Tab` a ciegas en bloques largos).
* **`Ctrl + I` sobre código seleccionado:** Pide explicar o ajustar únicamente esas líneas.

```mermaid
flowchart LR
    M1["1. ENTENDER Y PREPARAR\n(Carbon High)\n• Repo existente: codebase-onboarding\n• Idea nueva: /grill-me + domain-modeling\n• Entorno limpio: docker-patterns + .env\n• Teoría nueva: teach + scaffold-exercises"]
    M2["2. LÓGICA DE NEGOCIO (EL MOTOR)\n(Neon Medium / Orchestrator)\n• Lógica + Tests: tdd + mentoring-juniors\n• En Odoo 19: odoo-19 (modelos/ACL)\n• Manejo de fallos: error-handling-patterns\n• Comentarios claros: add-educational-comments"]
    M3["3. FRONTEND MODERNO (LA CARROCERÍA)\n(Carbon High / Claude Sonnet 5.5)\n• Dirección visual UX/UI: impeccable\n• Estándares HTML/CSS/JS: modern-web-guidance\n• Adaptado al stack (Web puro u Odoo 19)"]
    M4["4. BLINDAJE Y CIERRE\n(Carbon High / Neon Medium)\n• Seguridad y bordes: security-review + doubt-driven-development\n• Evidencia real: verification-before-completion\n• Memoria y Git: retro + commit en español"]
    M1 --> M2 --> M3 --> M4
```

---

## 1. Diferencia entre Comandos `/`, Skills, Hooks y Subagentes EGM

| Tipo | Cómo funciona | Quién lo activa |
| :--- | :--- | :--- |
| **Comandos Slash (`/`)** | Escribes `/` al inicio del mensaje (`/grill-me`, `/plan`, `/boost`, `/browser`, `/learn`, `/compact`). | **Tú** desde el chat. |
| **Skills (`mi-estandar-dev`)** | Hablas en español normal; tu Piloto Automático (`AGENTS.md`) elige la skill adecuada. | **El Agente automáticamente** (o tú si la nombras). |
| **Hooks (`hooks.json`)** | Vigila en segundo plano antes de ejecutar comandos en terminal (`PreToolUse`). | **Antigravity automáticamente** para proteger tu entorno. |
| **Subagentes EGM (`egm-*`)** | Revisores independientes con mente fresca para auditar planes, arquitectura o READMEs. | **El Agente** cuando pedimos auditoría. |

---

## 2. Catálogo Completo de tus 29 Skills en `mi-estandar-dev`

### Grupo 1: Aprendizaje de Fundamentos y Código Auto-Explicativo (6 Skills — Cualquier Lenguaje)
| # | Skill | ¿En qué te ayuda como Junior? | Cómo pedirla de forma natural |
| :-: | :--- | :--- | :--- |
| 1 | **`teach`** | Explica un fundamento desde cero con analogías cotidianas (sin ensuciar la raíz de tu repositorio). | *"No sé qué es [concepto], enséñamelo desde cero."* |
| 2 | **`scaffold-exercises`** | Crea de 1 a 3 mini-retos aislados en `.practice/` con huecos `TODO` y pruebas para entrenar tu memoria muscular. | *"Créame 2 ejercicios cortos para practicar este tema."* |
| 3 | **`mentoring-juniors`** | Tutor socrático: te guía con pistas y preguntas para que tú deduzcas la solución en vez de copiar a ciegas. | *"Guíame con pistas para resolver esta función."* |
| 4 | **`wait-what`** | Freno de emergencia: detiene todo y desglosa línea por línea un cambio que pasó muy rápido. | *"¡Espera! No entendí qué hiciste en esas líneas."* |
| 5 | **`add-educational-comments`** | Añade comentarios limpios en español explicando el *porqué técnico y de negocio* de los bloques clave. | *"Comenta este archivo en español para entender el porqué de cada parte."* |
| 6 | **`retro`** | Cierre de sesión: resume los fundamentos que aprendiste hoy, los errores superados y te hace 1 pregunta de memoria. | *"Hagamos cierre y retrospectiva de lo aprendido hoy."* |

### Grupo 2: Ingeniería Universal, Entornos, Seguridad y Ahorro de Tokens (17 Skills — Cualquier Lenguaje)
| # | Skill | ¿En qué te ayuda exactamente? | Cómo pedirla de forma natural |
| :-: | :--- | :--- | :--- |
| 7 | **`codebase-onboarding`** | **(Nueva - ECC)** Escanea un repositorio o módulo ajeno del trabajo y te arma un Mapa de Bienvenida en 2 minutos. | *"Acabo de abrir este proyecto, hazme un mapa para entender cómo funciona."* |
| 8 | **`brainstorming`** | Explora alcance mínimo (MVP), requisitos y opciones antes de escribir código nuevo. | *"Hagamos lluvia de ideas para aterrizar esta funcionalidad."* |
| 9 | **`domain-modeling`** | Traduce el problema real del negocio a entidades de datos, campos y relaciones (`GLOSSARY.md` / ADRs). | *"Modelemos qué tablas/modelos y relaciones necesita este negocio."* |
| 10 | **`writing-plans`** | Divide una tarea grande en pasos pequeños, ordenados y comiteables uno por uno. | *"Divide este desarrollo en pasos pequeños verificables."* |
| 11 | **`docker-patterns`** | **(Nueva - ECC)** Crea entornos `Dockerfile` y `docker-compose.yml` (ej. Odoo 19 + PostgreSQL o Web + DB) idénticos en Casa y Trabajo. | *"Prepara un entorno Docker limpio con PostgreSQL para este proyecto."* |
| 12 | **`tdd`** | Ciclo Rojo → Verde: escribe primero la prueba sobre la interfaz pública y luego el código mínimo que la pase. | *"Programemos esta regla de negocio escribiendo primero su prueba."* |
| 13 | **`error-handling-patterns`** | Diseña validaciones tempranas (*Fail Fast*) y manejo de excepciones sin tragarse errores en silencio (`except: pass`). | *"Apliquemos manejo de errores limpio y mensajes claros al usuario."* |
| 14 | **`systematic-debugging`** | Diagnostica fallos leyendo la traza real, aislando el origen y probando una hipótesis (prohibido cambiar cosas al azar). | *"Me salió este error en consola, busquemos la causa raíz."* |
| 15 | **`security-review`** | **(Nueva - ECC)** Audita variables `.env`, prevención de SQL Injection, permisos ACL/Record Rules, escape `t-out`/XSS y logs seguros. | *"Haz una revisión de seguridad, permisos y secretos antes de guardar."* |
| 16 | **`doubt-driven-development`** | Cuestiona código que "ya parece funcionar" buscando casos borde (nulos, negativos, concurrencia, permisos). | *"¿En qué casos extremos de la vida real podría fallar esto?"* |
| 17 | **`verification-before-completion`** | Prohibido decir "ya quedó listo" sin ejecutar los tests/comandos reales y ver la evidencia en consola. | *"Ejecuta las pruebas y muéstrame la evidencia real de que pasa."* |
| 18 | **`code-review`** | Revisa tus cambios en dos ejes independientes: estándares/olores de código y cumplimiento del objetivo pedido. | *"Haz un code-review completo a mis cambios actuales."* |
| 19 | **`create-readme`** | Redacta un `README.md` profesional con arquitectura, instalación, variables `.env.example` y comandos de prueba. | *"Actualiza el README para que cualquiera pueda levantar el proyecto."* |
| 20 | **`git-workflow-and-versioning`**| Higiene pre-commit (`git status`/`git diff`), commits atómicos y *Conventional Commits* en español. | *"Revisemos el diff y hagamos un commit limpio en español."* |
| 21 | **`find-skills`** | Busca skills en `skills.sh` verificando descargas, reputación y que no dupliquen lo que ya tienes. | *"Busca con find-skills si hay algo confiable para [tema]."* |
| 22 | **`markitdown`** | Convierte PDFs, Word, Excel o requerimientos de clientes a Markdown limpio para trabajarlos con el agente. | *"Convierte este requerimiento en PDF/Excel a Markdown."* |
| 23 | **`context-optimizer`** | **(Nueva - Optimización)** Audita duplicados de skills/reglas en Casa o Trabajo, aplica lectura quirúrgica de código, delega búsquedas grandes a `research` y avisa cuándo usar `/compact` o abrir chat nuevo. | *"Audita el gasto de tokens y duplicados de esta PC."* |

### Grupo 3: Especialistas por Stack y Frontend Moderno (6 Skills — Activación Inteligente por Dominio)
| # | Skill | Dominio | ¿En qué te ayuda exactamente? |
| :-: | :--- | :--- | :--- |
| 24 | **`python-project-structure`**| Python Puro / APIs | Estructura limpia `src/`, `tests/`, `.venv` y `pyproject.toml`. *(En Odoo cede el mando a `odoo-19`)*. |
| 25 | **`python-code-style`** | Todo Python | Cumplimiento de PEP 8, nombres claros `snake_case`, *type hints* y *docstrings*. |
| 26 | **`python-anti-patterns`** | Todo Python | Evita trampas clásicas de Python (mutables por defecto `def f(x=[])`, fugas de recursos, imports circulares). |
| 27 | **`odoo-19`** | **Odoo 19** | 18 guías oficiales de Odoo 19: ORM, `models.Constraint`, decoradores, vistas XML/XPath, OWL 2, QWeb, ACL/ir.rule y tests. |
| 28 | **`impeccable`** | **Frontend / UI-UX (Todos los proyectos)** | Director de Diseño Visual: define el modo (`Operate` vs `Persuade`), jerarquía, tipografía, color, estados vacíos, micro-animaciones y pulido (`shape`, `critique`, `polish`). |
| 29 | **`modern-web-guidance`** | **Frontend Web (Todos los proyectos)** | Ingeniero de Plataforma Web: aplica las APIs modernas de HTML, CSS (Variables, Grid, Container Queries, Dark Mode) y JS accesible sin parches obsoletos. |

---

## 3. Cómo Integrar `impeccable` + `modern-web-guidance` en TODOS tus Proyectos (y en Odoo 19 sin romperlo)

El secreto profesional es **construir en dos tiempos ("Primero el Motor, Luego la Carrocería")** y usar un **Puente Adaptador según el proyecto**:

1. **Roles complementarios (nunca se pisan):**
   * **`impeccable` decide el DISEÑO y la EXPERIENCIA:** ¿Es una herramienta operativa diaria (modo **`Operate`**: limpia, escaneable, rápida de usar) o una página/portal para deslumbrar y convencer al cliente (modo **`Persuade`**: audaz, moderna, memorable)?
   * **`modern-web-guidance` decide la TÉCNICA WEB:** Consulta cómo implementar modales, tablas responsivas, grillas CSS, animaciones fluidas y accesibilidad con estándares web actuales.

2. **Cómo se adaptan automáticamente a los 3 escenarios donde trabajas:**

| Escenario | Qué hace el agente al llegar a la Fase Frontend | Regla de Oro Técnica |
| :--- | :--- | :--- |
| **1. Proyecto Web General** *(React, HTML/CSS/JS, Python FastAPI/Flask, Astro, etc.)* | Usa **`impeccable`** (`shape` $\rightarrow$ diseño $\rightarrow$ `polish`) + **`modern-web-guidance`** con libertad total de diseño moderno. | HTML semántico nativo, Variables CSS (*design tokens*), Grid/Container Queries y cero librerías innecesarias. |
| **2. Odoo 19 — Pantallas Internas ERP / Vistas y Componentes OWL 2** | Usa **`odoo-19`** (`view-guide` + `owl-guide`) + **`impeccable` en modo `Operate`**. Crea tarjetas Kanban modernas, *dashboards* de indicadores (KPIs) en OWL 2, cintas de estado (*ribbons*), badges de color semántico y estados vacíos claros. | Inyecta en `web.assets_backend`, respeta herencia `xpath` y variables SCSS/Bootstrap 5 de Odoo. **Todo CSS propio lleva prefijo `.o_<tu_modulo>_*`** para no desconfigurar el resto de Odoo. Jamás mezcla Tailwind/React externo en vistas backend. |
| **3. Odoo 19 — Portal del Cliente / Website / Vitrina Moderna** *(Para lucir tu módulo hacia afuera)* | Usa **`odoo-19`** (`controller-guide` + QWeb) + **`impeccable` en modo `Persuade` / `Operate`** + **`modern-web-guidance`**. Construye páginas web, portales interactivos o paneles públicos con diseño moderno e increíble conectados en vivo a tus modelos de Odoo. | Inyecta en `web.assets_frontend`, usa SCSS moderno con variables, *Container Queries*, micro-transiciones limpias y escape seguro `t-out`. |

---

## 4. Diagrama Maestro del Flujo Integrado (De Principio a Fin)

```mermaid
flowchart TD
    subgraph F1 ["FASE 1: Aterrizaje y Diseño de Negocio — Gemini 4 Carbon (High)"]
        A1{"¿Proyecto existente\no desde cero?"}
        A2["Existente: codebase-onboarding\n(Mapa del repo o addon en 2 min)"]
        A3["Nuevo: /grill-me + brainstorming + domain-modeling\n+ filtro egm-zoom-out (YAGNI)"]
        A1 -- "Existente" --> A2
        A1 -- "Desde cero" --> A3
    end

    subgraph F2 ["FASE 2: Plan, Entorno y Nivelación — Carbon (High) / Orchestrator"]
        B1["writing-plans (Pasos pequeños commit a commit)"]
        B2["Entorno limpio: docker-patterns + .env / .env.example\n(Estructura Odoo 19 addon o Python/Web)"]
        B3["¿Concepto nuevo? -> teach + scaffold-exercises en .practice/"]
        A2 --> B1
        A3 --> B1
        B1 --> B2 --> B3
    end

    subgraph F3 ["FASE 3: El Motor (Lógica de Negocio y Datos) — Gemini 4 Neon (Medium)"]
        C1["tdd + mentoring-juniors + error-handling-patterns\n(En Odoo 19: modelos ORM, constraints, lógica y tests)"]
        C2["add-educational-comments (Porqué técnico y de negocio en español)"]
        C3{"¿Duda o Error?"}
        C4["wait-what (explicar) o systematic-debugging (causa raíz)"]
        B3 --> C1 --> C2 --> C3
        C3 -- "Sí" --> C4 --> C1
    end

    subgraph F4 ["FASE 4: La Carrocería (Frontend Moderno) — Carbon (High) / Claude Sonnet 5.5"]
        D1["impeccable (shape -> diseño -> polish) + modern-web-guidance\n• Web General: HTML/CSS/JS moderno completo\n• Odoo 19 ERP: OWL 2 + Kanban/KPIs limpios (.o_modulo_*)\n• Odoo 19 Portal/Web: Vitrina moderna en web.assets_frontend"]
        C3 -- "Motor listo" --> D1
    end

    subgraph F5 ["FASE 5: Blindaje, Evidencia y Cierre — Carbon (High) / Neon (Medium)"]
        E1["security-review (ACL/ir.rule, .env, SQL/XSS)\n+ doubt-driven-development + code-review"]
        E2["verification-before-completion\n(Correr tests/vistas reales + /browser si hay UI)"]
        E3["create-readme + retro + git-workflow-and-versioning\n(Commit atómico en español protegido por hooks.json)"]
        D1 --> E1 --> E2 --> E3
    end
```

---

## 5. Ejemplo Práctico Paso a Paso: Construyendo un Módulo en Odoo 19 (o Proyecto Web) con este Flujo

Imagina que en el trabajo (o para tu portafolio) vas a crear un sistema de **Gestión y Portal de Garantías de Clientes**:

1. **Entender el terreno (`codebase-onboarding` o `/grill-me` + `domain-modeling`):**  
   *"Revisa este repositorio de Odoo 19 con `codebase-onboarding` y modelemos la entidad Garantía (`garantia.solicitud`), sus estados y reglas."*
2. **Preparar el entorno (`docker-patterns`):**  
   *"Levantemos o verifiquemos el entorno local Odoo 19 + PostgreSQL con variables limpias en `.env`."*
3. **Construir primero el Motor (`odoo-19` + `tdd` + `error-handling-patterns` + `security-review`):**  
   *"Programemos paso a paso el modelo, sus validaciones (`@api.constrains`), sus permisos en `ir.model.access.csv` y sus pruebas unitarias (`TransactionCase`), comentando el porqué en español."* *(Hacemos el primer commit del motor).*
4. **Vestirlo con una Interfaz Increíble (`impeccable` + `modern-web-guidance` + `odoo-19`):**  
   * **Para el equipo interno (ERP):** *"Ahora diseñemos con `impeccable` (modo `Operate`) y `odoo-19` una vista Kanban moderna, un formulario súper claro con barra de estado y un mini-panel OWL 2 con los indicadores del mes."*
   * **Para el cliente final (Portal/Web):** *"Y creemos en `controllers/` + QWeb frontend una página pública moderna usando `impeccable` (modo `Persuade`) y `modern-web-guidance` donde el cliente consulte el estado de su garantía con un diseño visual impecable."*
5. **Verificar con evidencia y cerrar (`verification-before-completion` + `retro` + `git-workflow-and-versioning`):**  
   *"Ejecutemos los tests reales, verifiquemos en navegador (`/browser`), hagamos una `retro` rápida de los fundamentos que aplicamos hoy y guardemos el commit en español."*
