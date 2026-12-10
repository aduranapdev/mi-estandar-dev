# Mi Estándar Dev (`v1.2.0` — Aprendizaje + Ingeniería + Frontend + Odoo 19)

Paquete personal unificado para **Google Antigravity** que mantiene idénticos tu espacio de **PC Personal** y **PC del Trabajo**:
- **Reglas Globales (`rules/AGENTS.md`):** Piloto Automático activo en todos tus proyectos (explicación de fundamentos, comentarios educativos en español, flujo orgánico *commit a commit*, primero lógica de negocio y luego Frontend moderno adaptado al stack).
- **Guardrail de Seguridad (`hooks.json` + `hooks/safety-guard.js`):** Cinturón de seguridad nativo que pide confirmación antes de comandos destructivos (`git push --force`, `git reset --hard`, `docker compose down -v`, `DROP DATABASE`) o si intentas hacer `git add` de archivos `.env` / llaves privadas.
- **28 Skills Reales y Portátiles (`skills/`):** Sin enlaces simbólicos locales rotos.
- **Manual Maestro (`GUIA_SKILLS.md`):** Con selector de modelos, arquitectura Frontend Universal + Odoo 19 y diagrama de flujo completo.

---

## 🔄 Sincronización Casa ↔ Trabajo

### Descargar últimos cambios al abrir tu PC (Casa o Trabajo)
```powershell
cd "$HOME\.gemini\config\plugins\mi-estandar-dev"
git pull
```

### Subir mejoras nuevas hechas en cualquiera de las dos PCs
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

## 📦 Resumen de las 28 Skills Incluidas

1. **Aprendizaje y Código Auto-Explicativo (6):** `teach`, `scaffold-exercises`, `mentoring-juniors`, `wait-what`, `add-educational-comments`, `retro`.
2. **Ingeniería Universal, Entornos y Seguridad (16):** `codebase-onboarding`, `brainstorming`, `domain-modeling`, `writing-plans`, `docker-patterns`, `tdd`, `error-handling-patterns`, `systematic-debugging`, `security-review`, `doubt-driven-development`, `verification-before-completion`, `code-review`, `create-readme`, `git-workflow-and-versioning`, `find-skills`, `markitdown`.
3. **Especialistas de Stack y Frontend UI/UX (6):** `python-project-structure`, `python-code-style`, `python-anti-patterns`, `odoo-19`, `impeccable`, `modern-web-guidance`.

Consulta todos los detalles y el diagrama paso a paso en **[GUIA_SKILLS.md](./GUIA_SKILLS.md)**.
