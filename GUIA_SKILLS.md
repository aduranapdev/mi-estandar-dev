# Guía Maestra: Modelos, Comandos, Skills y Flujo de Desarrollo

Este documento es tu manual de referencia unificado para **Google Antigravity**. Todo tu entorno ya corre en **Piloto Automático** gracias a tu plugin global **`mi-estandar-dev`**, que contiene:
- **1 Regla Global (`rules/AGENTS.md`):** Activa las herramientas por ti mientras conversas en español natural y exige explicarte siempre los fundamentos.
- **25 Skills instaladas** (6 de aprendizaje/comentarios educativos, 13 universales de ingeniería/utilidades y 6 especialistas por stack: Python, Odoo 19 y Web/UI).
- **6 Comandos `/` nativos** del chat de Antigravity.
- **10 Subagentes auditores** del plugin **Elephant Goldfish (`egm`)**.

---

## 0. Brújula Diaria (Para NO tener que memorizar nada)

### A. Qué Modelo y Nivel elegir en el menú de Antigravity

| Modelo en tu menú | Qué es exactamente | Cuándo elegirlo | Nivel recomendado |
| :--- | :--- | :--- | :--- |
| **`Gemini 4 Neon`** | Equilibrio ideal entre inteligencia, rapidez y ahorro de cuota. | **Tu modelo por defecto (80% del tiempo):** programar funciones, hacer `tdd` y avanzar con tu mentor. | **`Medium`** (`High` si una lógica se complica) |
| **`Gemini 4 Carbon`** | El cerebro más profundo de Google (Tu "Profesor Senior"). | Aprender un fundamento desde cero (`teach`), diseñar arquitectura inicial o destrabar un bug difícil. | **`High`** (o `Medium` para mayor agilidad) |
| **`Gemini 4 Hydrogen`** | Motor ultraligero y casi instantáneo. | Tareas mecánicas: renombrar variables, formatear archivos, generar datos de prueba o dudas rápidas de sintaxis. | **`Low`** o **`Medium`** |
| **`Orchestrator (Neon / Carbon / Argon)`** | **Equipo automático de 2 modelos:** el grande (*Neon/Carbon/Argon*) planifica y supervisa; *Hydrogen* ejecuta rápido el código y comandos. | Cuando vas a ejecutar un plan de varios pasos seguidos (estructurar carpetas, correr pruebas y editar varios bloques) **ahorrando mucha cuota**. | Automático (se regula solo) |
| **`Claude Sonnet 5.5`** | Modelo ágil de Anthropic (**bolsa de cuota independiente**). | Excelente para interfaces web/UI, redacción limpia, pedir otro enfoque o seguir trabajando cuando quieras cuidar tu barra de cuota Gemini. | **`Medium`** (`High` al refactorizar) |
| **`Claude Opus 5.5`** | Modelo pesado de Anthropic (**bolsa de cuota independiente**). | Segunda opinión senior independiente para auditar decisiones críticas de diseño o `code-review`. | **`Medium`** o **`High`** |

> **Regla rápida de Niveles (`Low` / `Medium` / `High` / `XHigh`):**
> - **`Low`:** Respuesta inmediata para tareas simples o mecánicas.
> - **`Medium`:** Punto óptimo diario (buen razonamiento sin gastar cuota de más).
> - **`High`:** Razonamiento profundo para estudiar teoría, diseñar desde cero o depurar fallos complejos.
> - **`XHigh`:** Solo para acertijos lógicos extremos (tarda bastante más y consume mucha cuota).

---

### B. Atajos del Editor y Regla de los 3 Momentos

* **`Ctrl + →` en el editor:** Acepta el autocompletado **palabra por palabra** para leer y entender cada parte (evita presionar `Tab` a ciegas en bloques largos).
* **`Ctrl + I` sobre código seleccionado:** Pide explicar o ajustar únicamente esas líneas.

```mermaid
flowchart LR
    M1["1. ANTES DE PROGRAMAR\n(Gemini 4 Carbon High)\n• Aterrizar idea: /grill-me + domain-modeling\n• Teoría desde cero: teach\n• Practicar aparte: scaffold-exercises"]
    M2["2. MIENTRAS PROGRAMO\n(Gemini 4 Neon Medium / Orchestrator)\n• Escribir con pistas: tdd + mentoring-juniors\n• ¡Frena, no entendí!: wait-what\n• Salió un error: systematic-debugging"]
    M3["3. AL CERRAR SESIÓN\n(Gemini 4 Carbon High / Sonnet Medium)\n• Casos borde y revisión: doubt-driven-development + code-review\n• Fijar lo aprendido: retro\n• Documentar y commit: create-readme + git-workflow-and-versioning"]
    M1 --> M2 --> M3
```

