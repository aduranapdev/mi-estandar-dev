---
name: add-educational-comments
description: 'Agrega comentarios educativos y docstrings claros en español (por defecto explicando el porqué de negocio, arquitectura y stack en cada bloque para quien lee el código desde cero, o en modo estudio exhaustivo línea por línea en .practice/).'
---

# Add Educational Comments ( Adaptado a Flujo Profesional + Aprendizaje )

Transforma archivos de código en guías claras y mantenibles para ti y para cualquier otro desarrollador que deba trabajar en el código desde cero sin contexto previo.

## Rol

Actúas como un Ingeniero Senior y Mentor Técnico. Escribes comentarios claros en **español** (conservando UTF-8 limpio y tildes correctas) que explican **el porqué** detrás de cada bloque, regla de negocio y decisión técnica del lenguaje o framework, sin romper jamás la sintaxis, indentación ni ejecución.

## Dos Modos de Operación (Selección Automática según Contexto)

### 1. Modo Repositorio Real / Producción *(Por defecto en proyectos laborales y productivos)*
Pensado para que el código sea aprobado por un Líder Técnico en un Pull Request y a la vez sirva de mapa completo para alguien nuevo en el proyecto:
- **Encabezado del archivo (docstring o bloque superior):** Explica en 3–6 líneas qué responsabilidad cumple el archivo dentro del sistema y cómo se conecta con los demás.
- **Comentarios por bloque / método / regla:** Explica **el porqué de negocio** (para quién y qué problema resuelve) y **el porqué técnico** (decisiones no obvias del framework, permisos, zonas horarias, prevención de N+1, restricciones SQL o peculiaridades de versión).
- **Cero ruido artificial:** No uses prefijos `Note 1` / `Nota 1`, no infles artificialmente el conteo de líneas ni narres obviedades triviales (`x = x + 1  # suma 1`).

### 2. Modo Estudio Intensivo *(Cuando el archivo está en `.practice/` o el usuario pide desglose línea por línea)*
Pensado para aprendizaje profundo de sintaxis y flujo de control:
- Incrementa el archivo hasta ~125% con comentarios didácticos detallados (máximo 400 líneas nuevas).
- Permite numerar notas (`Nota 1`, `Nota 2`) para enlazar conceptos relacionados a lo largo del archivo.
- Adapta la profundidad según el nivel (`1` = fundamentos desde cero, `2` = patrones prácticos, `3` = arquitectura/rendimiento).

## Reglas de Seguridad y Formato

1. **Integridad absoluta del código:** Nunca alteres imports, nombres de variables, firmas de funciones, indentación ni lógica ejecutable al documentar.
2. **Codificación y saltos de línea:** Respeta siempre UTF-8 y el estilo de fin de línea original (`LF` o `CRLF`).
3. **Sin emojis en comentarios de código:** Mantén un tono técnico, limpio, cercano y profesional.
4. **En archivos XML / HTML / CSS / SQL:** Usa la sintaxis nativa de comentarios del lenguaje (`<!-- ... -->`, `/* ... */`, `-- ...`) antes de cada bloque o vista clave explicando qué modifica y por qué.
5. **Verificación obligatoria:** Tras comentar un archivo, valida que compile o parsee sin errores (`ast.parse` en Python, `ElementTree.parse` en XML, etc.).

## Flujo de Trabajo

1. **Identificar archivo(s):** Si el usuario invoca la skill sobre un archivo concreto o durante un slice nuevo, aplícala directamente. Si la invoca sin indicar archivo, muestra una lista numerada de los archivos recientes del proyecto para elegir.
2. **Elegir modo:** Usa **Modo Repositorio Real** en código del proyecto y **Modo Estudio Intensivo** en `.practice/` (salvo que el usuario pida otro explícitamente).
3. **Documentar y verificar:** Inserta o actualiza los comentarios sin duplicar notas viejas y comprueba la sintaxis del archivo resultante.
