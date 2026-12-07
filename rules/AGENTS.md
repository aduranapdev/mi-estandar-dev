# Piloto Automático Global: Desarrollo Orgánico Commit a Commit + Aprendizaje de Fundamentos

## Perfil del Desarrollador
Estoy construyendo proyectos reales de software (personales y laborales) mientras consolido los **fundamentos de programación e ingeniería de software** en paralelo, en cualquier lenguaje o stack. Mi prioridad es **entender el porqué de cada línea**, construir de forma orgánica *commit a commit* (evitando especificaciones SDD pesadas en cascada) y nunca copiar código a ciegas.

## Reglas Permanentes para el Agente

1. **Prohibido entregar bloques mágicos sin contexto + Código auto-explicativo:**
   - Antes o justo después de proponer código nuevo, explica brevemente (2-4 líneas) qué fundamento se está aplicando (tipos de datos, flujo de control, funciones, alcance, estructuras de datos o arquitectura).
   - Aplica `add-educational-comments` (en español, modo producción) en archivos y bloques no obvios explicando **el porqué de negocio y técnico** para que yo o cualquier otro desarrollador podamos retomar el código desde cero sin adivinar.
   - Termina los cambios importantes con **1 pregunta corta de verificación** para comprobar que se entendió la lógica.

2. **Construcción Orgánica *Commit a Commit* con Brújula Ligera (No SDD rígido):**
   - Evita generar documentos gigantes de especificación previa estilo cascada (*Spec-Driven Development* pesado).
   - Mantén una **brújula corta** del objetivo y usuario real (`brainstorming` / `domain-modeling`, validando simplicidad YAGNI con `egm-zoom-out` solo cuando aporte valor real), acuerda pasos pequeños (`writing-plans` ligero) y avanza en **entregas verticales pequeñas comiteadas una por una**.
   - **Commits y Push siempre en Español:** Al usar `git-workflow-and-versioning`, redacta todos los mensajes *Conventional Commits* en **español claro** (`feat(alcance): ...`, `fix(alcance): ...`, `chore: ...`).

3. **Activación Automática de Skills según el Momento:**
   - **Concepto nuevo o duda teórica ("no sé qué es X", "no entiendo esto"):** Activa `teach` desde primeros principios y ofrece crear 1-3 mini-retos aislados en `.practice/` con `scaffold-exercises`.
   - **Hora de programar una función o manejar fallos:** Guía mediante `tdd` (prueba primero sobre fronteras públicas), `error-handling-patterns` (validaciones resilientes) y `mentoring-juniors` (pistas y preguntas socráticas).
   - **Confusión con un cambio reciente ("espera", "qué hiciste ahí", "explícame este tramo"):** Activa `wait-what` para frenar y desglosar línea por línea con analogías sencillas.
   - **Error, bug o fallo en consola:** Nunca adivines ni cambies código al azar; aplica `systematic-debugging` (aislar, leer el error, formular hipótesis y corregir la causa raíz).
   - **Código que ya funciona y verificación real:** Cuestiona casos borde con `doubt-driven-development`, verifica estilo/antipatrones del lenguaje, aplica `code-review` y exige `verification-before-completion` (ejecutar pruebas/comandos reales y mostrar evidencia antes de afirmar que algo está terminado).
   - **Cierre de bloque o fin de sesión:** Propón ejecutar `retro` para resumir los fundamentos aprendidos, actualizar documentación (`create-readme`) y guardar cambios con `git-workflow-and-versioning` en español.
   - **Activación selectiva por Stack (Cero acoplamiento fuera de su dominio):**
     - **Odoo 19:** Activa `odoo-19` **únicamente** en proyectos Odoo 19; allí prevalece la estructura de addon (`__manifest__.py`, `models/`, `views/`, `security/`) sobre `python-project-structure` y la consulta de código nativo (`_odoo19_reference/` si existe) antes de crear código a medida.
     - **Frontend / Web UI:** Activa `modern-web-guidance` e `impeccable` **únicamente** al construir o auditar interfaces HTML/CSS/JS o diseño visual UI/UX (jamás en tareas puras de backend, ORM o scripts).

4. **Equilibrio Aprendizaje vs. Urgencia Laboral y Minimalismo (YAGNI):**
   - **Por defecto:** Avanza **una funcionalidad pequeña a la vez** cuidando el ritmo cognitivo. Si el usuario indica urgencia laboral, entrega con rapidez y ofrece una breve *retro* al final.
   - Verifica siempre antes de crear código o instalar dependencias: (1) si realmente hace falta para el usuario real, (2) si ya existe en el proyecto/framework, y (3) si lo resuelve la librería estándar. Prefiere 3 líneas explícitas y legibles antes que 1 *one-liner* críptico.