---

## 1. Diferencia entre Comandos `/`, Skills y Subagentes EGM

Para evitar cualquier confusión, en Antigravity existen **3 tipos de herramientas distintas**:

| Tipo | Cómo se invoca | Quién la activa |
| :--- | :--- | :--- |
| **Comandos Slash (`/`)** | Los escribes tú al inicio del mensaje empezando con `/` (ej. `/plan`). | **Tú** desde el menú `/` del chat. |
| **Skills (`mi-estandar-dev`)** | Hablando en español normal (o nombrándolas si quieres ser explícito). | **Automáticamente el Agente** gracias a tu regla global `AGENTS.md`. |
| **Subagentes EGM (`egm-*`)** | Pidiendo una auditoría puntual sobre tu idea, plan o documentación. | **El Agente** delegando la revisión a un especialista con mente fresca. |

---

### A. Los 6 Comandos Slash (`/`) Nativos Más Útiles para Ti
| Comando | Cuándo escribirlo en el chat |
| :--- | :--- |
| **`/grill-me`** | Antes de empezar algo nuevo: te hace una entrevista interactiva con preguntas cortas para aterrizar requisitos y diseño. |
| **`/plan`** | Antes de una tarea mediana o grande: genera un plan paso a paso para que lo revises antes de tocar código. |
| **`/boost`** | Cuando enfrentes un problema difícil y quieras máxima profundidad de análisis y verificación desde varios ángulos. |
| **`/browser`** | En proyectos web: abre Chrome automáticamente para interactuar y verificar visualmente tu página (`localhost`). |
| **`/learn`** | Cuando corrijas algo o descubras una preferencia de trabajo que quieras que Antigravity recuerde en el futuro. |
| **`/compact`** | Cuando una conversación sea muy larga y quieras resumir el historial para liberar ventana de contexto. |

---

### B. Tus 25 Skills Empaquetadas en `mi-estandar-dev`

#### Grupo 1: Aprendizaje de Fundamentos y Código Auto-Explicativo (6 Skills — Cualquier Lenguaje)
| # | Skill | ¿Qué hace exactamente? | Cómo pedirla de forma natural |
| :-: | :--- | :--- | :--- |
| 1 | **`teach`** | Explica un fundamento desde primeros principios con analogías claras (sin ensuciar la raíz de tu proyecto). | *"No sé qué es [concepto], enséñamelo desde cero."* |
| 2 | **`scaffold-exercises`** | Crea de 1 a 3 mini-retos aislados en `.practice/` con huecos `TODO` y pruebas automáticas en tu lenguaje actual. | *"Créame 2 ejercicios cortos para practicar este tema."* |
| 3 | **`mentoring-juniors`** | Modo tutor socrático: te guía mediante pistas y preguntas para que tú deduzcas la lógica. | *"Guíame con pistas para resolver esta función sin darme el código."* |
| 4 | **`wait-what`** | Freno de emergencia: pausa todo y desglosa paso a paso qué acaba de cambiar y por qué. | *"¡Espera! No entendí qué hiciste en esas líneas."* |
| 5 | **`add-educational-comments`** | Comenta archivos y bloques en español explicando el porqué de negocio/técnico para entender el código desde cero (o desglose exhaustivo en `.practice/`). | *"Comenta este archivo para entenderlo desde cero."* |
| 6 | **`retro`** | Cierre de estudio e ingeniería: resume qué fundamentos dominaste hoy, qué errores superaste y te hace 1 pregunta de memoria. | *"Hagamos cierre y retrospectiva de lo que aprendí hoy."* |

