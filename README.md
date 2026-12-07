# Mi Estándar Dev (Aprendizaje + Ingeniería)

Paquete personal unificado para **Google Antigravity** que agrupa en una sola unidad portátil:
- **Reglas Globales (`rules/AGENTS.md`):** Tu "Piloto Automático" activo en **todos** los proyectos sin copiar archivos `GEMINI.md` carpeta por carpeta.
- **25 Skills Universales, de Ingeniería y Especialistas por Stack (`skills/`):** Copiadas como carpetas reales independientes (sin enlaces simbólicos rotos) listas para sincronizar con Git y cargadas bajo demanda (*Progressive Disclosure*) para no acoplarse fuera de su dominio.

---

## 🔄 Cómo Unificar tu PC Personal y tu PC del Trabajo (Paso a Paso)

### Paso 1: Subir este paquete desde tu PC Personal a GitHub (Solo la primera vez)
1. Crea un repositorio **privado** vacío en tu cuenta de GitHub llamado `mi-estandar-dev` (sin marcar "Add a README").
2. Abre PowerShell y ejecuta:
   ```powershell
   cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
   git remote add origin https://github.com/aduranapdev/mi-estandar-dev.git
   git branch -M main
   git push -u origin main
   ```

### Paso 2: Clonar y fusionar en la PC del Trabajo (Sin perder tus skills de allá)
1. En la PC de tu trabajo, abre PowerShell y clona el plugin directamente en la carpeta de plugins de Antigravity:
   ```powershell
   New-Item -ItemType Directory -Force -Path "$HOME\.gemini\config\plugins" | Out-Null
   cd "$HOME\.gemini\config\plugins"
   git clone https://github.com/aduranapdev/mi-estandar-dev.git
   ```
   *(Esto **no borra** lo que ya tengas en `$HOME\.gemini\config\skills\` en el trabajo; ambos conviven).*

2. Para revisar qué skills tienes en el trabajo que **aún no estén** en tu paquete estándar y agregarlas:
   ```powershell
   # Ver qué skills sueltas tienes en la PC del trabajo:
   Get-ChildItem "$HOME\.gemini\config\skills" | Select-Object Name, LinkType, Target
   ```
   * **⚠️ Regla de oro laboral:** Si una skill contiene URLs internas, nombres privados o secretos de tu empresa, **déjala solo en la PC del trabajo** y no la agregues a este repositorio.
   * Si es una skill general de programación que quieres llevar también a tu casa, cópiala dentro de `$HOME\.gemini\config\plugins\mi-estandar-dev\skills\<nombre-skill>` (si era un `Junction`, copia desde su carpeta `Target` real) y guárdala:
     ```powershell
     cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
     git add .
     git commit -m "feat(skills): add work skills to unified standard"
     git push
     ```

### Paso 3: Mantener ambas PCs sincronizadas siempre
Cada vez que agregues o mejores algo en una PC, en la otra solo ejecuta:
```powershell
cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
git pull
```

---

## 🧠 Guía Rápida de Modelos en Antigravity

| Situación | Modelo recomendado | Nivel |
| :--- | :--- | :--- |
| **Programar en el día a día (80% del tiempo)** | `Gemini 4 Neon` | `Medium` |
| **Tareas largas de varios pasos ahorrando cuota** | `Orchestrator (Neon)` o `Orchestrator (Carbon)` | Automático |
| **Aprender teoría desde cero, arquitectura o bug difícil** | `Gemini 4 Carbon` | `High` |
| **Cambios mecánicos rápidos (formatear, renombrar)** | `Gemini 4 Hydrogen` | `Low` / `Medium` |
| **Segunda opinión o cuidar tu bolsa de cuota Gemini** | `Claude Sonnet 5.5` (o `Opus 5.5` para revisión pesada) | `Medium` |

---

## 📦 Las 25 Skills Incluidas en este Estándar

### Aprendizaje y Fundamentos (6)
- `teach` — Explica conceptos desde primeros principios.
- `scaffold-exercises` — Crea mini-ejercicios prácticos con pruebas para entrenar.
- `mentoring-juniors` — Guía socrática con pistas y preguntas.
- `wait-what` — Freno de emergencia para desglosar línea por línea un cambio reciente.
- `add-educational-comments` — Documenta archivos y bloques con comentarios educativos en español explicando el porqué de negocio y técnico para leer desde cero.
- `retro` — Retrospectiva al cerrar sesión para fijar los fundamentos aprendidos.

### Ingeniería de Software Universal (13)
- `brainstorming` — Exploración de ideas y alcance.
- `domain-modeling` — Diseño de entidades y datos del mundo real.
- `writing-plans` — División del trabajo en pasos pequeños y verificables.
- `tdd` — Desarrollo guiado por pruebas (Red → Green → Refactor en revisión).
- `error-handling-patterns` — Patrones resilientes de manejo de errores, excepciones y validaciones.
- `systematic-debugging` — Diagnóstico metódico de errores sin adivinar.
- `doubt-driven-development` — Cuestionamiento crítico de suposiciones y casos borde.
- `verification-before-completion` — Evidencia real (comandos/pruebas ejecutadas) antes de dar algo por terminado.
- `code-review` — Revisión integral de calidad de código (Estándares + Spec).
- `create-readme` — Generación de documentación profesional `README.md`.
- `git-workflow-and-versioning` — Ramas limpias y Conventional Commits.
- `find-skills` — Búsqueda e instalación de nuevas skills desde skills.sh.
- `markitdown` — Conversión de documentos (PDF, Word, Excel, HTML) a Markdown.

### Especialistas por Lenguaje y Stack (6 — Solo se activan en su dominio)
- `python-project-structure` — Arquitectura limpia de proyectos Python puros.
- `python-code-style` — Estándares PEP 8 y código idiomático.
- `python-anti-patterns` — Detección de malas prácticas frecuentes en Python.
- `odoo-19` — Base de conocimiento completa de Odoo 19 (18 guías: ORM, XML/XPath, QWeb/QR, OWL, Seguridad, Testing).
- `modern-web-guidance` — Buenas prácticas modernas de plataforma Web (HTML/CSS/JS cliente).
- `impeccable` — Dirección de diseño UI/UX, auditoría visual y pulido de interfaces frontend.
