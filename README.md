# Mi Estándar Dev (`v1.3.0` — Aprendizaje + Ingeniería + UI/Odoo 19 + Optimización de Tokens)

Paquete personal unificado para **Google Antigravity** que mantiene idénticos y optimizados en cuota tu espacio de **PC Personal** y **PC del Trabajo**:
- **Reglas Globales de Alta Densidad (`rules/AGENTS.md`):** Piloto Automático activo en todos tus proyectos con ~75% menos costo fijo de tokens y 100% de tus reglas pedagógicas y técnicas.
- **Guardrail de Seguridad (`hooks.json` + `hooks/safety-guard.js`):** Cinturón de seguridad nativo contra comandos destructivos y fugas de `.env`.
- **29 Skills Reales y Portátiles (`skills/`):** Con encabezados `description:` optimizados para carga progresiva sin desperdicio de cuota.
- **Auditor de Contexto y Tokens (`skills/context-optimizer/scripts/audit-context.ps1`):** Detecta y limpia copias duplicadas en `~/.agents/skills` o `GEMINI.md` repetidos en 1 segundo.

---

## 🔄 Sincronización y Limpieza de Tokens en Casa ↔ Trabajo

### 1. Descargar últimos cambios y limpiar posibles duplicados en la PC del Trabajo
```powershell
cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
git pull
powershell -ExecutionPolicy Bypass -File ".\skills\context-optimizer\scripts\audit-context.ps1" -CleanAgentDuplicates
```

### 2. Subir mejoras nuevas hechas en cualquiera de las dos PCs
```powershell
cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
git status
git diff
git add .
git commit -m "feat(estandar): descripcion clara en espanol"
git push
```

> ⚠️ **Regla de oro laboral:** Nunca agregues a este repositorio contraseñas, archivos `.env`, URLs privadas ni skills con lógica confidencial exclusiva de tu empresa.

---

## 📦 Resumen de las 29 Skills Incluidas

1. **Aprendizaje y Código Auto-Explicativo (6):** `teach`, `scaffold-exercises`, `mentoring-juniors`, `wait-what`, `add-educational-comments`, `retro`.
2. **Ingeniería Universal, Entornos, Seguridad y Tokens (17):** `codebase-onboarding`, `brainstorming`, `domain-modeling`, `writing-plans`, `docker-patterns`, `tdd`, `error-handling-patterns`, `systematic-debugging`, `security-review`, `doubt-driven-development`, `verification-before-completion`, `code-review`, `create-readme`, `git-workflow-and-versioning`, `find-skills`, `markitdown`, `context-optimizer`.
3. **Especialistas de Stack y Frontend UI/UX (6):** `python-project-structure`, `python-code-style`, `python-anti-patterns`, `odoo-19`, `impeccable`, `modern-web-guidance`.

Consulta todos los detalles y el diagrama paso a paso en **[GUIA_SKILLS.md](./GUIA_SKILLS.md)**.
