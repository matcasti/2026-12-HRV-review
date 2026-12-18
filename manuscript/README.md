# Artículo

`paper.qmd` es el texto completo, en inglés y en un solo archivo. `appendix/` tiene los tres documentos de material suplementario, numerados en el orden en que el texto principal los invoca:

| Archivo | Contenido |
| --- | --- |
| `01-blockade.qmd` | Extracción del bloqueo autonómico, tamaños de efecto y riesgo de sesgo |
| `02-validity.qmd` | Extracción de las correlaciones, transformación de Fisher y conteo de unidades independientes |
| `03-audit.qmd` | Protocolo de búsqueda, cinética del nodo, auditoría de prevalencia y estudios no recuperados |

El texto principal se queda con el argumento y las dos figuras; toda tabla de extracción o de auditoría vive en el suplemento.

`references.bib` es la bibliografía y `templates/ref.docx` da los estilos del Word. Las figuras se dibujan al renderizar, dentro del propio documento.

La configuración de Quarto vive aquí, en `_quarto.yml`, de modo que el render se lanza con `make html` desde la raíz, o con `quarto render manuscript`.
