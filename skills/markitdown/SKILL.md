---
name: markitdown
description: "Convert external files to clean Markdown for LLM ingestion: PDF, DOCX, PPTX, XLSX, HTML, CSV, JSON, XML, ZIP, EPUB, images (OCR), audio, and YouTube transcripts. (For creating/editing PDFs or DOCX, use pdf or docx)."
license: MIT
source: https://github.com/microsoft/markitdown
---

# MarkItDown — Conversión de Archivos a Markdown (Microsoft)

Herramienta en Python de Microsoft para extraer y convertir documentos externos a **Markdown limpio y eficiente en tokens** antes de analizarlos con el agente.

> **Cuándo usar `markitdown` vs. `pdf` / `docx`:**
> - **Para LEER / EXTRAER requerimientos** de un PDF, Word, Excel, PowerPoint o transcripción de YouTube hacia texto Markdown: usa **`markitdown`**.
> - **Para CREAR, EDITAR o MAQUETAR** archivos `.pdf` o `.docx` profesionales con formato, tablas o firmas: usa las skills **`pdf`** o **`docx`**.

## Formatos Soportados

| Formato | Qué extrae |
| :--- | :--- |
| **PDF / DOCX / PPTX / XLSX** | Texto estructurado, tablas Markdown, notas de diapositivas y hojas de cálculo |
| **HTML / CSV / JSON / XML / EPUB / ZIP** | Tablas y estructura limpia recorriendo archivos internos |
| **YouTube URLs** | Metadatos, descripción y transcripción completa del video |
| **Imágenes / Audio** | Metadatos EXIF, OCR opcional y transcripción de voz |

## Uso Rápido en Python (Recomendado en Windows)

```python
from markitdown import MarkItDown

md = MarkItDown()

# Documento local (PDF, DOCX, XLSX, PPTX, HTML...)
resultado = md.convert("requerimiento_cliente.docx")
print(resultado.text_content)

# Transcripción directa de un video de YouTube
yt = md.convert("https://www.youtube.com/watch?v=VIDEO_ID")
print(yt.text_content)
```

## Uso desde Línea de Comandos (CLI)

```powershell
# Si el ejecutable CLI está en PATH:
markitdown archivo.xlsx -o salida.md

# O invocando el módulo directo con Python:
python -m markitdown archivo.pdf -o salida.md
```

## Instalación (si falta en una PC nueva)

```powershell
pip install "markitdown[all]"
```

## Buenas Prácticas de Contexto (`context-optimizer`)
- Si el archivo convertido supera ~300 líneas (por ejemplo, un Excel grande o un PDF de 40 páginas), guarda la salida en `.practice/scratch_doc.md` y lee únicamente las secciones relevantes con `StartLine`/`EndLine` para no saturar la ventana de contexto.
