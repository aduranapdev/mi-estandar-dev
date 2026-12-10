# Handoff / Archivo de Traspaso de Sesión

> **Instrucción para el nuevo chat o herramienta (Antigravity / OpenCode / Cursor):**  
> Lee este traspaso, inspecciona únicamente los archivos listados en la sección 3 y continúa directamente desde el **Siguiente Paso Exacto** respetando lo que ya fue descartado.

## 1. Objetivo Actual
- **Meta de negocio / técnica:** [1-2 líneas concretas de qué estamos construyendo o resolviendo]
- **Stack / Entorno:** [ej. Odoo 19 + PostgreSQL en Docker / Python 3.12 / Web]

## 2. Estado Real y Punto en Git
- **Rama y último commit:** `main` (`<hash>`) — [¿árbol limpio o cambios sin comitear?]
- **Estado de verificación (tests / build):** [ej. 8/8 tests pasando | 1 test fallando en `test_x.py:42`]
- **Nivel de avance:** [ej. Motor/Lógica terminada; falta Frontend o falta tarea 3 del plan]

## 3. Archivos Clave (Lectura Quirúrgica — No leer todo el repo)
- `ruta/archivo_1.py` (líneas X–Y) — [qué hace]
- `ruta/archivo_2.xml` — [qué hace]

## 4. Qué Cambió y Decisiones Tomadas
- [Cambio 1 confirmado y por qué se decidió así]
- [Restricción activa: ej. respetar `.o_mi_modulo_*` en Odoo 19, no añadir dependencias externas]

## 5. Qué Falló y Quedó DESCARTADO (No repetir)
- ❌ **[Intento fallido 1]:** Falló por `[causa exacta]`. Descartado.
- ❌ **[Intento fallido 2]:** Descartado por `[motivo técnico o de negocio]`.

## 6. Siguiente Paso Exacto
1. [Acción concreta #1 con archivo/función objetivo]
2. [Cómo verificar con evidencia real que quedó bien]

---
### Prompt listo para pegar en el chat nuevo (o en OpenCode)
> *"Lee `.practice/HANDOFF.md`, revisa solo los archivos listados en la sección 3 y continúa desde el punto 6 respetando las reglas de `AGENTS.md` y sin repetir lo descartado en la sección 5."*