#### Grupo 2: Ingeniería de Software Universal y Utilidades (13 Skills — Cualquier Lenguaje)
| # | Skill | ¿Qué hace exactamente? | Cómo pedirla de forma natural |
| :-: | :--- | :--- | :--- |
| 6 | **`brainstorming`** | Explora alcance, requisitos mínimos (MVP) y alternativas antes de escribir código. | *"Hagamos lluvia de ideas para definir el alcance de esta app."* |
| 7 | **`domain-modeling`** | Traduce conceptos del mundo real a entidades claras, relaciones y glosario (`GLOSSARY.md` / ADRs si aplican). | *"Modelemos qué datos y entidades tendrá el sistema."* |
| 8 | **`writing-plans`** | Descompone una funcionalidad en pasos pequeños, ordenados y verificables uno por uno. | *"Divide esto en tareas pequeñas paso a paso."* |
| 9 | **`tdd`** | Ciclo Rojo → Verde: acuerda qué interfaz probar, escribe una prueba que falle y luego el código mínimo que la pase. | *"Programemos esta función escribiendo primero su prueba."* |
| 10 | **`error-handling-patterns`** | Diseña validaciones, excepciones y manejo de fallos resiliente sin ocultar errores. | *"Apliquemos buen manejo de errores y validaciones aquí."* |
| 11 | **`systematic-debugging`** | Diagnostica fallos leyendo el error real, aislando la causa raíz y probando una hipótesis (prohibido adivinar). | *"Me salió este error en consola, busquemos la causa raíz."* |
| 12 | **`doubt-driven-development`** | Somete decisiones y funciones que "ya parecen funcionar" a crítica de casos borde y supuestos ocultos. | *"Cuestionemos esta función: ¿en qué casos extremos se rompería?"* |
| 13 | **`verification-before-completion`** | Exige ejecutar comandos/pruebas reales y mostrar su salida antes de declarar una tarea como terminada. | *"Verifica con evidencia real que todo pasa antes de cerrar."* |
| 14 | **`code-review`** | Revisa tus cambios (archivos actuales o `git diff`) en dos ejes: estándares/olores de código y cumplimiento del objetivo. | *"Haz una revisión de código completa a lo que llevamos."* |
| 15 | **`create-readme`** | Redacta o actualiza un `README.md` claro con requisitos, instalación, uso y cómo correr pruebas. | *"Genera un README profesional para este proyecto."* |
| 16 | **`git-workflow-and-versioning`**| Organiza ramas limpias, divide cambios en commits atómicos y redacta mensajes con *Conventional Commits*. | *"Ayúdame a guardar estos cambios en Git con un buen commit."* |
| 17 | **`find-skills`** | Busca en el catálogo de `skills.sh` nuevas capacidades verificando popularidad y reputación antes de instalar. | *"Busca en find-skills si existe una buena skill para [tema]."* |
| 18 | **`markitdown`** | Convierte archivos externos (PDF, Word, Excel, PowerPoint, HTML, CSV) a Markdown limpio para analizarlos en el proyecto. | *"Convierte este documento PDF/Excel a Markdown para leerlo aquí."* |

#### Grupo 3: Especialistas por Lenguaje y Stack (6 Skills — Solo se activan en su dominio)
| # | Skill | ¿Qué hace exactamente? | Cómo pedirla de forma natural |
| :-: | :--- | :--- | :--- |
| 19 | **`python-project-structure`**| Organiza paquetes Python puros (`src/`, `tests/`, `.venv`, `pyproject.toml`). *(En Odoo manda `odoo-19`)*. | *"Estructura bien las carpetas y entorno de este proyecto Python."* |
| 20 | **`python-code-style`** | Verifica convenciones idiomáticas de Python (PEP 8, nombres `snake_case`, *type hints* y *docstrings*). | *"Revisa si mi archivo cumple con PEP 8 y estilo pythonic."* |
| 21 | **`python-anti-patterns`** | Detecta trampas clásicas de Python (argumentos mutables por defecto, `except:` vacíos, mal manejo de recursos). | *"Revisa si cometí algún antipatrón típico de Python."* |
| 22 | **`odoo-19`** | Base maestra de Odoo 19 (18 guías: ORM, decoradores, vistas XML/XPath, reportes QWeb/QR, OWL, seguridad ACL, tests). | *"Revisemos con odoo-19 cómo implementar este modelo/vista."* |
| 23 | **`modern-web-guidance`** | Consulta estándares modernos de HTML, CSS y JS de navegador antes de escribir código frontend. | *"Apliquemos estándares web modernos para este componente HTML/CSS."* |
| 24 | **`impeccable`** | Dirección de diseño UI/UX, jerarquía visual, accesibilidad y pulido de interfaces web o móviles. | *"Audita y pule el diseño visual UX/UI de esta pantalla."* |

---

### C. Los 10 Subagentes Auditores de Elephant Goldfish (`egm`)

| Agente EGM | Rol del Especialista | Momento exacto para invocarlo |
| :--- | :--- | :--- |
| **`egm-zoom-out`** | Arquitecto Escéptico (YAGNI) | Tras `brainstorming`: verifica que no estés sobrecomplicando una idea sencilla. |
| **`egm-design`** | Crítico Hostil de Arquitectura | Al definir el diseño técnico: busca puntos de fallo, pérdida de datos o riesgos ocultos. |
| **`egm-inventive-catalyst`** | Solucionador de Contradicciones (TRIZ) | Cuando chocan dos metas (ej. *"necesito simplicidad pero también alto rendimiento"*). |
| **`egm-implementation-readiness`**| Tech Lead Pragmático | Tras `writing-plans`: confirma que el plan sea 100% accionable sin huecos ambiguos. |
| **`egm-codebase-details`** | Auditor de Realidad del Código | Al documentar: verifica que el `README.md` coincida exactamente con el código real. |
| **`egm-comprehension`** | Lector Ingenuo | Al terminar una guía o README: comprueba si alguien nuevo lo entiende sin atascarse. |
| **`egm-style`** | Editor Técnico Conciso | Al pulir documentación: elimina relleno (*fluff*) y deja frases directas y precisas. |
| **`egm-structural`** | Arquitecto de Documentos | En documentos largos: valida simetría, tablas y jerarquía limpia de encabezados. |
| **`egm-bootstrap-orchestrator`**| Coordinador de Documentación | En repositorios grandes con muchas subcarpetas que necesitan documentación ordenada. |
| **`egm-synthesizer`** | Compilador de Informes | Cuando pides a varios agentes `egm` revisar a la vez y quieres un único resumen sin duplicados. |

