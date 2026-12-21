# Mi Estándar Dev (`v1.4.0` — Aprendizaje + Ingeniería + Postgres/Docs + UI/Odoo 19 + Gemini Helium)

Paquete personal unificado para **Google Antigravity** que mantiene idénticos, seguros y optimizados en cuota tu espacio de **PC Personal** y **PC del Trabajo**:
- **Reglas Globales de Alta Densidad (`rules/AGENTS.md`):** Piloto Automático activo en todos tus proyectos con filosofía minimalista (`ponytail`), PostgreSQL, generación de PDFs/Word y explicaciones pedagógicas en español.
- **Guardrail de Seguridad (`hooks.json` + `hooks/safety-guard.js`):** Cinturón de seguridad nativo contra comandos destructivos, `--no-verify`, fugas de `.env` y subida accidental de `.practice/`.
- **35 Skills Reales y Portátiles (`skills/`):** Con encabezados YAML optimizados (`<= 260` caracteres) para carga progresiva sin desperdicio de cuota.
- **Auditor de Contexto y Sincronización Multi-PC (`skills/context-optimizer/`):** Limpia duplicados/enlaces sueltos en 1 segundo, incorpora enrutamiento para **`Gemini Helium` + `Orchestrator`** y plantillas `1-llegar.ps1` / `2-salir.ps1` para repos privados `.practice/`.

---

## 🔄 Sincronización en 1 Comando Casa ↔ Trabajo

*(Mañana en el Trabajo **no necesitas instalar ninguna skill una por una**: como las 35 skills viajan dentro de este repositorio, un simple `git pull` actualiza todo tu entorno de golpe).*

### 1. Descargar todas las skills nuevas y limpiar posibles duplicados en la PC del Trabajo
```powershell
cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
git pull origin main
powershell -ExecutionPolicy Bypass -File ".\skills\context-optimizer\scripts\audit-context.ps1" -CleanAgentDuplicates
```
*(O si estás en un proyecto con `.practice\1-llegar.ps1`, ese script actualiza `mi-estandar-dev` automáticamente por ti).*

### 2. Subir mejoras nuevas hechas en cualquiera de las dos PCs
```powershell
cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
git status
git diff
git add .
git commit -m "feat(estandar): descripcion clara en espanol"
git push origin main
```

> ⚠️ **Regla de oro laboral:** Nunca agregues a este repositorio contraseñas, archivos `.env`, URLs privadas ni lógica confidencial exclusiva de tu empresa.

---

## 📦 Resumen de las 35 Skills Incluidas

1. **Aprendizaje y Código Auto-Explicativo (6):** `teach`, `scaffold-exercises`, `mentoring-juniors`, `wait-what`, `add-educational-comments`, `retro`.
2. **Ingeniería Universal, Minimalismo, APIs, Documentos, Seguridad y Tokens (22):** `ponytail`, `codebase-onboarding`, `brainstorming`, `domain-modeling`, `api-and-interface-design`, `writing-plans`, `docker-patterns`, `tdd`, `error-handling-patterns`, `systematic-debugging`, `security-review`, `doubt-driven-development`, `verification-before-completion`, `code-review`, `create-readme`, `unslop`, `git-workflow-and-versioning`, `find-skills`, `markitdown`, `pdf`, `docx`, `context-optimizer`.
3. **Especialistas de Datos, Stack y Frontend UI/UX (7):** `supabase-postgres-best-practices`, `python-project-structure`, `python-code-style`, `python-anti-patterns`, `odoo-19`, `impeccable`, `modern-web-guidance`.

Consulta el manual completo, la tabla actualizada con **`Gemini Helium`** y el diagrama paso a paso en **[GUIA_SKILLS.md](./GUIA_SKILLS.md)**.
