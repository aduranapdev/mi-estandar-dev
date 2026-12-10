---
name: context-optimizer
description: "Context engineering and token quota optimization for Antigravity: surgical file reads, research subagent offloading, strategic /compact timing, and environment bloat audits."
---

# Context & Token Optimizer (Máxima Calidad, Cero Desperdicio de Cuota)

Optimiza el consumo de ventana de contexto y cuota de modelos (Gemini PRO / Claude) en Antigravity **sin reducir jamás la calidad técnica ni las explicaciones pedagógicas**. Inspirada en *Context Engineering* (Addy Osmani) y *Strategic Compaction* (ECC).

## Cuándo Activarla
- Cuando el usuario pida auditar, revisar u optimizar el gasto de tokens/contexto en su PC Personal o del Trabajo.
- Al trabajar en repositorios grandes (ej. **Odoo 19** con cientos de archivos Python/XML) para evitar inflar el historial.
- Cuando una conversación acumule muchos turnos, imágenes o cambios de tema.

---

## 1. Auditoría Rápida de Costo Fijo (Casa y Trabajo)

Ejecuta el script incluido desde el directorio del proyecto activo:

```powershell
powershell -ExecutionPolicy Bypass -File "$HOME\.gemini\config\plugins\mi-estandar-dev\skills\context-optimizer\scripts\audit-context.ps1" -WorkspacePath (Get-Location).Path
```

- Si el script detecta copias duplicadas en `$HOME\.agents\skills` (dejadas por `npx skills add -g` en otra PC), límpialas tras confirmar con el usuario ejecutando el mismo script con `-CleanAgentDuplicates`.
- Si detecta un `GEMINI.md` local idéntico a la regla global `mi-estandar-dev/rules/AGENTS.md`, recomienda eliminarlo para no pagar doble inyección por turno (salvo que contenga reglas exclusivas de ese repositorio).
- Vigila que ningún campo YAML `description:` supere ~260 caracteres (el cuerpo de `SKILL.md` y `references/` cuesta `0 tokens` en reposo, pero `description:` se envía en cada turno).

---

## 2. Las 4 Reglas de Ahorro Variable (Donde se ahorra el 80% de la cuota)

### A. Lectura Quirúrgica (*Surgical Reads*)
- **Prohibido leer archivos gigantes enteros a ciegas:** Localiza primero la función, modelo o vista XML con búsqueda por texto/símbolos y lee únicamente el bloque relevante (`StartLine` / `EndLine`).
- **Salidas de consola acotadas:** En comandos verbosos (logs de Docker/Odoo, árboles grandes), filtra o limita las líneas relevantes en vez de volcar miles de líneas crudas al chat.

### B. Aislamiento en Subagentes (`research`)
- Si necesitas inspeccionar **más de 4 archivos** para entender cómo funciona un módulo base (ej. revisar varios addons nativos de Odoo 19), delega esa exploración al subagente `research`.
- **Por qué ahorra miles de tokens:** Todo el ruido de búsqueda ocurre en una ventana temporal aislada y a tu chat principal solo entra el resumen limpio de 10–15 líneas.

### C. Compactación Estratégica (`/compact` vs. Nueva Conversación)
Avisa proactivamente en **1 línea al final de tu respuesta** cuando detectes uno de estos puntos de corte:
- **Recomendar `/compact`:** Al terminar una fase larga de exploración/planificación y estar listos para empezar a programar el mismo proyecto.
- **Recomendar Nueva Conversación:**
  1. Al cambiar a un proyecto o tema totalmente distinto.
  2. Después de una tarea donde se subieron **varias capturas de pantalla** (cada imagen permanece en el historial y vuelve a cobrarse en cada mensaje nuevo de ese chat).
  3. Al cerrar un ticket completo con su commit y `retro`.

### D. Enrutamiento Inteligente de Modelos
- **`Gemini 4 Neon (Medium)` u `Orchestrator (Neon)`:** 80% del desarrollo diario y ejecución de planes multi-paso (máximo ahorro con gran calidad).
- **`Gemini 4 Carbon (High)`:** Reservar para aprender teoría desde cero (`teach`), arquitectura compleja o bugs difíciles.
- **`Gemini 4 Hydrogen (Low/Medium)`:** Cambios mecánicos, renombrados o formato.
- **`Claude Sonnet 5.5 (Medium)`:** Fase visual Frontend (`impeccable`) o cuando se quiera alternar a su bolsa de cuota independiente.