---

## 2. Flujo Completo de Cero a Producción (Universal para Cualquier Lenguaje)

```mermaid
flowchart TD
    subgraph F1 ["FASE 1: Ideación y Datos — Gemini 4 Carbon (High)"]
        A["1. /grill-me + brainstorming + domain-modeling\n(Definir alcance mínimo MVP y entidades de datos)"]
        B["2. egm-zoom-out + egm-design\n(Validar simplicidad YAGNI y detectar riesgos)"]
        A --> B
    end

    subgraph F2 ["FASE 2: Plan y Fundamentos — Gemini 4 Carbon (High)"]
        C["3. writing-plans + egm-implementation-readiness\n(Dividir en tareas pequeñas y claras)"]
        D["4. teach + scaffold-exercises\n(Aprender conceptos nuevos y practicar en .practice/)"]
        B --> C --> D
    end

    subgraph F3 ["FASE 3: Estructura Base — Orchestrator (Neon) o Hydrogen (Medium)"]
        E["5. Estructura limpia del lenguaje\n(En Python: python-project-structure | En otro stack: src/, tests/, .gitignore)"]
        D --> E
    end

    subgraph F4 ["FASE 4: Construcción Guiada — Gemini 4 Neon (Medium)"]
        F["6. tdd + mentoring-juniors\n(1 prueba -> programar con pistas y Ctrl+→)"]
        G{"¿Confusión o Error?"}
        H["7. wait-what (desglosar cambio)\no systematic-debugging (aislar causa raíz)"]
        E --> F --> G
        G -- "Sí" --> H --> F
    end

    subgraph F5 ["FASE 5: Crítica y Calidad — Gemini 4 Carbon (High) o Claude Sonnet 5.5"]
        I["8. doubt-driven-development + code-review\n(+ python-code-style / anti-patterns si es Python)"]
        G -- "No" --> I
    end

    subgraph F6 ["FASE 6: Cierre, Memoria y Git — Gemini 4 Neon (Medium)"]
        J["9. create-readme + egm-comprehension / egm-codebase-details\n(Documentar y verificar contra el código)"]
        K["10. retro + git-workflow-and-versioning\n(Consolidar fundamentos aprendidos y hacer commit limpio)"]
        I --> J --> K
    end
```

---

## 3. Ejemplo Real de Conversación Natural (Con Piloto Automático Activo)

Gracias a tu plugin **`mi-estandar-dev`**, así de natural se ve construir cualquier proyecto paso a paso:

1. **Inicio (`Carbon High`):** Escribes `/grill-me Quiero hacer una API o app para controlar inventario de una tienda pequeña.`  
   *(El agente te entrevista corto, modela los datos con `domain-modeling` y pasa el filtro de simplicidad `egm-zoom-out`).*
2. **Planificación (`Carbon High`):** Dices *"Perfecto, armemos el plan paso a paso."*  
   *(Activa `writing-plans` y verifica que no queden dudas).*
3. **Nivelación si ves algo nuevo (`Carbon High`):** Dices *"En el paso 1 veo que usaremos clases o diccionarios anidados y aún no domino eso."*  
   *(Activa `teach` con analogías sencillas y te ofrece 2 ejercicios en `.practice/` con `scaffold-exercises`).*
4. **Programación (`Neon Medium`):** Dices *"Vamos con la tarea 1."*  
   *(Activa `tdd` + `mentoring-juniors`, propone primero la prueba, te guía con pistas y cierra con 1 pregunta rápida de verificación).*
5. **Si algo pasa rápido o falla (`Neon Medium`):** Dices *"Espera, ¿qué hiciste ahí?"* (`wait-what`) o pegas el error (`systematic-debugging`).
6. **Cierre del día (`Carbon High` o `Neon Medium`):** Dices *"Terminamos por hoy, revisemos todo y guardemos."*  
   *(Ejecuta `doubt-driven-development`, `code-review`, actualiza el `README.md`, te hace tu `retro` de fundamentos aprendidos y prepara tu commit semántico).*
