---
name: context-optimizer
description: "Context engineering and token quota optimization for Antigravity: surgical file reads, research subagent offloading, strategic /compact & Multi-PC .practice handoffs, Gemini Helium routing, and bloat audits."
---

# Context & Token Optimizer (Máxima Calidad, Cero Desperdicio de Cuota)

Optimiza el consumo de ventana de contexto y cuota de modelos en Antigravity **sin reducir jamás la calidad técnica ni las explicaciones pedagógicas**. Inspirada en *Context Engineering* (Addy Osmani) y *Strategic Compaction* (ECC).

## Cuándo Activarla
- Cuando el usuario pida auditar, revisar u optimizar el gasto de tokens/contexto en su PC Personal o del Trabajo.
- Al trabajar en repositorios grandes (ej. **Odoo 19** con cientos de archivos Python/XML) para evitar inflar el historial.
- Cuando una conversación acumule muchos turnos, imágenes o cambios de tema, o al preparar traspasos Casa ↔ Trabajo.

---

## 1. Auditoría Rápida de Costo Fijo (Casa y Trabajo)

Ejecuta el script incluido desde el directorio del proyecto activo:

```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\.gemini\config\plugins\mi-estandar-dev\skills\context-optimizer\scripts\audit-context.ps1" -WorkspacePath (Get-Location).Path
```

- Si detecta copias duplicadas en `$HOME\.agents\skills` o enlaces (*Junctions*) en `$HOME\.gemini\config\skills` dejados por `npx skills add -g`, límpialos ejecutando el script con `-CleanAgentDuplicates`.
- **Higiene de `AGENTS.md` / `GEMINI.md` locales:** Un `AGENTS.md` en la raíz de un repositorio nunca debe repetir `mi-estandar-dev` ni contener hashes de commits o tickets en curso (que caducan rápido y engañan al agente). Solo debe listar convenciones estáticas exclusivas de ese repositorio en `<= 30 líneas`; el estado diario va en `.practice/HANDOFF_*.md`.
- Vigila que ningún campo YAML `description:` supere `~260` caracteres (el cuerpo de `SKILL.md` y `references/` cuesta `0 tokens` en reposo, pero `description:` se envía en cada turno).

---

## 2. Las 4 Reglas de Ahorro Variable (Donde se ahorra el 80% de la cuota)

### A. Lectura Quirúrgica (*Surgical Reads*) y Documentación Viva (`Context7`)
- **Prohibido leer archivos gigantes enteros a ciegas:** Localiza primero la función, modelo o vista XML con búsqueda por texto/símbolos y lee únicamente el bloque relevante (`StartLine` / `EndLine`).
- **Salidas de consola acotadas:** Filtra o limita logs largos en vez de volcar miles de líneas crudas al chat.
- **Documentación externa precisa:** Si el plugin **Context7** (`context7-mcp`) está conectado, úsalo para consultar solo el fragmento exacto de documentación vigente de una librería en lugar de adivinar APIs o hacer múltiples búsquedas web redundantes.

### B. Aislamiento en Subagentes (`research`)
- Si necesitas inspeccionar **más de 4 archivos** para entender un módulo base (ej. revisar addons nativos en `_odoo19_reference/`), delega esa exploración al subagente `research`. Todo el ruido queda aislado y al chat principal solo entra un resumen limpio.

### C. Compactación Estratégica (`/compact` vs. Traspaso Multi-PC en `.practice/`)
Avisa proactivamente en **1 línea al final de tu respuesta** cuando detectes uno de estos puntos de corte:
- **Recomendar `/compact`:** Al terminar una fase corta de exploración/planificación dentro del mismo chat.
- **Recomendar Nueva Conversación + Traspaso en `.practice/`:**
  1. Cuando el chat supere ~25–30 mensajes, acumule varias capturas/videos o cambie de bloque funcional (*Context Rot*).
  2. Al cambiar entre **PC Casa ↔ PC Trabajo** o entre **Antigravity ↔ OpenCode**.
  3. Usa [templates/HANDOFF.md](./templates/HANDOFF.md) y, para sincronizar Casa ↔ Trabajo sin ensuciar repos corporativos, aplica el patrón de repo privado anidado en [templates/MULTI_PC_PRACTICE_SYNC.md](./templates/MULTI_PC_PRACTICE_SYNC.md).

### D. Enrutamiento Inteligente de Modelos (Actualizado a `Gemini Helium`)
- **`Orchestrator` (`Neon` o `Carbon` como Planner + `Gemini Helium` como Executor):** Tu configuración estrella para el **70–80 % del desarrollo diario** multi-paso (configúralo en *Settings → Models → Orchestrator Settings*). Planificación senior con ejecución 2x más rápida y >40 % menos tokens de salida.
- **`Gemini Helium` (`Low`/`Medium` para cambios mecánicos; `High` [default] o `Extra`/`xhigh` para código ágil y subagentes):** Reemplaza y supera a `Hydrogen` (54 % menos lecturas repetidas y >40 % ahorro de tokens de salida). Ideal para tests unitarios claros, vistas XML, scripts y refactorizaciones acotadas. *(Usa `Hydrogen` solo como respaldo si `Helium` no aparece en un entorno específico).*
- **`Gemini 4 Neon (Medium)`:** Desarrollo directo paso a paso en un solo modelo junto a tu mentor (`tdd` + `mentoring-juniors`).
- **`Gemini 4 Carbon (High / Medium)`:** Reservar para aprender teoría desde cero (`teach`), arquitectura compleja (`domain-modeling`), `codebase-onboarding` o bugs difíciles (`systematic-debugging`).
- **`Claude Sonnet 5.5 (Medium)` / `Opus 5.5`:** Fase visual Frontend (`impeccable`) o auditoría independiente usando su bolsa de cuota separada.
