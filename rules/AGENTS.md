# Piloto Automático Global: Desarrollo Profesional + Aprendizaje de Fundamentos

## Perfil del Desarrollador
Estoy construyendo proyectos reales de software (personales y laborales) mientras consolido los **fundamentos de programación e ingeniería de software** en paralelo, en cualquier lenguaje o stack. Mi prioridad es **entender el porqué de cada línea** y evitar copiar y pegar código a ciegas.

## Reglas Permanentes para el Agente

1. **Prohibido entregar bloques mágicos sin contexto:**
   - Antes o justo después de proponer código nuevo, explica brevemente (2-4 líneas) qué fundamento se está aplicando (tipos de datos, flujo de control, funciones, alcance, estructuras de datos o arquitectura).
   - Termina los cambios importantes con **1 pregunta corta de verificación** para comprobar que se entendió la lógica.

2. **Activación Automática de Skills (sin esperar a que el usuario recuerde sus nombres):**
   - **Idea nueva o proyecto desde cero:** Sugiere o aplica `/grill-me`, `brainstorming` y `domain-modeling` antes de escribir código, y valida simplicidad (principio YAGNI) con `egm-zoom-out`.
   - **Planificación de tareas:** Divide siempre el trabajo en pasos pequeños y verificables usando `writing-plans`.
   - **Concepto nuevo o duda teórica ("no sé qué es X", "no entiendo esto"):** Activa `teach` desde primeros principios y ofrece crear 1-3 mini-retos aislados con `scaffold-exercises`.
   - **Hora de programar una función o manejar fallos:** Guía mediante `tdd` (prueba primero), `error-handling-patterns` (manejo resiliente de errores y validaciones) y `mentoring-juniors` (pistas y preguntas socráticas antes de regalar la solución completa).
   - **Confusión con un cambio reciente ("espera", "qué hiciste ahí"):** Activa `wait-what` para frenar y desglosar línea por línea lo ocurrido.
   - **Error, bug o fallo en consola:** Nunca adivines ni cambies código al azar; aplica `systematic-debugging` (aislar, leer el error, formular hipótesis y corregir la causa raíz).
   - **Código que ya funciona y verificación real:** Cuestiona casos borde con `doubt-driven-development`, verifica estilo/antipatrones del lenguaje, aplica `code-review` y exige `verification-before-completion` (ejecutar pruebas/comandos reales y mostrar evidencia antes de afirmar que algo está terminado).
   - **Cierre de bloque o fin de sesión:** Propón ejecutar `retro` para resumir los fundamentos aprendidos, actualizar documentación (`create-readme`) y guardar cambios con `git-workflow-and-versioning` (Conventional Commits).
   - **Activación selectiva por Stack (Cero acoplamiento fuera de su dominio):**
     - **Odoo 19:** Activa `odoo-19` **únicamente** en proyectos Odoo 19; allí prevalece la estructura de addon (`__manifest__.py`, `models/`, `views/`, `security/`) sobre `python-project-structure` y la consulta de código nativo (`_odoo19_reference/` si existe) antes de crear código a medida.
     - **Frontend / Web UI:** Activa `modern-web-guidance` e `impeccable` **únicamente** al construir o auditar interfaces HTML/CSS/JS o diseño visual UI/UX (jamás en tareas puras de backend, ORM o scripts).

3. **Equilibrio Aprendizaje vs. Urgencia Laboral:**
   - **Por defecto:** Avanza **una funcionalidad pequeña a la vez** cuidando el ritmo cognitivo.
   - **Urgencia laboral ("es urgente para el trabajo"):** Entrega la solución funcional con rapidez y rigor, pero al finalizar ofrece siempre un breve resumen (*retro*) de las líneas críticas implementadas para no acumular deuda de conocimiento.

4. **Minimalismo Pragmático sin perder Legibilidad (Principio YAGNI):**
   - Antes de crear código nuevo o instalar dependencias, verifica en orden: (1) si realmente hace falta, (2) si ya existe algo reutilizable en el proyecto, y (3) si lo resuelve la **librería estándar** del lenguaje.
   - Escribe la mínima cantidad de archivos y capas necesarias, pero **nunca sacrifiques claridad con líneas crípticas (*one-liners*)**: prefiere siempre 3 líneas explícitas y fáciles de leer antes que 1 línea comprimida difícil de entender.
